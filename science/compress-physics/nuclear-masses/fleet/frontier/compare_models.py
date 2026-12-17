#!/usr/bin/env python3
"""Where two models disagree with each other outside the table.

    python3 compare_models.py detail_A.csv detail_B.csv

z_ab = (prediction_A - prediction_B) / sqrt(spread_A^2 + spread_B^2), from the detail
files written by predict_unmeasured.py.
"""
import csv
import math
import sys

a = {(r["Z"], r["N"]): r for r in csv.DictReader(open(sys.argv[1], newline=""))}
b = {(r["Z"], r["N"]): r for r in csv.DictReader(open(sys.argv[2], newline=""))}
rows = []
for k, ra in a.items():
    rb = b[k]
    d = float(ra["prediction_keV"]) - float(rb["prediction_keV"])
    z = d / math.hypot(float(ra["spread_keV"]), float(rb["spread_keV"]))
    rows.append((ra["nuclide"], int(ra["steps_from_measured"]),
                 int(ra["normal_context"]) and int(rb["normal_context"]),
                 int(ra["populated"]) and int(rb["populated"]), d, z, ra, rb))


def show(label, g):
    if not g:
        return
    zs = sorted(abs(r[5]) for r in g)
    ds = sorted(abs(r[4]) for r in g)
    print("%-12s n=%4d rms z_ab %6.2f  |z_ab|>2: %5.1f%%  >3: %5.1f%%  median |A-B| %7.0f keV"
          % (label, len(g), math.sqrt(sum(z * z for z in zs) / len(g)),
             100 * sum(z > 2 for z in zs) / len(g), 100 * sum(z > 3 for z in zs) / len(g),
             ds[len(ds) // 2]))


show("all", rows)
show("normal", [r for r in rows if r[2]])
show("populated", [r for r in rows if r[3]])
for s in (1, 2, 3, 4):
    show("steps %d" % s, [r for r in rows if r[1] == s])
show("steps 5+", [r for r in rows if r[1] >= 5])
for label, idx in (("normal", 2), ("populated", 3)):
    print("\n15 largest |z_ab|, both models in %s context" % label)
    for r in sorted((r for r in rows if r[idx]), key=lambda r: -abs(r[5]))[:15]:
        print("%-6s steps=%d A=%10.1f +-%7.1f  B=%10.1f +-%7.1f  est=%9s +-%5s  A-B=%8.1f z_ab=%6.2f"
              % (r[0], r[1], float(r[6]["prediction_keV"]), float(r[6]["spread_keV"]),
                 float(r[7]["prediction_keV"]), float(r[7]["spread_keV"]),
                 r[6]["estimate_keV"], r[6]["estimate_sigma_keV"], r[4], r[5]))
