"""Check the frozen direct-pin manifest for synthesis 3023. Standard library only."""
import csv,re
from pathlib import Path
pin_file = Path(__file__).with_name("antecedents.tsv")
with pin_file.open(encoding="utf8", newline="") as f:
    rows = list(csv.DictReader(f, delimiter="\t"))
expected = {2199,2215,2961,2965,2977,2984,2989,2990,2991,3002,3011,3018}
assert len(rows) == len(expected)
assert {int(row["batch"]) for row in rows} == expected
for row in rows:
    assert re.fullmatch(r"[0-9a-f]{40}",row["commit"])
    assert re.fullmatch(r"[0-9a-f]{64}",row["sha256"])
    assert re.fullmatch(r"[0-9a-f]{40}",row["git_blob"])
    assert row["path"].startswith("Erdos-132-convex-lattice/")
    assert row["path"].endswith("/theorem.md")
print("12 immutable direct pins; manifest structure checked")
