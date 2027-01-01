#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 audit.py
python3 stress.py
g++ -std=c++17 -O3 exact.cpp -o "$tmp/exact"
python3 test.py "${1:-12}" "$tmp/graphs"
split -n l/6 "$tmp/graphs" "$tmp/part"
pids=()
for f in "$tmp"/part*; do
    "$tmp/exact" <"$f" >"$f.log" &
    pids+=("$!")
done
for p in "${pids[@]}";do wait "$p";done
cat "$tmp"/part*.log
