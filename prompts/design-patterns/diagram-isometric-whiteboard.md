# Design Pattern: Diagrams, Isometric & Whiteboard Animations

Use with: `diagram-animation`, `isometric-animation`, `whiteboard-animation`.

## 1. Diagram & Data Reveal (`diagram-animation`)
- Strict reveal order: **nodes → edges → labels**. Never dump everything at once.
- Hold each step **0.5–1.5s**; highlight active element, dim context (`opacity: 0.35`).
- Consistent color grammar (color = meaning, never reassigned mid-piece).
- Flowing data: looping dashed stroke (`stroke-dashoffset`) + traveling dot (`offset-path`).
- Charts: bar `scaleY` from baseline (`transform-origin: bottom`), line `stroke-dashoffset`, count-up with `easeOutCubic`.

## 2. Isometric 2.5D (`isometric-animation`)
- Pick **one** projection and never mix:
  - True iso (`±30°`): `rotateX(60deg) rotateZ(45deg)` (no perspective!).
  - 2:1 dimetric (`~26.57°`): `x = (col - row) * TILE/2`, `y = (col + row) * TILE/4`.
- Fixed light direction: **top lightest, left mid, right darkest**.
- Lift along `translateZ()` — **never scale** to fake height.
- Stagger stack builds bottom-to-top by physical position; slow tiny camera drift only.
- For real occlusion/shadows: Three.js `OrthographicCamera` at `(10, 10, 10)` looking at `(0, 0, 0)`.

## 3. Whiteboard Draw-On (`whiteboard-animation`)
- Single-stroke open SVG paths ordered in human draw order (`pathLength="1"` or `getTotalLength()`).
- Marker hand nib sits **exactly** on `getPointAtLength(len * k)` minus calibrated `NIB` offset.
- Draw outlines first, fade/grow fills in after. Lift hand cleanly between separate strokes.
- One drawing at a time; pace to VO (~2.3 words/sec). Consistent erase/wipe transition direction.

## Verification Contract (Standalone HTML or Remotion)
- Standalone HTML: single master timeline (`tl`), `?t=N` seek harness (`tl.pause(); tl.seek(N); window.__ready = true`), and `prefers-reduced-motion` final state.
- Screenshot start / mid-action / end (`seek-shot` / Playwright) and inspect alignment, nib position, projection angles, Z-order, and exact final numbers.
