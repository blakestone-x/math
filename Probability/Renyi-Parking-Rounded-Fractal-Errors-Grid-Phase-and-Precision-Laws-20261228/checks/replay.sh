#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
work=$(mktemp -d .replay.XXXXXXXX)
trap 'rm -rf -- "$work"' EXIT
export LC_ALL=C
export OPENBLAS_NUM_THREADS=1
export OMP_NUM_THREADS=1
for name in heat phase_check coarse-check grid offsets extra; do
    python3 -B "checks/$name.py" > "$work/$name.txt"
    diff -u "checks/$name.txt" "$work/$name.txt"
    echo "$name matched"
done
python3 -B checks/plots.py "$work"
for fig in heatplot cubeplot oneplot; do
    diff -u "$fig.tex" "$work/$fig.tex"
done
echo 'three figure sources matched'
python3 -B formal/sweep.py > "$work/sweep.txt"
diff -u formal/sweep.txt "$work/sweep.txt"
echo 'integer cross-checks matched'
g++ -std=c++17 -O3 -Wall -Wextra -pedantic checks/streets.cpp -o "$work/streets"
"$work/streets" > "$work/streets.txt"
diff -u checks/streets.txt "$work/streets.txt"
echo 'coupled street simulations matched'
