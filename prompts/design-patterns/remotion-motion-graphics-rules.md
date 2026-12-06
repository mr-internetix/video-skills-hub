# Design Pattern: Remotion Motion Graphics Rules

Use with: `remotion-motion-graphics`, `remotion-markup`, `remotion-interactivity`, `remotion-render`.

## 10 Non-Negotiable Rules
1. **Never use linear interpolation.** Use `Easing.bezier(...)` or `spring()`, always with `extrapolateLeft: "clamp"` and `extrapolateRight: "clamp"`.
2. **Entrances animate 2–3 properties together** (opacity + translate + scale). No lone fades.
3. **Stagger everything** (3–6 frame offsets). Nothing enters simultaneously.
4. **Exits exist and are faster than entrances** (~10 frames vs ~20 frames).
5. **Five-layer scene stack**, bottom to top: background mesh → assets → graphics/type → color grade → grain + vignette. Never flat solid backgrounds.
6. **Ken Burns on every still image** (slow scale `1 → 1.08` + subtle pan).
7. **Idle breathing** for elements held >2s (sin-wave micro-motion).
8. **All timing derived from `fps`** via `useVideoConfig()` — no magic frame numbers.
9. **One `src/theme.ts` token file** (colors, fonts, easings, springs). *(Note: for Remotion Studio editability, keep editable values inline on `<Interactive.*>` nodes.)*
10. **Mandatory visual QA:** render stills at key frames, inspect them, fix issues, re-render, re-inspect.

## Color & Typography Rules
- **60/30/10 rule:** 60% base, 30% secondary surfaces, 10% hero color. At most **1 hero/glowing element per frame**.
- Proven starting palettes (adapt to subject/brand):
  - Dark tech: base `#0A0A0F`, hero `#7C3AED`, accent `#22D3EE`, text `#F4F4F5`
  - Warm editorial: base `#FAF7F2`, hero `#D97757`, ink `#1F1E1B`
  - Warm premium: base `#1A120B`, hero `#E8A33D`, accent `#F4E9DA`
  - Clean light: base `#F7F5F2`, ink `#1A1A1A` + one saturated accent
- Hero display weight `600–800`, `letterSpacing: -0.03em`, `lineHeight: 1.05` (`80–140px` at 1080 wide vertical; `100–160px` at 1920 wide landscape).
- Use `px` gaps (not `em`) in flex containers around large display text.
- Use `tabular-nums` for animated counters.
- Avoid raw emoji as icons (draw SVG/CSS glyphs in theme colors).

## Starter `src/theme.ts`
```ts
import { Easing } from "remotion";

export const theme = {
  colors: {
    bg: "#0A0A0F",
    bgAlt: "#12121A",
    primary: "#7C3AED",
    accent: "#22D3EE",
    text: "#F4F4F5",
    textDim: "#A1A1AA",
    glow: "rgba(124, 58, 237, 0.4)",
  },
  fonts: {
    display: "Clash Display",
    body: "Inter",
    mono: "JetBrains Mono",
  },
  ease: {
    out: Easing.bezier(0.16, 1, 0.3, 1),
    inOut: Easing.bezier(0.83, 0, 0.17, 1),
    in: Easing.bezier(0.7, 0, 0.84, 0),
  },
  spring: {
    snappy: { damping: 14, stiffness: 160, mass: 0.6 },
    smooth: { damping: 20, stiffness: 90, mass: 1 },
    bouncy: { damping: 11, stiffness: 170, mass: 0.7 },
  },
} as const;
```

## Audio Loudness (Two-Pass FFmpeg)
Target: **-14 LUFS integrated**, true peak **≤ -1 dBTP**. VO sits 10–15 dB above music bed.
```bash
ffmpeg -i mix.wav -af loudnorm=I=-14:TP=-1:LRA=11:print_format=json -f null -
ffmpeg -i mix.wav -af loudnorm=I=-14:TP=-1:LRA=11:measured_I=<I>:measured_TP=<TP>:measured_LRA=<LRA>:measured_thresh=<TH>:offset=<OFF>:linear=true mix-14.wav
ffmpeg -i mix-14.wav -af ebur128=peak=true -f null -
```
No SFX files? Synthesize a minimal kit of 16-bit WAVs (whoosh, pop, kick/bass, soft pad) into `public/sfx/`.

## Copy-Paste Prompt Snippet
```text
Apply prompts/design-patterns/remotion-motion-graphics-rules.md strictly.
Before finishing: render stills across every beat, inspect every frame for spacing/clipping/contrast/layer order, verify -14 LUFS audio if audio is present, and re-render after fixing issues.
```
