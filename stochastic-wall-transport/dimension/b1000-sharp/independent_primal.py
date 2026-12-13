"""Independent exact-rational audit of the d=4, B=1000 primal witness.

Unlike public/verify.py, this script expands every Hermite cubic directly in
physical rational coordinates.  It recomputes the rounded-up energy and then
uses the same stated Bernstein/variance reciprocal inequality on ten exact
subcells per panel.  It does not import the public verifier or its matrices.
"""

import json
import math
from fractions import Fraction as Q
from pathlib import Path

B = 1000
N = 10
P = 10**25
Z = 10**12
Y = 10**20


def add(a, b):
    c = [Q(0)] * max(len(a), len(b))
    for i, x in enumerate(a):
        c[i] += x
    for i, x in enumerate(b):
        c[i] += x
    return c


def mul(a, b):
    c = [Q(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i + j] += x * y
    return c


def deriv(a):
    return [Q(i) * a[i] for i in range(1, len(a))]


def integ01(a):
    return sum((x / (i + 1) for i, x in enumerate(a)), Q(0))


def compose_subcell(a, j):
    """Return coefficients of a((j+y)/N), as a polynomial in y."""
    out = [Q(0)]
    for r, x in enumerate(a):
        term = [Q(0)] * (r + 1)
        for i in range(r + 1):
            term[i] = x * math.comb(r, i) * j ** (r - i) / N**r
        out = add(out, term)
    return out


def ceil_fraction(x):
    return -(-x.numerator // x.denominator)


def main():
    src = Path(__file__).with_name("dim4-1000.json")
    z, vectors, scale, rows = json.loads(src.read_text())
    radii2 = [sum(a * a for a in v) for v in vectors]
    assert len(rows) == len(radii2)
    assert z[0] == 0 and z[-1] == Z // 2

    # Store the physical Hermite cubic on each half-panel in x in [0,1].
    panels = []
    energy_units = 0
    for i, (zl, zr) in enumerate(zip(z, z[1:])):
        h = Q(zr - zl, Z)
        cubics = []
        for t, row in zip(radii2, rows):
            a, u, c, v = (Q(q, Y) for q in row[2 * i : 2 * i + 4])
            hu, hv = h * u, h * v
            cubic = [a, hu, 3 * (c - a) - 2 * hu - hv,
                     2 * (a - c) + hu + hv]
            cubics.append(cubic)
            wx = deriv(cubic)
            wxx = deriv(wx)
            panel_energy = h * t * integ01(mul(cubic, cubic))
            panel_energy += Q(2, 1) / h * integ01(mul(wx, wx))
            panel_energy += Q(1, t) / h**3 * integ01(mul(wxx, wxx))
            # Reflection is part of the modal cost; round each modal panel up.
            energy_units += ceil_fraction(2 * P * panel_energy)
        panels.append((h, cubics))
    ebar = Q(energy_units, P)

    b = Q(B * B, 2)
    resistance_upper = Q(0)
    min_bernstein = None
    for h, cubics in panels:
        for j in range(N):
            f = [Q(1)]
            for cubic in cubics:
                w = compose_subcell(cubic, j)
                f = add(f, [b * q / ebar for q in mul(w, w)])
            f += [Q(0)] * (7 - len(f))
            mean = integ01(f)
            second = integ01(mul(f, f))
            variance = second - mean * mean
            bern = []
            for k in range(7):
                bern.append(sum((f[i] * math.comb(k, i) / math.comb(6, i)
                                 for i in range(k + 1)), Q(0)))
            lo = min(bern)
            assert lo > 0 and variance >= 0
            min_bernstein = lo if min_bernstein is None else min(min_bernstein, lo)
            reciprocal = 1 / mean + variance / (lo * mean * mean)
            resistance_upper += 2 * h * reciprocal / N

    flux_lower = 1 / resistance_upper
    public_lower = Q(5000000000000000000000000, 18400822603157160215809)
    micro = flux_lower.numerator * 10**6 // flux_lower.denominator
    print("vectors", vectors)
    print("squared radii", radii2)
    print("rounded energy units", energy_units)
    print("minimum Bernstein coefficient positive", min_bernstein > 0)
    print("certified rational threshold", 271726982, 10**6)
    print("public lower exact", public_lower.numerator, public_lower.denominator)
    print("lower", micro, "micro")
    print("lower decimal", float(flux_lower))
    assert flux_lower >= public_lower >= Q(271726982, 10**6)


if __name__ == "__main__":
    main()
