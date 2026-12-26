#!/usr/bin/env bash
# Use the Python packages listed in requirements.txt. GENG is optional.
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
python3 - <<'PY'
import sys, networkx, sympy
assert __debug__
print("Python", sys.version.split()[0], "NetworkX", networkx.__version__, "SymPy", sympy.__version__)
PY
for file in blocks.py audit_leverage.py check_walk.py 'partial.py --atlas' design.py phase.py check_phase.py; do
  echo "== $file =="
  python3 $file
done
echo "== spectral.py (floating point) =="
python3 spectral.py
if [[ -n "${GENG:-}" ]]; then
  echo "== geng -q -C 8 | blocks.py --g6 =="
  "$GENG" -q -C 8 | python3 blocks.py --g6
  echo "== audit_leverage.py --geng GENG =="
  python3 audit_leverage.py --geng "$GENG"
fi
echo 'All requested checks passed.'
