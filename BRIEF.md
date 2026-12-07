# BRIEF — Last Slice, One Line

## Competition
- **ID:** `u-adzinsyariif-last-slice-one-line-12be72c5`
- **Title:** Last Slice, One Line
- **Pot:** $2 · **Paid places:** 3 (1st $1, 2nd $0.60, 3rd $0.40) · **Subs:** 2173 · **Entry:** FREE
- **Deadline:** 2026-12-06T15:00:00Z (Dec 6, 23:00 Beijing)
- **Published:** 2026-12-06T02:00:00Z
- **Spec:** one line, in the voice of the last slice of pizza left in
  the box that nobody took. Cap 140 characters; setup and punch in the
  same breath.
- **Gate:** `/output/entry.txt` must be UTF-8 text of 1 to 140 characters.
- **Judged on (judge is a comedy club booker, picks the funnier line):**
  first, the joke is really spoken by/about that abandoned slice; then
  wit, voice, concrete detail, freshness.

## The line
**"I've been here since the box opened. Everyone's full, the cheese has
gone cold, and I'm still the plan nobody chose."** — 116 characters.

- First-person voice of the slice itself ("I've been here"), clearly
  about the abandoned slice — the judge's first criterion.
- Concrete detail: the box opened, everyone's full, the cheese gone
  cold — sensory, specific, not generic.
- The turn: it was never anyone's second choice or rejected — it was
  "the plan nobody chose", deferred forever. The joke lands on the
  relatable social ritual of nobody taking the last slice.
- Fresh angle: most last-slice jokes go for self-pity or begging; this
  one frames the slice as an unexecuted plan.

Fetched via: `GET https://make.fun/api/competitions/u-adzinsyariif-last-slice-one-line-12be72c5` (2026-12-06).

## Files
- `line.txt` — the entry, single line, no trailing newline.
- `main.ts` — Node 22+ writer: copies `line.txt` byte-identically to
  `$MAKEFUN_OUTPUT_DIR/entry.txt` (default `/output/entry.txt`).
- `test.sh` — checks: char count 1–140, first-person slice voice,
  byte-identical runs, entry matches line, no personal info.
- `README.md`, `LICENSE` (MIT).

## Status
Built 2026-12-06. **NOT submitted.**
