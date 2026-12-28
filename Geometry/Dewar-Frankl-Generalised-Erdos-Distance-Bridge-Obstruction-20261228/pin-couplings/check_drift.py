"""Exact arithmetic diagnostics for drift.md. Python 3.10+."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import gcd, isqrt
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("run with assertions enabled")


def drift():
    # Multiplicative forms of the symmetric drift and the large entries
    # which can be charged simultaneously. Factors may be close to one.
    levels = (1, 2, 7, 96, 97, 98, 2**24, 2**25, 2**48)
    cases = opposite = 0
    for a, b, c, d in product(levels, repeat=4):
        x, y = F(a, c), F(b, d)
        forward = (2+x+y)/4
        reverse = (2+1/x+1/y)/4
        up = max(x, y, 1)
        down = max(1/x, 1/y, 1)
        # The two large contributions use opposite directions.
        assert forward*reverse >= up*down/16
        z = max(up, down)
        assert forward*reverse >= 1+(z+1/z-2)/8
        assert forward*reverse <= z**2
        assert (forward*reverse == 1) == (a == c and b == d)
        cases += 1
        opposite += min(up, down) >= 2**20
    print("symmetric drift tests", cases, "two large directions", opposite)


def saturation(alpha):
    # Reuse only the exact linear form and Farkas routines from UW.
    uw = run_path(str(Path(__file__).with_name("check_unequal_widths.py")))
    (dy, dz, h, a, b, q, ty, tz, by, bz, bx, fx, fy, fz,
     vy, vz) = uw["variables"](16)
    # q relaxes the lower threshold P0. For y,z each second
    # inequality uses the drift and the first omits it. T may exceed
    # D on either arm. Only v+T <= 2D (up to errors) is imposed.
    # Relax every listed estimate by 1/1000 and ask whether all
    # exponents can be at least -1/100 at total D=1.
    e = F(1, 1000)
    common = [dy+dz-1, 1-dy-dz, h-alpha/2*(vy+vz)-e, a-b-e, b-a-e,
              ty+vy-2*dy-e, tz+vz-2*dz-e, 2*ty-q-e, 2*tz-q-e,
              h+a+b-q-e, h+a+b-by-bz-e, 2*h-bx-by-bz-e,
              ty-fx-fy-e, tz-fx-fz-e, by-q-e, bz-q-e]
    alternatives = (
        [(-a,), (b-a-ty,)],
        [(-b,), (a-b-tz,)],
        [(h+a+2*e-c,) for c in (bx+fx, q)],
        [(h+b+e-c, h+b+e-dz+tz-c) for c in (by+fy, q)],
        [(h+a+e-c, h+a+e-dy+ty-c) for c in (bz+fz, q)],
    )
    certificates = []
    for selected in product(*alternatives):
        forms = common + [-F(1, 100)-u for pair in selected for u in pair]
        certificates.append(uw["contradiction"](forms))
    print("alpha", alpha, "infeasible branches", len(certificates),
          "certificate sizes", min(certificates), "through", max(certificates))


def prime_divisors(n):
    p = 2
    while p*p <= n:
        if n % p == 0:
            yield p
            while n % p == 0:
                n //= p
        p += 1
    if n > 1:
        yield n


def spacing():
    # Reduced Gaussian rotations with denominator beta=A+iB, modulo
    # the four choices of associate. alpha is a unit times its conjugate.
    limit = 512
    radius = isqrt(limit)
    rotations = []
    forms = Counter()
    d_moment = 0
    for a, b in product(range(1, radius+1), range(radius+1)):
        q = a*a+b*b
        if q > limit or not q % 2 or gcd(a, b) != 1:
            continue
        for c, d, factor, form in ((a, -b, 4, b), (-a, b, 4, a),
                                    (b, a, 2, a-b), (-b, -a, 2, a+b)):
            delta = (a-c)**2+(b-d)**2
            assert c*c+d*d == q and delta == factor*form**2
            if not delta:
                continue  # identity
            assert gcd(q, delta) == 1
            j = abs(form)
            forms[j] += 1
            d_moment += 5**sum(1 for _ in prime_divisors(delta))
            rotations.append((a, b, c, d, q, j))
    assert max(forms) <= 2*radius
    assert max(forms.values()) <= 16*(radius+1)
    sums = []
    for base in (2, 5, 12):
        total = 0
        for j in range(1, 2*radius+1):
            # Expand A^omega over squarefree divisors of j.
            factors = list(prime_divisors(j))
            terms = [1]
            for p in factors:
                terms += [d*p for d in terms]
            assert sum((base-1)**sum(1 for _ in prime_divisors(d))
                       for d in terms) == base**len(factors)
            total += base**len(factors)
        sums.append(total)
        if base == 5:
            assert d_moment <= base*max(forms.values())*total
    print("nonidentity rotations", len(rotations), "largest form fiber",
          max(forms.values()), "divisor moments", *sums)
    checks = mixed = 0
    for i, (a, b, c, d, q, j) in enumerate(rotations):
        for A, B, C, D, Q, J in rotations[:i]:
            # Norm of the common signed denominator factor and a
            # common odd modulus of congruence to one.
            e = gcd(q, Q, a*A+b*B, b*A-a*B)
            f = gcd(j, J)
            while f % 2 == 0:
                f //= 2
            assert gcd(e, f) == 1
            x = c*A-d*B-C*a+D*b
            y = c*B+d*A-C*b-D*a
            # q*Q times the squared chord on the unit circle.
            assert (x or y) and x % (e*f) == y % (e*f) == 0
            assert (e*f)**2 <= x*x+y*y <= 4*q*Q
            checks += 1
            mixed += e > 1 and f > 1
    assert mixed
    print("rotation spacing pairs", checks, "mixed restrictions", mixed)


if __name__ == "__main__":
    drift()
    saturation(F(53, 100))
    saturation(F(3, 5))
    spacing()
