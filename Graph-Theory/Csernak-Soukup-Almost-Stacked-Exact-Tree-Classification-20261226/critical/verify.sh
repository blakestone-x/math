#!/usr/bin/env bash
# Run the integer checks and the independent SMT cross-check.
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for name in g9 short; do
    g++ -O3 -std=c++17 -Wall -Wextra "$name.cpp" -o "$work/$name"
done
{
    echo g9.cpp
    "$work/g9"
    for name in lower.py restricted.py restricted-z3.py upper.py; do
        echo "$name"
        if [[ "$name" == restricted-z3.py ]]; then
            python3 -B -c 'import z3; print(z3.get_version_string())'
        fi
        python3 -B "$name"
    done
    echo short.cpp
    "$work/short"
} | tee "$work/run"
diff -u checks.txt "$work/run"
{
    lean -DwarningAsError=true Bridge.lean
    lean -DwarningAsError=true Restricted.lean
    lean -DwarningAsError=true Eliminate.lean
} | tee "$work/lean"
diff -u lean-check.txt "$work/lean"
