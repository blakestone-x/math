#!/usr/bin/env bash
# A pair-only disproof, or a complete replay for all 95 orders.
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
compiler=${CXX:-g++}
"$compiler" -std=c++17 -O3 generate.cpp -o "$tmp/generate"
if [[ $# == 1 && $1 == --pair ]]; then
    "$tmp/generate" --pair > "$tmp/pair"
    tail -n 2 terms.txt | diff -u - "$tmp/pair"
    cat "$tmp/pair"
    exit 0
fi
if [[ $# != 0 ]]; then echo "Usage: bash replay.sh [--pair]" >&2; exit 2; fi
"$tmp/generate" > "$tmp/table" 2> "$tmp/stats"
diff -u terms.txt "$tmp/table"
diff -u generation.txt "$tmp/stats"
"$compiler" -std=c++17 -O3 verify.cpp -o "$tmp/verify"
"$tmp/verify" < terms.txt > "$tmp/recheck"
diff -u verification.txt "$tmp/recheck"
python3 -B points.py | diff -u points.txt -
echo "All 95 rows and 68 two-copy obstructions reproduced."
