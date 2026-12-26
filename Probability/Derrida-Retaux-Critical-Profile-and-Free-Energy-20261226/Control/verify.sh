#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
python3 series.py | diff -u series.txt -
python3 jet_check.py | diff -u jet_check.txt -
echo "Rational example and formal polynomial checks reproduced."
