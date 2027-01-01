#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
flags=(-O1 -std=c++20 -fno-omit-frame-pointer -fsanitize=address,undefined -fno-sanitize-recover=all -no-pie)
g++ "${flags[@]}" main.cpp -o "$tmp/san"
python3 verify_packed.py "$tmp/san" 8 "$tmp/graphs" 512
g++ "${flags[@]}" kernels.cpp -o "$tmp/kernels"
"$tmp/kernels"
