#!/usr/bin/env python3
"""Check the immutable dependency roster for 3066, not geometric proofs."""
from pathlib import Path
import csv
import re
import sys

p = Path(sys.argv[1]) if len(sys.argv) == 2 else Path(__file__).with_name("sources.tsv")
with p.open(encoding="utf-8", newline="") as f:
    rows = list(csv.DictReader(f, delimiter="\t"))
want = [
    ("3061", "424e4a1f3569fe12f61b80e5e3cf21a0256a3d7a", "10364"),
    ("2356", "05b50c12b67469fdc6f8647ac555fc4adced8c7a", "12386"),
    ("2339", "dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a", "35797"),
]
if [(r["batch"], r["commit"], r["bytes"]) for r in rows] != want:
    raise ValueError("wrong source roster")
for r in rows:
    if not r["path"].endswith("-" + r["batch"] + "/theorem.md"):
        raise ValueError("wrong source path")
    if not re.fullmatch("[a-f0-9]{64}", r["sha256"]) or not re.fullmatch("[a-f0-9]{40}", r["git_blob"]):
        raise ValueError("wrong digest syntax")
print("3066 pinned roster: 3061 original ledger; 2356 original word; 2339 all-order original P4/P4 cut scope.")
