#!/usr/bin/env bash
# Reproduce the two-row disproof or the full seventh-term calculation.
set -euo pipefail
cd "$(dirname "$0")"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
compiler=${CXX:-g++}
"$compiler" -O3 -std=c++17 prefix.cpp -o "$scratch/prefix"
if [[ ${1:-} == --pair ]]; then
    "$scratch/prefix" --pair > "$scratch/pair"
    tail -n 2 terms.txt | diff -u - "$scratch/pair"
    cat "$scratch/pair"
    exit 0
fi
if [[ $# -gt 0 ]]; then echo 'Usage: bash replay.sh [--pair]' >&2; exit 2; fi
"$scratch/prefix" > "$scratch/table" 2> "$scratch/summary"
diff -u terms.txt "$scratch/table"
diff -u prefix.txt "$scratch/summary"
"$compiler" -O3 -std=c++17 verify.cpp -o "$scratch/verify"
"$scratch/verify" < terms.txt | diff -u verification.txt -
echo "Finite prefix regenerated and verified."
cd formula
python3 -B evaluate.py --check
python3 -B arithmetic.py | diff -u arithmetic.txt -
"$compiler" -O3 -std=c++17 cover.cpp -o "$scratch/cover"
"$scratch/cover" > "$scratch/coverage"
# Number of elimination calls can depend on ordering of equal-length clauses.
cut -d' ' -f1-4 cover.txt > "$scratch/counts"
cut -d' ' -f1-4 "$scratch/coverage" | diff -u "$scratch/counts" -
echo "All 300 progressions covered. Earlier-term replay instructions are in the parent projects."
