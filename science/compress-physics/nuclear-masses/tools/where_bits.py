#!/usr/bin/env python3
"""Where a model spends its data bits.

    python3 checker/check.py fleet/NAME/model.py --detail detail.csv
    python3 tools/where_bits.py detail.csv

Groups the per-nuclide bits by mass number, measurement uncertainty, parity and shell
position, and lists the costliest nuclides.
"""
import csv, math, sys
rows = [(int(r["Z"]), int(r["N"]), float(r["mass_excess_keV"]), float(r["sigma_keV"]),
         float(r["mu_keV"]), float(r["bits"])) for r in csv.DictReader(open(sys.argv[1]))]
n = len(rows); tot = sum(r[5] for r in rows); FLOOR = 0.5 * math.log2(2 * math.pi)
print("nuclides %d, data bits %.0f, %.2f per nuclide; floor %.0f" % (n, tot, tot / n, n * FLOOR))
def table(title, key, labels):
    print("\n" + title)
    groups = {}
    for r in rows:
        groups.setdefault(key(r), []).append(r)
    for k in sorted(groups):
        g = groups[k]; b = sum(r[5] for r in g)
        err = sorted(abs(r[2] - r[4]) for r in g)
        print("  %-22s n=%4d  bits %6.0f (%4.1f%%)  per nuclide %5.2f  median |err| %7.1f keV  median sigma %7.2f keV" % (
            labels(k), len(g), b, 100 * b / tot, b / len(g), err[len(err) // 2],
            sorted(r[3] for r in g)[len(g) // 2]))
table("By mass number", lambda r: (0 if r[0] + r[1] < 16 else 1 if r[0] + r[1] < 40 else 2 if r[0] + r[1] < 100 else 3 if r[0] + r[1] < 200 else 4),
      lambda k: ["A < 16", "16 <= A < 40", "40 <= A < 100", "100 <= A < 200", "A >= 200"][k])
import bisect
sig = sorted(r[3] for r in rows); cuts = [sig[int(n * q)] for q in (0.2, 0.4, 0.6, 0.8)]
table("By measurement uncertainty (fifths)", lambda r: bisect.bisect_right(cuts, r[3]),
      lambda k: "sigma fifth %d (<= %s keV)" % (k + 1, ("%.2g" % cuts[k]) if k < 4 else "%.3g" % sig[-1]))
table("By parity", lambda r: (r[0] % 2, r[1] % 2), lambda k: {(0, 0): "even-even", (0, 1): "even Z, odd N", (1, 0): "odd Z, even N", (1, 1): "odd-odd"}[k])
magic = (8, 20, 28, 50, 82, 126)
table("By shell position", lambda r: (0 if (r[0] in magic or r[1] in magic) else 1 if (min(abs(r[0] - m) for m in magic) <= 1 or min(abs(r[1] - m) for m in magic) <= 1) else 2),
      lambda k: ["Z or N magic", "one step from magic", "elsewhere"][k])
# bits above the floor vs log2(error scale / sigma)
excess = tot - n * FLOOR
top = sorted(rows, key=lambda r: -r[5])
c = 0; k = 0
for r in top:
    c += r[5]; k += 1
    if c >= tot / 2: break
print("\nhalf of all data bits are spent on the %d costliest nuclides (%.0f%%)" % (k, 100 * k / n))
print("geometric-mean ratio of error scale to measurement error implied by the excess: 2^%.2f = %.0f" % (excess / n, 2 ** (excess / n)))
print("costliest ten:", ", ".join("Z=%d N=%d %.0f bits (err %.0f keV, sigma %.3g)" % (r[0], r[1], r[5], r[2] - r[4], r[3]) for r in top[:10]))
