#!/bin/sh
set -eu
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -rf -- "$d"' EXIT
export LC_ALL=C PYTHONDONTWRITEBYTECODE=1
for f in certify peel ambiguity head onset rates verify_subcritical ../formal/witness_sweep figures; do
    target=$(basename "$f").txt
    if [ "$f" = figures ]; then target=../curves.tex; fi
    python3 -B "$f.py" > "$d/out"
    diff -u "$target" "$d/out"
    echo "$f checked"
done
for f in walk lists posterior streets; do
    g++ -std=c++17 -O3 -Wall -Wextra -Werror "$f.cpp" -o "$d/$f"
    case "$f" in walk|lists) target="$f.txt";; *) target="$f.csv";; esac
    "$d/$f" > "$d/out"
    diff -u "$target" "$d/out"
    echo "$f checked"
done
