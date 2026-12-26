#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d .replay.XXXXXXXX)
trap 'rm -r -- "$work"' EXIT
for script in enclose dimers exact five grid_independent predict minimum; do
    target=$script
    if [ "$script" = predict ]; then target=predictions; fi
    python3 "$script.py" > "$work/$target.txt"
    diff -u "$target.txt" "$work/$target.txt"
    echo "PASS $script"
done
for script in simulate holdout; do
    case "$script" in
        simulate) output=simulation.csv ;;
        holdout) output=holdout.txt ;;
    esac
    g++ -std=c++17 -Wall -Wextra -O3 "$script.cpp" -o "$work/$script"
    "$work/$script" > "$work/$output"
    diff -u "$output" "$work/$output"
    echo "PASS $script"
done
