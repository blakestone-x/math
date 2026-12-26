#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
python3 -B verify_rook.py | tee "$work/rook"
diff -u rook-check.txt "$work/rook"
python3 -B verify_small_rooks.py --check small-rooks.json | tee "$work/small"
diff -u small-check.txt "$work/small"
{
    for name in verify_prism.py verify_rectangles.py; do
        echo "$name"
        python3 -B "$name"
    done
} | tee "$work/rect"
diff -u rectangle-check.txt "$work/rect"
{
    lean -DwarningAsError=true RookArithmetic.lean
    lean -DwarningAsError=true RectangularArithmetic.lean
} | tee "$work/lean"
diff -u lean-check.txt "$work/lean"
