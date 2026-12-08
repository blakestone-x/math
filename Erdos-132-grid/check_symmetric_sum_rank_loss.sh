#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
out="$(mktemp -d)"
trap 'rm -rf -- "$out"' EXIT
CXX="${CXX:-g++}"
PYTHON="${PYTHON:-python3}"
NODE="${NODE:-node}"
"$PYTHON" verify_symmetric_low_degree_index_trim.py
"$NODE" verify_symmetric_low_degree_two_sum_projection.js | "$PYTHON" verify_symmetric_low_degree_two_sum_fibers.py
for key in rational_three rational_four quadratic_three quadratic_four; do
  "$CXX" -std=c++17 -O3 "verify_symmetric_${key}_sum_projection.cpp" -o "$out/$key"
  if [ "$key" = rational_three ]; then
    "$out/$key" > "$out/rational_three.jsonl"
    "$PYTHON" - "$out/rational_three.jsonl" <<'PY'
import json
import sys
records = [json.loads(line) for line in open(sys.argv[1], encoding="utf-8")]
f = [r for r in records if r["kind"] == "final"]
assert len(f) == 2
assert [(r["ord"], r["planes"], r["spans"]) for r in f] == [
    (1, 1998828, 6298298), (-1, 2291789, 7286272)
]
assert all(r["rank4"] == r["order"] == r["hit"] == 0 and not r["K"] for r in f)
for r in f:
    print(json.dumps(r))
PY
  else
    "$out/$key" | "$PYTHON" "verify_symmetric_${key}_sum_fibers.py"
  fi
done
