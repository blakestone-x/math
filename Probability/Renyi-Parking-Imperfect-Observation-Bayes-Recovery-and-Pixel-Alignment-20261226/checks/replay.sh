#!/bin/sh
set -eu
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1
export OMP_NUM_THREADS=1
export PYTHONDONTWRITEBYTECODE=1
export LC_ALL=C
tmp=$(mktemp -d .replay.XXXXXXXX)
trap 'rm -r -- "$tmp"' EXIT
python3 -c 'import sys,numpy,scipy;print("Python",sys.version.split()[0],"NumPy",numpy.__version__,"SciPy",scipy.__version__)'
g++ --version | head -1
for test in predict reversal affinity_bound poisson sensors sensors-adjusted atomic levels staircase moments figure; do
    result="$test.txt"
    case "$test" in
        predict) result=predictions.txt ;;
        figure) result=../steps.tex ;;
    esac
    python3 "$test.py" >"$tmp/replay.txt"
    diff -u "$result" "$tmp/replay.txt"
    echo "$test matched"
done
for test in streets coarser atoms; do
    g++ -O3 -std=c++17 -Wall -Wextra "$test.cpp" -o "$tmp/$test"
    "$tmp/$test" >"$tmp/replay.txt"
    result="$test.txt"
    if [ "$test" = streets ]; then result=streets.csv; fi
    diff -u "$result" "$tmp/replay.txt"
    echo "$test matched"
done
