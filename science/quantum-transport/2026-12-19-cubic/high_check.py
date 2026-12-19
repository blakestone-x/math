"""Replay the order 9–20 boxes with the same exact checker as orders 2–8."""
from pathlib import Path
import json
from certify import prove

if not __debug__:
    raise RuntimeError("Enable Python assertions")

rows = json.loads(Path(__file__).with_name('boxes9-20.json').read_text())
assert [row['n'] for row in rows] == list(range(9,21))
for row in rows:
    prove(row)
