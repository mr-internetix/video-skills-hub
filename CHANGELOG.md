# Changelog

All notable changes to `video-skills-hub` will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-12-28

### Added
- **Skill catalog (`skills-manifest.json`)** indexing **41 skills** (Kling AI excluded):
  - 5 video pipelines: `video-explainer`, `explainer-video`, `system-design-explainer`, `repo-launch-video`, `wrapped-video`
  - 3 animation technique skills: `diagram-animation`, `isometric-animation`, `whiteboard-animation`
  - 1 motion graphics craft skill: `remotion-motion-graphics`
  - 14 official Remotion suite skills (`remotion-dev/skills`, v4.0.551 snapshot)
  - 18 Three.js 3D skills (`threejs-*`)
- **Mac sync script (`sync-from-local.sh`)** to copy local skills into `./skills/` with `--custom-only` and `--no-threejs` options.
- **Ubuntu/macOS installer (`install.sh`)** supporting `--mode symlink|copy`, `--fetch-remotion`, `--install-node` (Node.js 22 LTS), `--install-apt` (FFmpeg, Graphviz, Cairo/Pango, headless Chrome libs, fonts, `yt-dlp`), `--with-latex`, `--with-voice` (HyperFrames Chrome + Kokoro TTS + Parakeet), `--with-manim`, `--with-yt-dlp`, `--init-env`, `--no-threejs`, and `--dry-run`.
- **Optional environment template (`config/video-explainer.env.example`)** for `~/.config/video-explainer/.env`.
- **Design pattern prompt library (`prompts/design-patterns/`)**:
  - `remotion-motion-graphics-rules.md`
  - `explainer-story-arc.md`
  - `diagram-isometric-whiteboard.md`
  - `repo-launch-and-wrapped.md`
  - `system-design-explainer.md`
  - `threejs-3d-scene.md`
- **Project ideas template (`prompts/project-ideas/_TEMPLATE.md`)** and usage guide.
- **Documentation (`README.md`)** with full catalog, turnkey Ubuntu setup command (including `--with-latex`), update instructions, and Linux prerequisites checklist.
- **`.gitignore`** excluding virtualenvs, `node_modules/`, render outputs, audio/video assets, `.env` files, and OS metadata.
