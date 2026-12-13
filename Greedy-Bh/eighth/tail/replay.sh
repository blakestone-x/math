#!/usr/bin/env bash
# From the checked-out project with earlier input tables in place.
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -B derive.py "$tmp" > "$tmp/derivation.txt"
for f in digits.txt polynomials.txt models.txt derivation.txt; do
    diff -u "$f" "$tmp/$f"
done
cat "$tmp/derivation.txt"
"${CXX:-g++}" -std=c++17 -O3 -Wall -Wextra cover.cpp -o "$tmp/cover"
"$tmp/cover" < "$tmp/models.txt" > "$tmp/coverage.txt"
diff -u coverage.txt "$tmp/coverage.txt"
cat "$tmp/coverage.txt"
python3 -B admissible.py > "$tmp/admissibility.txt"
diff -u admissibility.txt "$tmp/admissibility.txt"
cat "$tmp/admissibility.txt"
python3 -B audit.py > "$tmp/audit.txt"
diff -u audit.txt "$tmp/audit.txt"
cat "$tmp/audit.txt"
