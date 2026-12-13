"""Clean-room exact endpoint review for the B=1000 interval claim.

This file deliberately imports neither b1000-extension/interval_certificate.py
nor either public primal/dual verifier.  It reads only the saved integer
witnesses and recomputes the endpoint functionals with Fraction arithmetic.

The B-independent all-shell spectral inequality is replayed separately by
the already independent cycle-4 verifier; see review.md and spectral.txt.
"""

from fractions import Fraction as F
from hashlib import sha256
from math import comb
from pathlib import Path
import json
import sys


sys.set_int_max_str_digits(0)
HERE = Path(__file__).resolve().parent
PUBLIC = HERE.parent / "b1000-sharp"
DUAL = PUBLIC / "B1000D3.json"
PRIMAL = PUBLIC / "dim4-1000.json"

EXPECTED = {
    "B1000D3.json": "746c5b8144213e0084fd25557b59c626cb0e2916b58e7f06badac81ed09ecf28",
    "dim4-1000.json": "2292722552351d6d7c864a5ccdfbeb34af8c436b17708f8296bfc14bcfcf46ad",
}


def poly_add(a, b):
    ans = [F(0)] * max(len(a), len(b))
    for i, v in enumerate(a):
        ans[i] += v
    for i, v in enumerate(b):
        ans[i] += v
    return ans


def poly_mul(a, b):
    ans = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            ans[i + j] += x * y
    return ans


def poly_derivative(a):
    return [i * a[i] for i in range(1, len(a))]


def average_01(a):
    return sum((c / (i + 1) for i, c in enumerate(a)), F(0))


def shifted_legendre_through(n):
    """Monomial coefficients of P_k(2x-1), generated from recurrence."""
    out = [[F(1)]]
    if n == 0:
        return out
    out.append([F(-1), F(2)])
    for k in range(1, n):
        # ((2k+1)(2x-1)P_k-kP_{k-1})/(k+1)
        xp = [F(0)] * (len(out[k]) + 1)
        for i, c in enumerate(out[k]):
            xp[i] -= c
            xp[i + 1] += 2 * c
        num = [c * (2 * k + 1) for c in xp]
        for i, c in enumerate(out[k - 1]):
            num[i] -= k * c
        out.append([c / (k + 1) for c in num])
    return out


def dual_integrals_and_lambda():
    d = json.loads(DUAL.read_text())
    p, scale = d["p"], d["scale"]
    assert p == 28 and scale == 10**18
    assert d["ks"] == [32, 34, 485, 3601, 3866, 21640,
                       100570, 530180, 3898161]
    mesh, hrows = d["mesh"], d["h"]
    assert len(hrows) + 1 == len(mesh)
    basis = shifted_legendre_through(p)
    half_denominator = 2 * mesh[-1]
    integral_h = F(0)
    integral_h2 = F(0)
    for left, right, coefficients in zip(mesh, mesh[1:], hrows):
        H = [F(0)]
        for c, P in zip(coefficients, basis):
            H = poly_add(H, [F(c, scale) * x for x in P])
        width = F(right - left, half_denominator)
        # The witness stores one reflected half of the slab.
        integral_h += 2 * width * average_01(H)
        integral_h2 += 2 * width * average_01(poly_mul(H, H))
    reserve_lambda = F(d["l"], scale) * F(80001, 80000)
    assert integral_h > 0 and integral_h2 > 0 and reserve_lambda > 0
    return integral_h, integral_h2, reserve_lambda


def affine_subcell(poly, j, count=10):
    """Coefficients of poly((j+y)/count) in y."""
    ans = [F(0)]
    for degree, c in enumerate(poly):
        term = [F(0)] * (degree + 1)
        for power in range(degree + 1):
            term[power] = (c * comb(degree, power)
                           * j**(degree - power) / count**degree)
        ans = poly_add(ans, term)
    return ans


def ceil_fraction(x):
    return -((-x.numerator) // x.denominator)


def degree_elevated_bernstein6(power):
    power = list(power) + [F(0)] * (7 - len(power))
    # Exact power-to-Bernstein conversion at fixed degree six.
    return [sum((power[i] * F(comb(k, i), comb(6, i))
                 for i in range(k + 1)), F(0)) for k in range(7)]


def primal_endpoint_lower(B):
    """Rebuild the reflected piecewise-cubic D4 trial and its flux lower bound."""
    nodes, vectors, unused_scale, profiles = json.loads(PRIMAL.read_text())
    del unused_scale
    Z, Y, ROUND = 10**12, 10**20, 10**25
    assert nodes[0] == 0 and nodes[-1] == Z // 2
    assert len(vectors) == len(profiles) == 7
    radii = [sum(x * x for x in vector) for vector in vectors]
    assert all(len(vector) <= 3 for vector in vectors)
    assert all(len(row) == 2 * len(nodes) for row in profiles)
    assert all(row[0] == row[1] == row[-1] == 0 for row in profiles)

    # Each local polynomial is in x=(z-z_left)/panel_width.  Accumulate an
    # outward-rounded upper bound on the reflected total gradient energy.
    panel_data = []
    energy_ticks = 0
    for panel, (zl, zr) in enumerate(zip(nodes, nodes[1:])):
        width = F(zr - zl, Z)
        cubics = []
        for radius, row in zip(radii, profiles):
            value0, slope0, value1, slope1 = (
                F(x, Y) for x in row[2 * panel:2 * panel + 4])
            d0, d1 = width * slope0, width * slope1
            cubic = [value0, d0,
                     3 * (value1 - value0) - 2 * d0 - d1,
                     2 * (value0 - value1) + d0 + d1]
            cubics.append(cubic)
            first = poly_derivative(cubic)
            second = poly_derivative(first)
            e = width * radius * average_01(poly_mul(cubic, cubic))
            e += F(2, 1) / width * average_01(poly_mul(first, first))
            e += F(1, radius) / width**3 * average_01(poly_mul(second, second))
            # Reflection doubles this panel contribution.  Ceiling each term
            # separately makes the saved denominator an upper energy bound.
            energy_ticks += ceil_fraction(2 * ROUND * e)
        panel_data.append((width, cubics))
    energy_upper = F(energy_ticks, ROUND)
    assert energy_upper > 0

    # Scale the base profiles by B/sqrt(energy_upper).  Their actual energy
    # is then <= B^2.  Conductivity is 1+(B^2/2)sum(w_i^2)/energy_upper.
    b = B * B / 2
    resistance_upper = F(0)
    minimum_lower_coefficient = None
    for width, cubics in panel_data:
        for subcell in range(10):
            conductivity = [F(1)]
            for cubic in cubics:
                w = affine_subcell(cubic, subcell)
                conductivity = poly_add(
                    conductivity,
                    [b * c / energy_upper for c in poly_mul(w, w)])
            mean = average_01(conductivity)
            variance = (average_01(poly_mul(conductivity, conductivity))
                        - mean * mean)
            bernstein = degree_elevated_bernstein6(conductivity)
            floor = min(bernstein)
            assert floor > 0 and variance >= 0 and mean > 0
            if minimum_lower_coefficient is None or floor < minimum_lower_coefficient:
                minimum_lower_coefficient = floor
            # Exact identity: int 1/f = 1/mu + int(f-mu)^2/(mu^2 f).
            reciprocal_upper = 1 / mean + variance / (floor * mean * mean)
            resistance_upper += 2 * width * reciprocal_upper / 10
    assert resistance_upper > 0
    return 1 / resistance_upper, energy_ticks, radii, minimum_lower_coefficient


def fraction_fingerprint(q):
    raw = f"{q.numerator}/{q.denominator}".encode()
    return (len(str(q.numerator)), len(str(q.denominator)),
            sha256(raw).hexdigest())


def main():
    for path in (DUAL, PRIMAL):
        digest = sha256(path.read_bytes()).hexdigest()
        assert digest == EXPECTED[path.name], (path.name, digest)
        print("source", path.name, digest)

    bminus = F(1999993, 2000)
    bplus = F(2000007, 2000)
    I, J, lam = dual_integrals_and_lambda()
    upper = (J + (bplus * bplus / 2) * lam) / (I * I)
    lower, ticks, radii, min_bern = primal_endpoint_lower(bminus)
    gap = lower - upper

    upper_bar = F(135862713, 500000)
    lower_bar = F(3396569, 12500)
    margin = F(47, 500000)
    assert lower > lower_bar > upper_bar > upper
    assert lower_bar - upper_bar == margin
    assert gap > margin

    print("interval", bminus, bplus)
    print("lambda", lam.numerator, lam.denominator)
    print("I fingerprint", *fraction_fingerprint(I))
    print("J fingerprint", *fraction_fingerprint(J))
    print("U3(Bplus)", upper.numerator, upper.denominator)
    print("L4(Bminus) fingerprint", *fraction_fingerprint(lower))
    print("gap fingerprint", *fraction_fingerprint(gap))
    print("diagnostic decimals", float(lower), float(upper), float(gap))
    print("energy ticks", ticks, "radii", radii,
          "positive Bernstein floor", min_bern > 0)
    print("strict chain L4 >", lower_bar, ">", upper_bar, "> U3")
    print("gap >", margin)
    print("PASS: exact closed interval certificate")


if __name__ == "__main__":
    main()
