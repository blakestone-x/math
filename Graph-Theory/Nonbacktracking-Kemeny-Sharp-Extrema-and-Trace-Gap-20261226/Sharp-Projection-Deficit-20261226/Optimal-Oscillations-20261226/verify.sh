#!/usr/bin/env bash
# Rebuild numerical certificates into a temporary directory, then compare.
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
python3 -c 'import sys, sympy; print(sys.version.split()[0], "SymPy", sympy.__version__); assert __debug__'
for job in degree_envelope independent_envelope density phase range_certificate audit_block \
           rounding independent_rounding audit_ties audit_forest witness; do
  echo "Running $job.py"
  python3 "$job.py" > "$tmp/$job.txt"
  diff -u "$job.txt" "$tmp/$job.txt"
done
python3 plot.py > "$tmp/curve.tex"
cmp curve.tex "$tmp/curve.tex"
echo 'All eleven transcripts and the plotted coordinates agree.'
