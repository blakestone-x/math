"""Exact parameter margins and common-neighbor inequalities in degree-range.md."""

from collections import Counter
from fractions import Fraction as F
from itertools import product


def margins():
    # Write all small exponents as multiples of a*sigma. The worst P_* is Z.
    nu = F(1, 10**8)
    c0 = nu / 10**6
    z = F(1, 50)
    assert 7*c0 < nu/100 < nu/16
    assert nu/100/z < F(1, 10**7)
    assert nu/16/z < F(1, 10**6)
    assert 10*c0/z < F("0.001")
    assert F("0.005") + F("0.65") < F("0.68")
    assert F("0.68") + F("0.0000001") < F("0.8")
    assert F("0.17") + c0/z < F("0.2")
    assert F(8, 10000) < F(1, 1000)
    assert F(120, 300) < F(1, 2)
    print("Degree and exponent margins passed")


def differences():
    # Test every nonempty subset of a small grid with every single-vector
    # omission and every coordinate-parity support restriction.
    grid = list(product(range(3), repeat=2))
    count = 0
    for mask in range(1, 1 << len(grid)):
        p = [z for i,z in enumerate(grid) if (mask >> i) & 1]
        n = len(p)
        def diff(a,b):
            return a[0]-b[0],a[1]-b[1]
        u = {diff(a,b) for a,b in product(p, repeat=2)}
        lists = [u-{v} for v in u]
        for a,b,c in product(range(2), repeat=3):
            lists.append({(x,y) for x,y in u if (a*x+b*y)%2 == c})
        for v in lists:
            kept = [a for a in p if 4*sum(diff(a,z) not in v for z in p) <= n]
            d = {diff(a,b) for a,b in product(kept, repeat=2)}
            reps = Counter(diff(a,b) for a,b in product(v, repeat=2))
            assert all(2*reps[x] >= n for x in d)
            assert n*len(d) <= 2*len(v)**2
            count += 1
    print("Common-neighbor test cases", count)


if __name__ == "__main__":
    margins()
    differences()
