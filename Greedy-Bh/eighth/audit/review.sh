#!/usr/bin/env bash
# Run from the review directory, passing the location of the eighth-term package.
set -euo pipefail
source_dir=${1:-.}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
python3 -B audit.py "$source_dir" | diff -u audit.txt -
sed '/^int main(/,$d' "$source_dir/verify.cpp" > "$work/proof_core.hpp"
"${CXX:-g++}" -O3 -std=c++17 -I"$work" damage.cpp -o "$work/damage"
"$work/damage" < "$source_dir/terms.txt" | diff -u damage.txt -
"${CXX:-g++}" -O3 -std=c++17 -ftrapv -D_GLIBCXX_ASSERTIONS "$source_dir/generate.cpp" -o "$work/generate"
"$work/generate" --pair > "$work/pair.txt"
diff -u pair.txt "$work/pair.txt"
tail -n 2 "$source_dir/terms.txt" | diff -u - "$work/pair.txt"
echo "Independent point audit, six damaged rows and trapped pair generation passed."
