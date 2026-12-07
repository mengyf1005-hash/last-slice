#!/usr/bin/env bash
# Self-checks for the last-slice make.fun entry.
# Exits non-zero at the first check that fails.
set -euo pipefail
cd "$(dirname "$0")"

die() { echo "FAIL: $1" >&2; exit 1; }
ok() { echo "PASS: $1"; }

# 1. line.txt is present, non-empty, and one line with no trailing newline.
[ -f line.txt ] || die "line.txt missing"
[ "$(wc -l < line.txt)" -eq 0 ] || die "line.txt must be a single line (no trailing newline)"
[ -s line.txt ] || die "line.txt is empty"
ok "line.txt is a single line with no trailing newline"

# 2. The line speaks as the slice itself and names a concrete pizza detail.
grep -q "I've been here" line.txt || die "line must be spoken by the slice in first person"
grep -qiE 'pizza|slice|cheese|box' line.txt || die "line must be clearly about the last slice of pizza"
ok "first-person slice voice with concrete pizza detail"

# 3. The gate allows 1 to 140 characters.
chars=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
[ "$chars" -ge 1 ] && [ "$chars" -le 140 ] || die "entry must be 1-140 chars (found $chars)"
ok "gate: $chars characters (1-140)"

# 4. main.ts runs twice and the two outputs are byte-identical.
export MAKEFUN_OUTPUT_DIR=/tmp/makefun-last-slice-test
rm -rf "$MAKEFUN_OUTPUT_DIR"
node main.ts >/dev/null
cp "$MAKEFUN_OUTPUT_DIR/entry.txt" /tmp/makefun-last-slice-run1.txt
node main.ts >/dev/null
cmp -s "$MAKEFUN_OUTPUT_DIR/entry.txt" /tmp/makefun-last-slice-run1.txt \
  || die "runs are not byte-identical"
ok "byte-identical runs"

# 5. The produced entry.txt matches line.txt byte-for-byte.
cmp -s "$MAKEFUN_OUTPUT_DIR/entry.txt" line.txt \
  || die "entry.txt does not match line.txt byte-for-byte"
ok "entry.txt matches line.txt byte-for-byte"

# 6. No personal details leak into the entry or the shipped sources.
# README.md is left out: its make.fun badge URLs name the public repo owner.
if grep -rEi 'mengyf|@gmail|@qq\.com|1[0-9]{10}|[1-9A-HJ-NP-Za-km-z]{32,44}|passport|seed phrase|private key' \
    line.txt main.ts BRIEF.md LICENSE >/dev/null 2>&1; then
  die "personal info found in entry/source files"
fi
ok "no personal info in entry/source files"

echo "ALL CHECKS PASSED"
