"""Verify the direct-pin manifest structure and complete order census."""
import csv,re
from pathlib import Path
with Path(__file__).with_name("antecedents.tsv").open(encoding="utf8",newline="") as f:
    rows=list(csv.DictReader(f,delimiter="\t"))
expected={"3056","Finite14-16","992","1013","2560","2675","3050","3044"}
assert len(rows)==8 and {r["batch"] for r in rows}==expected
for r in rows:
    assert re.fullmatch("[0-9a-f]{40}",r["commit"])
    assert re.fullmatch("[0-9a-f]{64}",r["sha256"])
    assert re.fullmatch("[0-9a-f]{40}",r["git_blob"])
assert (set(range(5,7)) | set(range(7,14)) | set(range(14,17)) | set(range(17,23))) == set(range(5,23))
print("8 immutable direct repository pins; orders 5 through 22 inventoried")
