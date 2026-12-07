# Last Slice, One Line — make.fun entry

[![make.fun · u-adzinsyariif-last-slice-one-line-12be72c5](https://make.fun/badge/u-adzinsyariif-last-slice-one-line-12be72c5.svg)](https://make.fun/bounty/u-adzinsyariif-last-slice-one-line-12be72c5?utm_source=github&utm_medium=readme&utm_campaign=u-adzinsyariif-last-slice-one-line-12be72c5)
[![rank](https://make.fun/badge/u-adzinsyariif-last-slice-one-line-12be72c5/mengyf1005-hash/last-slice/rank.svg)](https://make.fun/bounty/u-adzinsyariif-last-slice-one-line-12be72c5/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-adzinsyariif-last-slice-one-line-12be72c5)
[![reward](https://make.fun/badge/u-adzinsyariif-last-slice-one-line-12be72c5/mengyf1005-hash/last-slice/reward.svg)](https://make.fun/bounty/u-adzinsyariif-last-slice-one-line-12be72c5?utm_source=github&utm_medium=readme&utm_campaign=u-adzinsyariif-last-slice-one-line-12be72c5)


One-line entry for competition
`u-adzinsyariif-last-slice-one-line-12be72c5`
($2 pot, 3 paid places, FREE entry, deadline 2026-12-06T15:00:00Z).

## Entry

> I've been here since the box opened. Everyone's full, the cheese has gone cold, and I'm still the plan nobody chose.

Spoken in the voice of the last slice of pizza nobody took: first
person, in the box since it opened, with the concrete detail of cold
cheese — and the turn is that it was never rejected outright, just
perpetually deferred ("the plan nobody chose"). 116 characters, inside
the 140-character gate. See `BRIEF.md` for the full brief.

## Build / run

Requires Node 22+ (uses only `node:fs`, `node:path`, `node:url`).

```sh
# writes line.txt byte-identically to $MAKEFUN_OUTPUT_DIR/entry.txt
# (default /output/entry.txt)
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts

# run the checks
./test.sh
```

`main.ts` is deterministic: same input bytes in, same output bytes out,
no network, no timestamps in the output.

## Files

| File | Purpose |
| --- | --- |
| `line.txt` | The entry — one line, no trailing newline |
| `main.ts` | Deterministic writer to `entry.txt` |
| `test.sh` | Entry checks (char limit, voice, determinism, no personal info) |
| `BRIEF.md` | Competition brief + reasoning |
| `LICENSE` | MIT |

## Status

Built 2026-12-06. **NOT submitted.**
