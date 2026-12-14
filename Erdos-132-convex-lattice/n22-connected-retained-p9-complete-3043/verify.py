"""Offline check of the immutable direct-pin table."""
import csv, re
from pathlib import Path
with Path(__file__).with_name("antecedents.tsv").open(encoding="utf8",newline="") as f:
    rows=list(csv.DictReader(f,delimiter="\t"))
assert len(rows)==5 and {int(r["batch"]) for r in rows}=={2986,3002,3032,3036,3040}
for r in rows:
    assert re.fullmatch("[0-9a-f]{40}",r["commit"])
    assert re.fullmatch("[0-9a-f]{64}",r["sha256"])
    assert re.fullmatch("[0-9a-f]{40}",r["git_blob"])
    assert r["path"].startswith("Erdos-132-convex-lattice/") and r["path"].endswith("/theorem.md")
print("5 immutable direct pins; manifest structure checked")
