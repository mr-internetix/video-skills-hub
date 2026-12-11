# Design Pattern: Three.js 3D Scenes & Camera Flythroughs

Use with: `threejs-fundamentals` (start here), `threejs-animation`, `threejs-lighting`, `threejs-materials`, `threejs-geometry`, `threejs-postprocessing`, `threejs-react-three-fiber`, `threejs-labels`, `video-explainer` (`Mode: 3d`), or Remotion 3D.

## Core Rules
- **Start with `threejs-fundamentals`:** clean renderer, camera, tone mapping, resize handling, and resource disposal.
- **Orthographic vs Perspective:** use `OrthographicCamera` at equal `(x, y, z)` for true isometric 3D; use `PerspectiveCamera` for cinematic flythroughs and studio shots.
- **Lighting:** consistent key/fill/rim or HDR environment lighting (`threejs-lighting`), tuned shadows without shadow acne.
- **Performance:** prefer instancing, merging, or compressed glTF (`threejs-asset-pipeline`, `threejs-performance`) over heavy raw draw calls.
- **Labels:** camera-facing crisp DOM/canvas labels positioned cleanly away from caption safe zones (`threejs-labels`).
- **Deterministic frame rendering:** for video export (`video-explainer` `Mode: 3d` / Remotion), bind camera and mesh motion strictly to the timeline/frame — never `Date.now()`, `Math.random()`, or uncontrolled `requestAnimationFrame`.
- **Headless Linux check:** verify WebGL rendering works in headless Chromium/Playwright on Ubuntu before full renders.

## Quick Skill Router
- New scene / setup → `threejs-fundamentals`
- Models / glTF / compression → `threejs-loaders`, `threejs-asset-pipeline`
- Animation / clips / procedural → `threejs-animation`
- Look & shaders → `threejs-materials`, `threejs-lighting`, `threejs-textures`, `threejs-shaders`, `threejs-postprocessing`
- React / Remotion 3D → `threejs-react-three-fiber`
- UI / overlays / labels → `threejs-labels`, `threejs-interaction`
- Export stills / GLB → `threejs-exporters`
