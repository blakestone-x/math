#!/usr/bin/env python3
import csv, re, sys
from pathlib import Path
p = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).with_name("sources.tsv")
with p.open(encoding="utf-8", newline="") as f:
    rows = list(csv.DictReader(f, delimiter="\t"))
if [r["batch"] for r in rows] != ["2199","1319","2215","2356","2375","2385","2375-chart.cpp","2375-replay.txt"]:
    raise ValueError("source roster")
for r in rows:
    if int(r["bytes"]) <= 0:
        raise ValueError("source size")
    for k,n in [("sha256",64),("git_blob",40),("commit",40)]:
        if not re.fullmatch("[0-9a-f]{%d}" % n, r[k]):
            raise ValueError("invalid digest")
if len({r["commit"] for r in [rows[4], rows[6], rows[7]]}) != 1:
    raise ValueError("2375 certificate lineage")
print("3067 dependency roster: six theorem sources and two literal chart files.")
