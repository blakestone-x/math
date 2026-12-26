#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1 OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
python3 - <<'PY'
import sys, networkx, numpy, sympy
assert __debug__
print("Python", sys.version.split()[0], "NetworkX", networkx.__version__,
      "NumPy", numpy.__version__, "SymPy", sympy.__version__)
PY
for name in endpoint_certificate independent_polynomial terminals independent_terminals \
            prefix_partitions prefix_forest refinement_check examples atlas huffman; do
    echo "== $name.py =="
    python3 "$name.py"
done
echo "Checks completed."
