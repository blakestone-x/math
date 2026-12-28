"""Finite diagnostics for unbalanced-axes.md. Run with python3 -I."""

from collections import Counter
from fractions import Fraction as F
from itertools import product


def passed(x, y, v, k, tested, near):
    a, b = v
    if x == y == 0 and not (a == b == 0 or min(a, b) >= k):
        return False
    if not tested:
        return True
    if near and x == y:
        if x == 3 or (x == 1 and b < k):
            return a == 0
        if x == 2 and a < k:
            return b == 0
    return a == k if a >= k else b <= k


def charge(x, y, v, k, tested):
    if x == y:
        return 0
    e = max(min(k, order) for i, order in enumerate(v) if (x | y) & (1 << i))
    g = 0 if tested else max(0, max(v)-k)
    return e+g


def classifications(k):
    # Use the two bit masks 1,2 for line directions. Enumerate orders
    # through 3k, even allowing assignments not realized by a triple.
    totals = Counter()
    for x, y, z in product(range(4), repeat=3):
        for a, b, c in product(range(3*k+1), repeat=3):
            d = a+b-c
            if not 0 <= d <= 3*k or a == c:
                continue
            v, w, r = (a, b), (c, d), abs(a-c)
            for tested, near in ((False, 0), (True, 0), (True, 1), (True, 2), (True, 3)):
                if not (passed(x, y, v, k, tested, near & 1)
                        and passed(x, z, w, k, tested, near & 2)):
                    continue
                assert not tested or r <= k
                e = charge(x, y, v, k, tested) + charge(x, z, w, k, tested)
                if not x and {y, z} == {1, 2}:
                    assert r-min(r, k) <= e
                    kind = "opposite"
                elif x == y == z:
                    assert near != 3
                    kind = "equal"
                elif (x in (1, 2) and {y, z} == {0, x}
                      and ((v[x-1] > w[x-1]) == (y == x))):
                    assert near != 3
                    kind = "extra"
                else:
                    assert r <= e, (k, x, y, z, v, w, tested, near, r, e)
                    kind = "charged"
                totals[kind] += 1
    assert all(totals[kind] for kind in ("opposite", "equal", "extra", "charged"))
    print(f"Changes k={k}: {dict(sorted(totals.items()))}")


def expanded_digits(p, k, r):
    # z=x+(unit/p^r)(y-x). The output is prescribed modulo p^k.
    # Either varying input has one allowed value through k+r digits.
    depth = p**(k+r)
    step = p**r
    count = 0
    for unit in range(1, min(depth, 19)):
        if unit % p == 0:
            continue
        for a, b in ((step-unit, unit), (unit, step-unit)):
            for fixed, target in ((0, 0), (3, 1), (depth-1, p**k-1)):
                root = (step*target-b*fixed)*pow(a, -1, depth) % depth
                assert sum((a*t+b*fixed-step*target) % depth == 0
                           for t in range(depth)) == 1
                assert (root-fixed) % step == 0
                residues = [root % p**k, (root+1) % p**k]
                for residue in residues:
                    hits = sum((a*t+b*fixed-step*target) % depth == 0
                               for t in range(residue, depth, p**k))
                    assert hits == int(residue == root % p**k)
                count += 1
    return count


def reference():
    total = 0
    for x, y, z, w in product(range(4), repeat=4):
        if not x and {y, z} == {1, 2}:
            assert sum(j != w for j in (x, y, z)) >= 2
        dy, dz = bool(x & ~y), bool(x & ~z)
        fx = dy and dz and x != w
        fy = dz and y != w
        fz = dy and z != w
        assert fx+fy+fz >= int(dy and dz)
        for i, j in ((y, z), (z, y)):
            if x & ~j and not x & ~i:
                assert (x & ~j) & i == x & ~j
        total += 1
    print(f"Reference and fixed-pin conditions: {total} profiles")


def half_bound():
    # Each row gives a list of endpoint designations at four primes
    # where the pin is a point, followed by sqrt(D_y).
    rows = [((1, 0, 0, 0), 1), ((2, 0, 0, 0), 1),
            ((1, 1, 2, 2), 2), ((2, 2, 1, 1), 2),
            ((0, 1, 2, 3), 2), ((0, 0, 0, 0), 0)]
    entries = []
    for i, (a, d) in enumerate(rows):
        for j, (b, e) in enumerate(rows):
            h = sum({u, v} == {1, 2} for u, v in zip(a, b))
            entries.append((i, j, F(h, d*e) if d*e else F(0)))
    peak = F(0)
    trials = 0
    for weights in product(range(3), repeat=len(rows)):
        mass = sum(weights)**2
        if not mass:
            continue
        mean = sum(weights[i]*weights[j]*f for i, j, f in entries)/mass
        assert mean <= F(1, 2)
        kept = sum(weights[i]*weights[j] for i, j, f in entries if f <= F(52, 100))
        assert F(kept, mass) >= 1-F(1001, 1040)
        peak = max(peak, mean)
        trials += 1
    print(f"Half bound: {trials} weight vectors, peak {peak}")


def exponents():
    assert F("0.00000015")*1002 < F("0.0002")
    assert F("0.0105")+F("0.001")+F("0.0001")*F("1.002") < F("0.012")
    assert F("0.03")/F("0.36") == F(1, 12)
    assert F("0.09")-F(1, 12) == F(1, 150)
    assert F("0.36")/450 == F("0.0008")
    assert F("0.585") == F("0.90")-F("0.095")-2*F("0.11") > F("0.55")
    assert F("0.55")-F("0.41") > F("0.10") > F(1, 12)
    assert F("0.41")/2-2*F("0.095") == F("0.015")
    assert F("0.52")-F("0.64")+F("0.06") <= -3*F("0.015")
    assert F("2.36")*F("0.26")-1+F("0.062") <= -3*F("0.015")
    # Maximize an upper bound on (17) on a finite lattice,
    # including the 0.001 D allowance in the determinant bound.
    D = 10
    best = -10**9
    trials = 0
    for dy in range(D+1):
        for h in range(D+1):
            if h*h*10000 > 52**2*D*dy:
                continue
            for lam in range(36):
                cap = 1000*(h+lam)+D  # units of 1/2000
                for c in range(dy+1):
                    for overlap in range(c+1):
                        if 2000*overlap > cap:
                            continue
                        tally = min(cap+2000*overlap, 2000*(dy+D-2*c+2*overlap))
                        score = (2000*(-dy-D-(D-c)+h)+tally
                                 -1280*min(overlap, lam)+120*D)
                        assert score <= -90*D
                        best = max(best, score)
                        trials += 1
    print(f"Exponent lattice: {trials} cases, largest bound on (17)/D {F(best, 6000*D)}")


if __name__ == "__main__":
    for depth in (1, 2, 3, 4):
        classifications(depth)
    total = sum(expanded_digits(5, k, r) for k in (1, 2) for r in (1, 2, 3))
    print(f"Active and inactive expansion checks: {total}")
    reference()
    half_bound()
    exponents()
