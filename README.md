# Video Skills Hub (Antigravity CLI)

A reusable, updatable Git repository for installing, syncing, and reusing **41 skills** (**23 video skills + 18 Three.js 3D skills**), bash installers, system prerequisites, and design-pattern prompts across macOS and Ubuntu servers in **Antigravity CLI**.

- **Target install location:** `~/.gemini/config/skills/` (global — available in every project)
- **Stacks covered:**
  1. **Remotion** (Node.js 22+ & headless Chromium libs)
  2. **Video Explainer** (HyperFrames Chrome + local Kokoro-82M TTS + Parakeet + optional `yt-dlp`)
  3. **System Design Explainer** (Python venv + Manim + `diagrams` + `edge-tts` + `graphviz` + Cairo/Pango + optional LaTeX)
  4. **Three.js 3D** (18 skills for `video-explainer` `Mode: 3d`, isometric 3D, WebGL/WebGPU, React Three Fiber)
- **Excluded:** Kling AI (removed — no API/MCP required)

---

## Repository Structure

```text
video-skills-hub/
├── README.md                          # Full catalog, setup, and update guide
├── skills-manifest.json               # Machine-readable catalog of all 41 skills & stacks
├── sync-from-local.sh                 # Run on your Mac to copy the 41 skills into ./skills/
├── install.sh                         # Run on Ubuntu (or Mac) to install/update skills & stacks
├── .gitignore                         # Keeps renders, venvs, node_modules, and .env out of Git
├── config/
│   └── video-explainer.env.example    # Optional env template (~/.config/video-explainer/.env)
├── skills/                            # Populated by ./sync-from-local.sh (exact skill folders)
│   ├── diagram-animation/
│   ├── explainer-video/
│   ├── isometric-animation/
│   ├── remotion-motion-graphics/
│   ├── repo-launch-video/
│   ├── system-design-explainer/
│   ├── video-explainer/
│   ├── whiteboard-animation/
│   ├── wrapped-video/
│   ├── threejs-*/                     # 18 Three.js 3D skills
│   └── remotion-*/                    # Optional snapshot of the 14 official Remotion skills
└── prompts/
    ├── design-patterns/               # Reusable style, motion, story, 3D & QA rules
    │   ├── README.md
    │   ├── remotion-motion-graphics-rules.md
    │   ├── explainer-story-arc.md
    │   ├── diagram-isometric-whiteboard.md
    │   ├── repo-launch-and-wrapped.md
    │   ├── system-design-explainer.md
    │   └── threejs-3d-scene.md
    └── project-ideas/                 # Drop future video ideas here using _TEMPLATE.md
        ├── README.md
        └── _TEMPLATE.md
```

---

## All 41 Skills in This Repo

### 1. Explainer, Launch & Data Video Pipelines (5) — *Bundled in `./skills/`*

| Skill | Version | Best For | Stack |
|---|---|---|---|
| `video-explainer` | — | Topic/article/codebase/URL → 60–75s (120s max) narrated MP4 in `motion`, `illustrated`, or `3d` mode with HyperFrames, Parakeet alignment, captions, `10/10` QA, and review UI | Node 22+, HyperFrames Chrome, Kokoro TTS, Parakeet, FFmpeg |
| `explainer-video` | 0.1.0 | 30–90s product/how-it-works/onboarding pipeline: script → storyboard → scene build → narration/captions → edit → polish | Remotion + FFmpeg |
| `system-design-explainer` | — | Technical & system design explainers isolated under `./videos/<slug>/` with storyboard gate (`storyboard/plan.json`) | Python venv, Manim, `diagrams`, `edge-tts`, Graphviz, FFmpeg |
| `repo-launch-video` | 0.1.0 | 15–30s repo launch/release video + README GIF (`960px`, 12 fps, `<5 MB`) grounded strictly in `video/facts.md` | Remotion + FFmpeg |
| `wrapped-video` | 0.1.0 | "Spotify Wrapped" per-row personalized recap videos (`9:16` `1080x1920`, Zod schema, batch render) | Remotion (`@remotion/bundler`, `@remotion/renderer`) |

### 2. Animation Technique Skills (3) — *Bundled in `./skills/`*

| Skill | Version | Best For | Stack |
|---|---|---|---|
| `diagram-animation` | 0.1.0 | Progressive flow/architecture/sequence diagrams (`nodes → edges → labels`), flowing connectors, animated charts | Standalone HTML (SVG/GSAP/D3) or Remotion |
| `isometric-animation` | 0.1.0 | 2.5D isometric scenes, stacked Z layers, extruded blocks, exploded diagrams, camera drift | CSS 3D / SVG / Three.js `OrthographicCamera` |
| `whiteboard-animation` | 0.1.0 | VideoScribe/Doodly stroke draw-on with marker hand tracking `getPointAtLength()` & VO pacing | Standalone HTML (SVG/GSAP) or Remotion |

### 3. Remotion Motion Graphics Craft (1) — *Bundled in `./skills/`*

| Skill | Version | Best For | Stack |
|---|---|---|---|
| `remotion-motion-graphics` | — | 10 non-negotiable motion craft rules, `assets/theme.ts`, `references/motion-patterns.md`, `references/design-rules.md`, two-pass `-14 LUFS` audio | Remotion + FFmpeg |

### 4. Official Remotion Suite (14) — *Upstream: `remotion-dev/skills` (snapshot v4.0.551)*

Installed/updated via `npx -y skills@latest add remotion-dev/skills -g` (auto-linked into `~/.gemini/config/skills/` by `install.sh --fetch-remotion`), or kept as an offline snapshot in `./skills/`:

`remotion-best-practices`, `remotion-captions`, `remotion-create`, `remotion-docs`, `remotion-elements`, `remotion-interactivity`, `remotion-license`, `remotion-maps`, `remotion-markup`, `remotion-multimedia`, `remotion-render`, `remotion-saas`, `remotion-studio`, `remotion-upgrade`.

### 5. Three.js 3D Skills (18) — *Bundled in `./skills/`*

For `video-explainer` `Mode: 3d`, true isometric 3D scenes, and React Three Fiber / Remotion 3D:

`threejs-animation`, `threejs-asset-pipeline`, `threejs-audio`, `threejs-exporters`, `threejs-fundamentals`, `threejs-geometry`, `threejs-interaction`, `threejs-labels`, `threejs-lighting`, `threejs-loaders`, `threejs-materials`, `threejs-performance`, `threejs-physics`, `threejs-postprocessing`, `threejs-react-three-fiber`, `threejs-shaders`, `threejs-textures`, `threejs-webxr`.

---

## Quick Start

### Step 1 — On your Mac (populate & push your new Git repo)

```bash
cd "/Users/mr_internetix/Downloads/jobs apply/video-skills-hub"

# Copy all 41 skills (23 video + 18 Three.js, excludes Kling AI) into ./skills/
chmod +x sync-from-local.sh install.sh
./sync-from-local.sh "/Users/mr_internetix/Downloads/jobs apply/.agent/skills"

# Initialize Git & push
git init
git add .
git commit -m "Initial video-skills-hub (41 skills, prompts, installer)"
git branch -M main
git remote add origin https://github.com/<YOUR_USER>/video-skills-hub.git
git push -u origin main
```

> Flags for `./sync-from-local.sh`: `--custom-only` skips committing the 14 official Remotion skills (fetch online via `install.sh --fetch-remotion`). `--no-threejs` skips the 18 Three.js skills.

### Step 2 — On your Ubuntu Server (full turnkey install)

```bash
git clone https://github.com/<YOUR_USER>/video-skills-hub.git ~/video-skills-hub
cd ~/video-skills-hub && chmod +x install.sh
./install.sh --install-apt --install-node --with-latex --mode symlink --with-voice --with-manim --with-yt-dlp --init-env
```

*(Omit `--with-latex` if you don't need LaTeX math rendering inside Manim.)*

### All `install.sh` Flags

| Flag | What it does |
|---|---|
| `--mode symlink` *(default)* | Symlinks `./skills/*` → `~/.gemini/config/skills/*` so `git pull` auto-updates |
| `--mode copy` | Copies skill folders instead of symlinking |
| `--fetch-remotion` | Downloads/updates `remotion-dev/skills` and links into `~/.gemini/config/skills/` if installed into `~/.agents/skills/` |
| `--install-node` | Installs Node.js 22 LTS via NodeSource on Ubuntu if missing or `< v22` |
| `--install-apt` | Installs `ffmpeg`, `git`, `curl`, `python3-venv`, `graphviz`, `libcairo2-dev`, `libpango1.0-dev`, headless Chrome libs, `fonts-inter`, `fonts-jetbrains-mono`, `fonts-noto-color-emoji`, and `yt-dlp` (skips any package unavailable on your Ubuntu release) |
| `--with-latex` | With `--install-apt`, adds `texlive-*` + `dvipng` for Manim LaTeX math |
| `--with-voice` | Runs `video-explainer/scripts/setup.sh --voice` (HyperFrames Chrome + Kokoro-82M TTS + Parakeet) |
| `--with-manim` | Creates `~/.venvs/video-explainer-sysdesign` with `manim`, `diagrams`, and `edge-tts` |
| `--with-yt-dlp` | Installs `yt-dlp` if missing (via `pipx` or `apt-get`) |
| `--init-env` | Copies `config/video-explainer.env.example` to `~/.config/video-explainer/.env` (optional `GEMINI_API_KEY`; not needed for local Kokoro) |
| `--no-threejs` | Skips installing the 18 Three.js 3D skills |
| `--dry-run` | Shows every action without modifying anything |

---

## Updating Later & Adding Ideas

- **Update skills & prompts:** `cd ~/video-skills-hub && git pull` (live immediately in symlink mode). Re-run `./install.sh --fetch-remotion` when updating official Remotion skills or adding new skill folders.
- **Add a new video idea:** Copy `prompts/project-ideas/_TEMPLATE.md` to `prompts/project-ideas/<slug>.md`, fill it in, commit & push, and prompt Antigravity CLI:
  > `Read prompts/project-ideas/<slug>.md and its linked prompts/design-patterns/*.md file, then build and verify the video.`

---

## Notes & Licensing
- **Remotion license:** Free for individuals and organizations up to 3 people; larger teams need a paid license key.
- **Optional `GEMINI_API_KEY`:** Only needed for cloud Gemini voices or Lyria music beds. Leave commented out in `~/.config/video-explainer/.env` to use offline Kokoro TTS + Parakeet.
- **Remotion v4.0.551 markup note:** Older `remotion-motion-graphics` mentions `<OffthreadVideo>`, while current `remotion-markup` prefers `@remotion/media` `<Video>`/`<Audio>` and `Interactive.*` inline interpolations for Studio editability.
