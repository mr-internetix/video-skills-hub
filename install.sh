#!/usr/bin/env bash
# install.sh
# Installs/updates all 41 skills (23 video + 18 Three.js 3D) into Antigravity CLI global config:
#   ~/.gemini/config/skills/
#
# Stacks supported:
#   1. Remotion (Node.js 22+ & headless Chromium libs)
#   2. Video Explainer (HyperFrames headless Chrome + Kokoro TTS + Parakeet + optional yt-dlp)
#   3. System Design Explainer (Python venv + Manim + diagrams + edge-tts + graphviz + optional LaTeX)
#   4. Three.js 3D (for Mode: 3d, isometric 3D, and React Three Fiber)
#
# Kling AI is intentionally excluded.
#
# Usage:
#   ./install.sh [options]
#
# Options:
#   --mode symlink|copy   How to place repo skills into ~/.gemini/config/skills/ (default: symlink)
#   --target DIR          Override destination skills dir (default: ~/.gemini/config/skills)
#   --fetch-remotion      Install/update the 14 official Remotion skills from remotion-dev/skills
#   --install-node        Install Node.js 22 LTS on Ubuntu via NodeSource if missing or < v22
#   --install-apt         Install Ubuntu apt deps (ffmpeg, graphviz, cairo/pango, Chrome libs, fonts, yt-dlp)
#   --with-latex          With --install-apt, also install texlive packages for Manim LaTeX math
#   --with-voice          Run video-explainer/scripts/setup.sh --voice (Chrome + Kokoro + Parakeet)
#   --with-manim          Create ~/.venvs/video-explainer-sysdesign with manim, diagrams, edge-tts
#   --with-yt-dlp         Ensure latest yt-dlp is installed (via apt or pipx/pip fallback)
#   --init-env            Copy config/video-explainer.env.example to ~/.config/video-explainer/.env if absent
#   --no-threejs          Skip the 18 Three.js 3D skills
#   --dry-run             Show what would be done without modifying files
#   -h, --help            Show this help

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_SKILLS="$REPO_DIR/skills"
TARGET_DIR="${HOME}/.gemini/config/skills"
MODE="symlink"
FETCH_REMOTION=0
INSTALL_NODE=0
INSTALL_APT=0
WITH_LATEX=0
WITH_VOICE=0
WITH_MANIM=0
WITH_YTDLP=0
INIT_ENV=0
INCLUDE_THREEJS=1
DRY_RUN=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode)
      MODE="${2:-}"
      shift 2
      ;;
    --target)
      TARGET_DIR="${2:-}"
      shift 2
      ;;
    --fetch-remotion) FETCH_REMOTION=1; shift ;;
    --install-node) INSTALL_NODE=1; shift ;;
    --install-apt) INSTALL_APT=1; shift ;;
    --with-latex) WITH_LATEX=1; shift ;;
    --with-voice) WITH_VOICE=1; shift ;;
    --with-manim) WITH_MANIM=1; shift ;;
    --with-yt-dlp) WITH_YTDLP=1; shift ;;
    --init-env) INIT_ENV=1; shift ;;
    --no-threejs) INCLUDE_THREEJS=0; shift ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help)
      sed -n '2,32p' "$0"
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
done

if [[ "$MODE" != "symlink" && "$MODE" != "copy" ]]; then
  echo "ERROR: --mode must be 'symlink' or 'copy' (got '$MODE')" >&2
  exit 1
fi

run() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[DRY-RUN] $*"
  else
    "$@"
  fi
}

VIDEO_SKILLS=(
  video-explainer
  explainer-video
  system-design-explainer
  repo-launch-video
  wrapped-video
  diagram-animation
  isometric-animation
  whiteboard-animation
  remotion-motion-graphics
  remotion-best-practices
  remotion-captions
  remotion-create
  remotion-docs
  remotion-elements
  remotion-interactivity
  remotion-license
  remotion-maps
  remotion-markup
  remotion-multimedia
  remotion-render
  remotion-saas
  remotion-studio
  remotion-upgrade
)

THREEJS_SKILLS=(
  threejs-animation
  threejs-asset-pipeline
  threejs-audio
  threejs-exporters
  threejs-fundamentals
  threejs-geometry
  threejs-interaction
  threejs-labels
  threejs-lighting
  threejs-loaders
  threejs-materials
  threejs-performance
  threejs-physics
  threejs-postprocessing
  threejs-react-three-fiber
  threejs-shaders
  threejs-textures
  threejs-webxr
)

REMOTION_OFFICIAL=(
  remotion-best-practices
  remotion-captions
  remotion-create
  remotion-docs
  remotion-elements
  remotion-interactivity
  remotion-license
  remotion-maps
  remotion-markup
  remotion-multimedia
  remotion-render
  remotion-saas
  remotion-studio
  remotion-upgrade
)

ALL_SKILLS=("${VIDEO_SKILLS[@]}")
if [[ "$INCLUDE_THREEJS" -eq 1 ]]; then
  ALL_SKILLS+=("${THREEJS_SKILLS[@]}")
fi

is_remotion_official() {
  local needle="$1"
  for s in "${REMOTION_OFFICIAL[@]}"; do
    [[ "$s" == "$needle" ]] && return 0
  done
  return 1
}

echo "=== Video Skills Hub Installer ==="
echo "Repo:            $REPO_DIR"
echo "Target:          $TARGET_DIR"
echo "Mode:            $MODE"
echo "Include Three.js:$INCLUDE_THREEJS"
echo "Dry run:         $DRY_RUN"
echo ""

# ---------------------------------------------------------------------------
# 1. Optional Ubuntu apt dependencies (incl. fonts, Chrome libs, graphviz, cairo/pango, yt-dlp)
# ---------------------------------------------------------------------------
if [[ "$INSTALL_APT" -eq 1 ]]; then
  if command -v apt-get >/dev/null 2>&1; then
    echo ">>> Installing Ubuntu system dependencies..."
    run sudo apt-get update

    CANDIDATE_PKGS=(
      ffmpeg git curl python3 python3-venv python3-dev pkg-config
      graphviz libcairo2-dev libpango1.0-dev
      libnss3 libgbm1 libatk-bridge2.0-0 libcups2 libdrm2
      libxkbcommon0 libxcomposite1 libxdamage1 libxrandr2
      fonts-inter fonts-jetbrains-mono fonts-noto-color-emoji
      yt-dlp
    )

    if [[ "$WITH_LATEX" -eq 1 ]]; then
      CANDIDATE_PKGS+=(texlive-latex-base texlive-fonts-recommended texlive-latex-extra dvipng)
    fi

    # Handle Ubuntu 24.04+ t64 ALSA package rename
    if apt-cache show libasound2t64 >/dev/null 2>&1; then
      CANDIDATE_PKGS+=(libasound2t64)
    else
      CANDIDATE_PKGS+=(libasound2)
    fi

    APT_PKGS=()
    for pkg in "${CANDIDATE_PKGS[@]}"; do
      if apt-cache show "$pkg" >/dev/null 2>&1; then
        APT_PKGS+=("$pkg")
      else
        echo "  [SKIP]    apt package unavailable on this Ubuntu release: $pkg"
      fi
    done

    run sudo apt-get install -y "${APT_PKGS[@]}"
  else
    echo "[SKIP] --install-apt ignored (apt-get not found on this OS)."
  fi
  echo ""
fi

# ---------------------------------------------------------------------------
# 2. Optional Node.js 22 LTS installation (Ubuntu/Debian)
# ---------------------------------------------------------------------------
if [[ "$INSTALL_NODE" -eq 1 ]]; then
  NEED_NODE=1
  if command -v node >/dev/null 2>&1; then
    NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
    if [[ "$NODE_MAJOR" -ge 22 ]]; then
      echo ">>> Node.js v$(node -v | tr -d v) already meets >= 22 requirement."
      NEED_NODE=0
    fi
  fi
  if [[ "$NEED_NODE" -eq 1 ]]; then
    if command -v apt-get >/dev/null 2>&1; then
      echo ">>> Installing Node.js 22 LTS via NodeSource..."
      if [[ "$DRY_RUN" -eq 1 ]]; then
        echo "[DRY-RUN] curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -"
        echo "[DRY-RUN] sudo apt-get install -y nodejs"
      else
        curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
        sudo apt-get install -y nodejs
      fi
    else
      echo "[SKIP] --install-node requires apt-get; install Node.js 22+ manually (e.g. via nvm)."
    fi
  fi
  echo ""
fi

# ---------------------------------------------------------------------------
# 3. Optional yt-dlp ensure (if not installed or requested separately)
# ---------------------------------------------------------------------------
if [[ "$WITH_YTDLP" -eq 1 ]]; then
  if command -v yt-dlp >/dev/null 2>&1; then
    echo ">>> yt-dlp already installed: $(command -v yt-dlp)"
  elif command -v pipx >/dev/null 2>&1; then
    echo ">>> Installing yt-dlp via pipx..."
    run pipx install yt-dlp
  elif command -v apt-get >/dev/null 2>&1; then
    echo ">>> Installing yt-dlp via apt-get..."
    run sudo apt-get install -y yt-dlp
  else
    echo "  [WARN] Could not auto-install yt-dlp; install with 'pipx install yt-dlp' or 'brew install yt-dlp'."
  fi
  echo ""
fi

# ---------------------------------------------------------------------------
# 4. Check prerequisites
# ---------------------------------------------------------------------------
echo ">>> Checking prerequisites..."
MISSING_TOOLS=()

check_cmd() {
  local cmd="$1" label="$2"
  if command -v "$cmd" >/dev/null 2>&1; then
    echo "  [OK]      $label: $(command -v "$cmd")"
  else
    echo "  [MISSING] $label ($cmd)"
    MISSING_TOOLS+=("$label")
  fi
}

check_cmd ffmpeg "FFmpeg"
check_cmd ffprobe "FFprobe"
check_cmd python3 "Python 3"
check_cmd node "Node.js 22+"
check_cmd npx "npx"
check_cmd git "Git"
check_cmd dot "Graphviz (for diagrams)"
check_cmd yt-dlp "yt-dlp (optional, web clips)"

if command -v node >/dev/null 2>&1; then
  NODE_MAJOR="$(node -p 'process.versions.node.split(".")[0]')"
  if [[ "$NODE_MAJOR" -lt 22 ]]; then
    echo "  [WARN]    Node.js is v$NODE_MAJOR; video-explainer requires Node.js >= 22 (re-run with --install-node)."
  fi
fi
echo ""

# ---------------------------------------------------------------------------
# 5. Install/update official Remotion skills from upstream if requested
# ---------------------------------------------------------------------------
if [[ "$FETCH_REMOTION" -eq 1 ]]; then
  echo ">>> Fetching latest official Remotion skills (remotion-dev/skills)..."
  if command -v npx >/dev/null 2>&1; then
    run mkdir -p "$TARGET_DIR"
    run npx -y skills@latest add remotion-dev/skills -g
    # Ensure any skills installed to ~/.agents/skills are also linked into $TARGET_DIR
    if [[ -d "$HOME/.agents/skills" && "$HOME/.agents/skills" != "$TARGET_DIR" ]]; then
      for s in "${REMOTION_OFFICIAL[@]}"; do
        if [[ -d "$HOME/.agents/skills/$s" && ! -f "$TARGET_DIR/$s/SKILL.md" ]]; then
          run ln -sfn "$HOME/.agents/skills/$s" "$TARGET_DIR/$s"
          echo "  [LINKED]  $s -> $HOME/.agents/skills/$s"
        fi
      done
    fi
  else
    echo "  [WARN] npx not found; skipping --fetch-remotion."
  fi
  echo ""
fi

# ---------------------------------------------------------------------------
# 6. Link or copy skills from ./skills/ into ~/.gemini/config/skills/
# ---------------------------------------------------------------------------
echo ">>> Installing skills into $TARGET_DIR ($MODE mode)..."
run mkdir -p "$TARGET_DIR"

installed_count=0
for skill in "${ALL_SKILLS[@]}"; do
  src="$REPO_SKILLS/$skill"
  dst="$TARGET_DIR/$skill"

  if [[ ! -d "$src" ]]; then
    if is_remotion_official "$skill" && [[ -f "$dst/SKILL.md" ]]; then
      echo "  [KEEP]    $skill (already in target)"
      installed_count=$((installed_count + 1))
    else
      echo "  [SKIP]    $skill (not in ./skills/; run sync-from-local.sh or --fetch-remotion)"
    fi
    continue
  fi

  if [[ "$DRY_RUN" -eq 0 ]]; then
    find "$src" -type f \( -name "*.sh" -o -name "py" \) -exec chmod +x {} + 2>/dev/null || true
  fi

  if [[ "$MODE" == "symlink" ]]; then
    if [[ -L "$dst" || -d "$dst" ]]; then
      run rm -rf "$dst"
    fi
    run ln -s "$src" "$dst"
    echo "  [LINKED]  $skill -> $src"
  else
    run rm -rf "$dst"
    run cp -R "$src" "$dst"
    echo "  [COPIED]  $skill"
  fi
  installed_count=$((installed_count + 1))
done
echo ""

# ---------------------------------------------------------------------------
# 7. Optional Video Explainer .env template initialization
# ---------------------------------------------------------------------------
if [[ "$INIT_ENV" -eq 1 ]]; then
  ENV_DST="$HOME/.config/video-explainer/.env"
  ENV_SRC="$REPO_DIR/config/video-explainer.env.example"
  if [[ -f "$ENV_DST" ]]; then
    echo ">>> $ENV_DST already exists (left untouched)."
  elif [[ -f "$ENV_SRC" ]]; then
    run mkdir -p "$(dirname "$ENV_DST")"
    run cp "$ENV_SRC" "$ENV_DST"
    echo ">>> Created $ENV_DST from template (GEMINI_API_KEY is optional; leave commented for local Kokoro)."
  fi
  echo ""
fi

# ---------------------------------------------------------------------------
# 8. Optional Stack Setup: Video Explainer (HyperFrames + Kokoro + Parakeet)
# ---------------------------------------------------------------------------
if [[ "$WITH_VOICE" -eq 1 ]]; then
  SETUP_SH="$TARGET_DIR/video-explainer/scripts/setup.sh"
  if [[ -f "$SETUP_SH" ]]; then
    echo ">>> Running video-explainer setup (--voice: Chrome + Kokoro TTS + Parakeet)..."
    run chmod +x "$SETUP_SH"
    run bash "$SETUP_SH" --voice
  else
    echo "  [WARN] $SETUP_SH not found; skipped --with-voice."
  fi
  echo ""
fi

# ---------------------------------------------------------------------------
# 9. Optional Stack Setup: System Design Explainer (Manim + diagrams + edge-tts)
# ---------------------------------------------------------------------------
if [[ "$WITH_MANIM" -eq 1 ]]; then
  SYSDESIGN_VENV="${HOME}/.venvs/video-explainer-sysdesign"
  echo ">>> Setting up Python venv for system-design-explainer at $SYSDESIGN_VENV..."
  run mkdir -p "$(dirname "$SYSDESIGN_VENV")"
  if [[ ! -x "$SYSDESIGN_VENV/bin/python" ]]; then
    run python3 -m venv "$SYSDESIGN_VENV"
  fi
  run "$SYSDESIGN_VENV/bin/pip" install --upgrade pip
  run "$SYSDESIGN_VENV/bin/pip" install manim diagrams edge-tts
  echo "  [OK]      Activate with: source $SYSDESIGN_VENV/bin/activate"
  echo "  [NOTE]    Inside a project using system-design-explainer, symlink or copy venv to ./.venv"
  echo ""
fi

# ---------------------------------------------------------------------------
# 10. Final Verification Summary
# ---------------------------------------------------------------------------
echo "=== Verification Summary ==="
found=0
missing=0
for skill in "${ALL_SKILLS[@]}"; do
  if [[ -f "$TARGET_DIR/$skill/SKILL.md" ]]; then
    found=$((found + 1))
  else
    echo "  [MISSING] $TARGET_DIR/$skill/SKILL.md"
    missing=$((missing + 1))
  fi
done

echo "Skills verified: $found / ${#ALL_SKILLS[@]} in $TARGET_DIR (missing: $missing)"
if [[ "${#MISSING_TOOLS[@]}" -gt 0 ]]; then
  echo "Missing CLI tools: ${MISSING_TOOLS[*]}"
  echo "Tip: Re-run with --install-apt --install-node on Ubuntu."
fi
echo "Done!"
