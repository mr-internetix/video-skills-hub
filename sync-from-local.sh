#!/usr/bin/env bash
# sync-from-local.sh
# Copies your installed video + Three.js 3D skills (41 total, EXCLUDING Kling AI)
# into ./skills/ so you can commit and push them to your reusable video-skills-hub Git repo.
#
# Usage:
#   ./sync-from-local.sh [SOURCE_SKILLS_DIR] [--custom-only] [--no-threejs]
#
# Examples:
#   ./sync-from-local.sh "/Users/mr_internetix/Downloads/jobs apply/.agent/skills"
#   ./sync-from-local.sh "/Users/mr_internetix/Downloads/jobs apply/.agent/skills" --custom-only
#   ./sync-from-local.sh "/Users/mr_internetix/Downloads/jobs apply/.agent/skills" --no-threejs

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$REPO_DIR/skills"
SOURCE_DIR=""
CUSTOM_ONLY=0
INCLUDE_THREEJS=1

for arg in "$@"; do
  case "$arg" in
    --custom-only) CUSTOM_ONLY=1 ;;
    --no-threejs) INCLUDE_THREEJS=0 ;;
    -h|--help)
      sed -n '2,13p' "$0"
      exit 0
      ;;
    *)
      if [[ -z "$SOURCE_DIR" ]]; then
        SOURCE_DIR="$arg"
      else
        echo "Unexpected argument: $arg" >&2
        exit 1
      fi
      ;;
  esac
done

if [[ -z "$SOURCE_DIR" ]]; then
  echo "ERROR: Please pass the source skills directory." >&2
  echo "Example: ./sync-from-local.sh \"/Users/mr_internetix/Downloads/jobs apply/.agent/skills\"" >&2
  exit 1
fi

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "ERROR: Source directory not found: $SOURCE_DIR" >&2
  exit 1
fi

CUSTOM_SKILLS=(
  diagram-animation
  explainer-video
  isometric-animation
  remotion-motion-graphics
  repo-launch-video
  system-design-explainer
  video-explainer
  whiteboard-animation
  wrapped-video
)

REMOTION_OFFICIAL_SKILLS=(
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

SKILLS_TO_COPY=("${CUSTOM_SKILLS[@]}")
if [[ "$INCLUDE_THREEJS" -eq 1 ]]; then
  SKILLS_TO_COPY+=("${THREEJS_SKILLS[@]}")
fi
if [[ "$CUSTOM_ONLY" -eq 0 ]]; then
  SKILLS_TO_COPY+=("${REMOTION_OFFICIAL_SKILLS[@]}")
fi

mkdir -p "$TARGET_DIR"

copied=0
missing=0
for skill in "${SKILLS_TO_COPY[@]}"; do
  src="$SOURCE_DIR/$skill"
  dst="$TARGET_DIR/$skill"
  if [[ ! -d "$src" ]]; then
    echo "[MISSING] $src"
    missing=$((missing + 1))
    continue
  fi
  rm -rf "$dst"
  cp -R "$src" "$dst"
  rm -rf "$dst/.venv" "$dst/node_modules" "$dst/__pycache__" "$dst/.DS_Store"
  echo "[COPIED]  $skill"
  copied=$((copied + 1))
done

# Ensure helper scripts remain executable
find "$TARGET_DIR" -type f \( -name "*.sh" -o -name "py" \) -exec chmod +x {} + 2>/dev/null || true

echo ""
echo "Done: $copied copied, $missing missing -> $TARGET_DIR"
echo "Kling AI skills were intentionally excluded."
if [[ "$CUSTOM_ONLY" -eq 1 ]]; then
  echo "Note: --custom-only was used. Official Remotion skills will be fetched by install.sh --fetch-remotion."
fi
if [[ "$INCLUDE_THREEJS" -eq 0 ]]; then
  echo "Note: --no-threejs was used. Three.js 3D skills were skipped."
fi
echo ""
echo "Next steps:"
echo "  cd \"$REPO_DIR\""
echo "  git status"
echo "  git add . && git commit -m \"Sync video & Three.js skills\" && git push"
