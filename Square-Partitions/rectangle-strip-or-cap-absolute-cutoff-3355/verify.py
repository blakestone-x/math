"""Run: python3 verify.py /path/to/the/pinned/1677/profiles.txt"""
import sys
from pathlib import Path
from fractions import Fraction as Q

rows = [[int(v) for v in row.split()] for row in
        Path(sys.argv[1]).read_text().splitlines() if row.strip()]
r, profiles = rows[0], rows[1:]
assert len(r) == 21 and [row[0] for row in profiles] == list(range(5, 41))
assert all(len(row) == row[0] + 3 for row in profiles)
assert min(r) == 888198 and min(prof[1] for prof in profiles) == 317379
assert max(i * slope for i, slope, *_ in profiles) == 52921110
assert Q(min(r), 10**6) >= Q(7, 8)
assert Q(r[0] + r[-1] + 2 * sum(r[1:-1]), 40 * 10**6) >= 1
assert Q(317379, 10**6) >= Q(1, 4)
assert Q(52921110, 40 * 10**6) < Q(69, 40)
assert (2 + Q(21, 10) / Q(7, 8)) == Q(22, 5)
assert (Q(21, 10) + 2 * Q(22, 5)) / (2 - Q(69, 40)) == Q(436, 11)
assert 50 - Q(42, 5) - Q(436, 11) == Q(108, 55) > 0
print("Pinned profile and slack arithmetic checks passed.")
