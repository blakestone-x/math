#!/usr/bin/env bash
# Reproduce the finite checks against the saved output. No network is used.
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
export PYTHONDONTWRITEBYTECODE=1
python3 check.py | diff -u checks.txt -
cat checks.txt
python3 probe.py | diff -u probes.txt -
cat probes.txt
