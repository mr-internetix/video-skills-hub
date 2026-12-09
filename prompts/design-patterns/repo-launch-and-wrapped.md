# Design Pattern: Repo Launch Videos & Wrapped Data Videos

Use with: `repo-launch-video` or `wrapped-video`.

## Repo Launch Video (`repo-launch-video`, 15–30s + README GIF)
1. **Collect facts first** from `README*`, manifest (`package.json` / `pyproject.toml` / `Cargo.toml` / `go.mod`), `CHANGELOG*`, and `examples/`.
2. Write **`video/facts.md`** mapping every on-screen string to its exact file & line.
3. **Never invent numbers** (stars, benchmarks, speed-ups, user counts). Code is copied verbatim, trimmed only — never reworded.
4. Pick one spine: **Before → After**, **Watch it work**, or **What's new** (max 3 features).
5. One continuous stage; type code / stream real output / morph blocks (no overlapping transitions).
6. End card: project name, exact install command, repo URL — nothing else.
7. Outputs: `out/launch.mp4` + `out/launch.gif` (`960px` wide, `12 fps`, `<5 MB`).
8. Run contact-sheet **fact pass**, **slide pass**, and **readability pass**.

## Wrapped Data Video (`wrapped-video`, 9:16 `1080x1920`)
1. **Data drives everything** via a typed Zod schema (`defaultProps` + `inputProps`); zero hardcoded stats.
2. **Design for the pause:** each scene reads in <2s and looks poster-worthy frozen.
3. **Safe area:** center 80% height (clear top 12% and bottom 18% for Reels/Stories/TikTok UI).
4. **Crescendo arc:** small context first → escalating reveals → big-number climax (`tabular-nums` spring count-up) → superlative/persona → still **≥2s share card**.
5. **Second-person copy:** lead with name + per-user `accent` color in the first 2 seconds.
6. Verify stills for **one representative row** (exact prop values + safe zones) before running batch renders (`render-all.ts`).
