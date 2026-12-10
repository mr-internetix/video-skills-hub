# Design Pattern: System Design Explainer (Python / Manim)

Use with: `system-design-explainer`.

## Workspace Rules
1. **Isolate every video** inside `./videos/<slug>/` with subfolders: `scenes/`, `audio/`, `storyboard/`, `out/`.
2. **Python stack first:** use `./.venv/bin/python` (symlinked or copied from `~/.venvs/video-explainer-sysdesign`) for:
   - `manim -pqh` (animations)
   - `diagrams` (cloud/architecture graphs — requires `graphviz`)
   - `edge-tts` (voiceover synthesis)
3. **Storyboard gate:** generate `storyboard/plan.json` (beats, durations, narration, visual layout) and render low-res preview frames before full 1080p/60fps render.
4. **Visual standards:**
   - Animate request flows step-by-step (`Client -> LB -> API Gateway -> Service -> Cache/DB/Queue`) instead of static walls of boxes.
   - Highlight bottlenecks, backpressure, retries, latency, and throughput cleanly with high contrast.
   - Max 5–7 words per callout; sync audio duration to scene duration via `ffprobe`.
5. **Final QA:** verify MP4 resolution, FPS, A/V sync, and non-silent audio track with `ffprobe` before finishing.
