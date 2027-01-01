#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
g++ -std=c++17 -O3 -march=native exact.cpp -o "$work/exact"
python3 verify.py "${1:-13}" 2>&1 >"$work/graphs"
split -n l/6 "$work/graphs" "$work/part"
for f in "$work"/part*; do
    "$work/exact" <"$f" >"$f.log" &
    pids+=("$!")
done
for pid in "${pids[@]}"; do wait "$pid"; done
cat "$work"/part*.log
wc -l < "$work/graphs"
