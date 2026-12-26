#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
{
    for name in verify_insertions.py verify_marks.py verify_parallel.py verify_cactus.py \
                verify_general.py verify_multipliers.py verify_asymmetry.py verify_transfer.py; do
        echo "$name"
        python3 -B "$name"
    done
} | tee "$work/run"
diff -u checks.txt "$work/run"
{
    lean -DwarningAsError=true Quadratic.lean
    lean -DwarningAsError=true Five.lean
} | tee "$work/lean"
diff -u lean-check.txt "$work/lean"
