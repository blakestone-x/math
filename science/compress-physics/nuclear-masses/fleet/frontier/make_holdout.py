#!/usr/bin/env python3
"""Hold-out test of extrapolation against real masses.

    python3 make_holdout.py CORE.csv TARGETS.csv [LAYERS]

Peels LAYERS (default 3) layers off the measured table.  A layer is every nuclide with a
neighbour (one step in Z or in N) that is not in the table; 12C counts as present.
CORE.csv is what is left; TARGETS.csv holds the removed nuclides with their measured
masses.  Then

    python3 predict_unmeasured.py MODEL.py --data CORE.csv --estimated TARGETS.csv

scores a model 1, 2, 3, ... steps outside the core against measurements.
"""
import csv
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
rows = list(csv.DictReader(open(os.path.join(HERE, "..", "..", "data", "ame2020_gs.csv"), newline="")))
core = {(int(r["Z"]), int(r["N"])) for r in rows} | {(6, 6)}
for _ in range(int(sys.argv[3]) if len(sys.argv) > 3 else 3):
    core -= {(z, n) for z, n in core
             if any(c not in core for c in ((z + 1, n), (z - 1, n), (z, n + 1), (z, n - 1)))}
for path, keep in ((sys.argv[1], True), (sys.argv[2], False)):
    with open(path, "w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(r for r in rows if ((int(r["Z"]), int(r["N"])) in core) == keep)
