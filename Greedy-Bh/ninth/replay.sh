#!/usr/bin/env bash
# Run from Greedy-Bh/ninth in a checkout with the earlier term tables.
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export PYTHONDONTWRITEBYTECODE=1
mode=${1:---all}
case "$mode" in
    --pair|--quick|--tail|--all) ;;
    *) echo 'usage: bash replay.sh [--pair|--quick|--tail|--all]' >&2; exit 2 ;;
esac
build() {
    "${CXX:-g++}" -std=c++17 -O3 "$1.cpp" -o "$tmp/$1"
}
if [[ "$mode" == --pair || "$mode" == --all ]]; then
    build direct
    if [[ "$mode" == --pair ]]; then
        tail -n 2 terms.txt | "$tmp/direct" | tee "$tmp/pair"
        tail -n 2 direct.txt | diff -u - "$tmp/pair"
        exit 0
    fi
    echo 'Checking every prefix from zero and one'
    "$tmp/direct" < terms.txt | diff -u direct.txt -
    echo 'Reconstructing column nine independently'
    build balanced
    cut -d' ' -f1-9 terms.txt | "$tmp/balanced" | diff -u balanced.txt -
fi
echo 'Checking arithmetic, slope exclusion and signed point tests'
python3 arithmetic.py | diff -u arithmetic.txt -
python3 exclude.py | diff -u exclusion.txt -
python3 points.py | diff -u points.txt -
if [[ "$mode" != --quick ]]; then
    echo 'Proving uniform coverage'
    build cover
    python3 ninth.py > "$tmp/input" 2> "$tmp/summary"
    diff -u models.txt "$tmp/summary"
    "$tmp/cover" < "$tmp/input" | diff -u coverage.txt -
fi
echo "Passed $mode"
