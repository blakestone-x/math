#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
{
    for script in verify_delay.py verify_rank.py verify_limits.py; do
        echo "$script"
        python3 -B "$script"
    done
    lean -DwarningAsError=true Delay.lean
} | diff -u checks.txt -
echo "Delay calculations and Lean axiom report match."
