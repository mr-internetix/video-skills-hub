---
name: system-design-explainer
description: Builds modular, storyboard-verified technical and system design explainer videos using Python (Manim, diagrams, edge-tts) or web/Remotion canvases, isolated per video folder under ./videos/.
---

# System Design & Multi-Video Explainer Workflow

## Workspace Rules
1. **Project Isolation:** Create every new video inside `./videos/<slug>/` with subfolders `scenes/`, `audio/`, `storyboard/`, and `out/`. Never overwrite another video's files.
2. **Python Stack First:** Use `./.venv/bin/python` for Manim animations (`manim -pqh`), cloud/architecture node graphs (`diagrams`), and voiceover synthesis (`edge-tts`).
3. **Storyboard Gate:** Before rendering full 1080p/60fps video, generate a `storyboard/plan.json` (beats, durations, narration, visual layout) and render low-res preview frames for visual check.
4. **System Design Visual Standards:**
   - Animate request flows step-by-step (Client -> LB -> API Gateway -> Service -> Cache/DB/Queue) rather than showing static walls of boxes.
   - Highlight bottlenecks, backpressure, retries, and latency/throughput numbers cleanly with high contrast.
   - Keep on-screen labels concise (max 5–7 words per callout) and sync audio duration to scene duration via `ffprobe`.
5. **Final QA:** Verify output MP4 resolution, FPS, audio stream sync, and non-silent audio track with `ffprobe` before finishing.
