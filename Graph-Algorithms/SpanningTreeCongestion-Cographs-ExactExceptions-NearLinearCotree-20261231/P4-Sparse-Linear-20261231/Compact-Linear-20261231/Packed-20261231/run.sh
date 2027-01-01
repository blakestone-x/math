#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cxx=(g++ -std=c++20 -O2 -Wall -Wextra -Werror)
"${cxx[@]}" main.cpp -o "$tmp/stc"
"${cxx[@]}" kernels.cpp -o "$tmp/kernels"
"$tmp/kernels"
python3 verify_packed.py "$tmp/stc" "${1:-12}" "$tmp/graphs" 1000
python3 tough.py "$tmp/stc" 300
g++ -std=c++17 -O3 ../exact.cpp -o "$tmp/exact"
split -n l/6 "$tmp/graphs" "$tmp/part"
pids=()
for f in "$tmp"/part*; do
    "$tmp/exact" <"$f" >"$f.log" &
    pids+=("$!")
done
for p in "${pids[@]}"; do wait "$p"; done
cat "$tmp"/part*.log
python3 scale.py "$tmp/stc" 15
