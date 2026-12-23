"""Check that the separate word table and Lean mask literals agree bit-for-bit."""
from pathlib import Path
import re

base = Path(__file__).resolve().parent
source = (base / "Band.lean").read_text()
table = (base / "w.txt").read_text()
masks = {int(n): int(m) for n, m in re.findall(r"^  \| (\d+) => (\d+)$", source, re.M)}
words = {int(n): w for n, _, w in map(str.split, table.splitlines())}
if sorted(masks) != sorted(words):
    raise ValueError("Word indices differ from those in Band.lean")
for n, m in masks.items():
    if words[n] != format(m, f"0{2*n}b")[::-1]:
        raise ValueError(f"Word does not match the Lean mask at n={n}")
gaps = sorted(set(range(1, max(words) + 1)) - words.keys())
if f"def gaps : List ℕ := {gaps}" not in source:
    raise ValueError("Unexpected set of omitted indices in Band.lean")
print(f"All {len(words)} masks match. Missing through {max(words)}: {gaps}.")
