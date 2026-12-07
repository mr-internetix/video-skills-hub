# Design Pattern: Explainer Story Arc & Anti-Slide-Deck Rules

Use with: `video-explainer` (`motion` / `illustrated` / `3d`) or `explainer-video` (Remotion).

## Story Structure
- **One core idea** stated in a single sentence before building any scene.
- **Script-first:** VO is the spine; visuals illustrate the exact spoken line.
- **Arc & runtime budget:**
  - Problem / Hook (~20%) — concrete question, tension, or number visible in the first 3 seconds (readable muted).
  - Solution (~15%) — one clear beat of relief.
  - How it works (~45%) — 1–3 concrete steps, follow one example end-to-end.
  - Payoff / CTA (~20%) — answer the opening question + one next action.
- **VO timing math:**
  - `explainer-video`: ~2.3 words/sec (140 wpm) + ~0.4s breath.
  - `video-explainer`: ~2.5 words/sec; 60–75s target (`135–185` words), 120s cap.
- **Captions:** ≤2 lines, ≤42 chars/line, ≥1.0s on-screen, above bottom safe zone (`y < 860` on `16:9`, `y < 1400` on `9:16`).

## Anti-Slide-Deck Rules ("A Film, Not Slides")
- Ground and accent come from the **subject**, not default dark-navy + glowing neon.
- **One continuous stage** from first frame to last; move the camera or morph elements inside it rather than swapping layouts.
- **Hero visual fills 60–85% of the frame** and transforms visibly every 2–3 seconds.
- For code/terminal text: `fontSize = 0.8 * frameWidth / (0.6 * longestLineChars)` capped at ~`72px` at 1080p.
- **No chrome:** no step counters (`01 / 05`), chapter badges, corner tags, or progress bars.
- **Few words:** 1–4 word callouts (`video-explainer`) or ~6 words per beat (`explainer-video`).

## Verification Gate
1. Contact sheet of stills inside every beat (at least 8 frames across the film).
2. Fresh-eyes check: does ANY frame look like text/cards on a flat background with no moving hero visual? If yes, redesign that beat.
3. For `video-explainer`: `qa.py` must pass `10/10` (`duration_cap`, `motion_liveliness`, loudness `-15 to -13 LUFS`, peak `<= -1 dBFS`, sync, zero black frames, `hyperframes check` errors=0).

## Copy-Paste Prompt Snippet
```text
Follow prompts/design-patterns/explainer-story-arc.md.
Hook in the first 3 seconds, follow one concrete example end-to-end on one continuous stage, keep labels minimal, and do a contact-sheet anti-slide review before delivering the final MP4.
```
