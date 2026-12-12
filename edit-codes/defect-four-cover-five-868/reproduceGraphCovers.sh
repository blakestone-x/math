#!/usr/bin/env bash
# Usage: bash reproduceGraphCovers.sh <t4cover5|t4cover4|fullt15>
# Emits all primary and independent arithmetic and verifies the committed SHA manifest.
set -euo pipefail
export LC_ALL=C
case "$1" in t4cover5) t=4; c=5;;t4cover4) t=4;c=4;;fullt15)t=15;c=0;;*)echo "Unknown scope" >&2;exit 1;;esac
for f in graphByDegree audit8graphs greyGraphList greyStage greyStageFast greyAuditPairs t17Phase phaseScalar seamStream markedSeamAudit; do g++ -O3 -std=c++17 "$f.cpp" -o "$f";done
out="reproduced-$1"; mkdir -p "$out"
if ((t==4));then
 ./graphByDegree 8 >"$out/topology"; ./audit8graphs <"$out/topology" >"$out/coverage"
 python3 - "$out/topology" "$c" >"$out/graphs" <<'PY'
import sys
for ln in open(sys.argv[1]):
 m,cover=map(int,ln.split())
 if cover==int(sys.argv[2]):print(((1<<36)-1)^m)
PY
 bash continueSparseGrey.sh "$out"
else
 ./greyGraphList 6 >"$out/graphs"; bash continueGrey.sh "$out"
fi
if grep -h "^WIN" "$out"/W.*;then echo "unexpected distance-ten witness" >&2;exit 2;fi
bash auditSparse.sh "$out"
python3 catalogueReport.py table "$out" >"$out/summary.tsv";python3 catalogueReport.py manifest "$out" | sort -nk1,1 >"$out/manifest.txt";cmp manifest.txt "$out/manifest.txt"
python3 catalogueReport.py witness "$out" >"$out/survivors.txt";python3 checkSurvival.py <"$out/survivors.txt";python3 catalogueReport.py status "$out"
