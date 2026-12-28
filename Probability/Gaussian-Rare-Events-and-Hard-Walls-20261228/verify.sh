#!/usr/bin/env bash
# Reproduce the finite checks against the saved output. No network is used.
set -euo pipefail
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
export PYTHONDONTWRITEBYTECODE=1
python3 check.py | diff -u checks.txt -
cat checks.txt
python3 selection_check.py | diff -u selection_checks.txt -
cat selection_checks.txt
python3 pressure_probe.py | diff -u pressure_probes.txt -
cat pressure_probes.txt
python3 spectrum_probe.py | diff -u spectrum_probes.txt -
cat spectrum_probes.txt
