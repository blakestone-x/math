"""Finite exact checks for popular-vectors.md, translated.md and cluster-lemma.md.

Python 3.10+, standard library only. Run with assertions enabled.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product, combinations
from math import isqrt
from random import Random


def vectors():
    # Every deletion threshold and two choices of allowed vector list.
    grid = list(product(range(3), repeat=2))
    checked = 0
    for mask in range(1, 1 << len(grid)):
        p = [v for j, v in enumerate(grid) if mask >> j & 1]
        n = len(p)
        if n < 2:
            continue
        reps = defaultdict(set)
        pins = defaultdict(set)
        for x, y in p:
            for a, b in p:
                if (a, b) != (x, y):
                    reps[a-x, b-y].add((x, y))
                    pins[(a-x)**2+(b-y)**2].add((x, y))
        total = sum(map(len, pins.values()))
        for pool in (list(reps), [v for v in reps if sum(v) % 3]):
            omitted = n*(n-1)-sum(len(reps[v]) for v in pool)
            for t in range(1, n+1):
                kept = [v for v in pool if len(reps[v]) >= t]
                r = {x*x+y*y for x, y in kept}
                lost = n*(n-1)-sum(len(reps[v]) for v in kept)
                assert t*len(r) <= sum(len(pins[d]) for d in r) <= total
                assert lost <= omitted+(t-1)*len(pool)
                checked += 1
    print("Vector list and cutoff cases", checked)


def conics():
    # Exhaust the affine sections for a small lattice.
    u = list(product(range(-4, 5), repeat=2))
    by_norm = defaultdict(list)
    for x, y in u:
        by_norm[x*x+y*y].append((x, y))
    checked = tangent = 0
    for a, b, c, d in product(range(-2, 3), repeat=4):
        h, k = a*a+b*b, c*c+d*d
        if not h*k:
            continue
        for v in by_norm.values():
            for (x, y), (z, w) in product(v, repeat=2):
                X, Y = a*x+b*y, c*z+d*w
                Z, W = a*y-b*x, c*w-d*z
                offset = X+Y
                assert k*Z*Z-h*W*W == h*(offset-X)**2-k*X*X
                if h == k and offset == 0:
                    assert Y == -X and Z in (W, -W)
                    tangent += 1
                checked += 1
    assert F("1.004")*4/5+F(".182") < 1
    assert F("1.001")*4/5+F(".94")/5 < F(".99")
    assert 2*F("1.001")+F(".91")-F(".94") < 2*F(".99")
    assert F(".99")+4*F(".001") < 1-F(".001")
    print("Section identities", checked, "tangent cases", tangent)


def layers():
    # P in Q(i)+sqrt(2) Q(i). Outside Q(i), a+b sqrt(2) has key a/b.
    p = list(product(range(3), range(2), range(-1, 2), range(-1, 2)))
    def diff(x, y):
        return tuple(a-b for a, b in zip(x, y))
    def key(v):
        x, y, a, b = v
        return F(x*a+y*b, a*a+b*b), F(y*a-x*b, a*a+b*b)
    def length(v):
        x, y, a, b = v
        return x*x+y*y+2*(a*a+b*b), 2*(a*x+b*y)
    by_len = defaultdict(set)
    stars = defaultdict(list)
    for x, y in product(p, repeat=2):
        v = diff(y, x)
        if v[2:] == (0, 0):
            continue
        stars[x, key(v)].append(y)
        by_len[length(v)].add(key(v))
    # In this exact extension, equal-length outliers with the same
    # leading norm of b have keys either identical or conjugate.
    # Different leading norms need the non-isometric exclusion.
    groups = defaultdict(set)
    generated = 0
    for (x, label), neighbors in stars.items():
        assert len({y[2:] for y in neighbors}) == len(neighbors) <= 9
        for y, z in combinations([x]+neighbors, 2):
            v = diff(y, z)
            assert key(v) == label
            groups[length(v), sum(t*t for t in v[2:])].add(label)
            generated += 1
    for keys in groups.values():
        assert len(keys) <= 2
        if len(keys) == 2:
            (a, b), (c, d) = keys
            assert a == c and b == -d
    multi = sum(len(labels) > 2 for labels in by_len.values())
    assert multi > 0 and generated
    print("Completed incidences", generated, "radii needing exclusions", multi)


def split_grid():
    # Periodic masks, including a very sparse one. Evaluate both sides.
    rng = Random(4207)
    cases = 0
    for q, m in ((3, 7), (9, 11), (27, 29)):
        for mask in ([(1 << j, 0) for j in range(q.bit_length()-1)],
                     rng.sample(list(product(range(q), repeat=2)), 7)):
            pts = [(x+q*a, y+q*b) for x, y in mask
                   for a, b in product(range(m), repeat=2)]
            n = len(pts)
            for p in range(5, m+1, 4):
                if any(p % d == 0 for d in range(2, isqrt(p)+1)):
                    continue
                roots = [t for t in range(p) if (t*t+1) % p == 0]
                assert len(roots) == 2
                for t in roots:
                    counts = Counter((x+t*y) % p for x, y in pts)
                    collision = F(sum(v*v for v in counts.values()), n*n)
                    assert collision <= F(1, p)+F(1, m)
                    cases += 1
    print("Split-side collision tests", cases)


def rotations():
    # lambda=1/2+i*r and u=lambda/(lambda-1) give unit rotations.
    params = {F(a, b) for a in range(-18, 19) if a for b in range(1, 19)}
    checked = 0
    for r, s in product(params, repeat=2):
        if r == s:
            continue
        denom = F(1, 4)+s*s
        x = (F(1, 4)+r*s)/denom
        y = (r-s)/(2*denom)
        assert y and (x*x+y*y == (F(1, 4)+r*r)/denom)
        # t(1-conj(t))/(t-conj(t)) has this imaginary part.
        assert (x*x+y*y-x)/(2*y) == r
        checked += 1
    print("Ordered rotation pairs", checked)


def centered():
    # The isolated-support cancellation in light-sieve section 2.
    primes = [2, 3, 5, 7]
    ys = [2, 15, 27]
    tests = 0
    for masks in product(range(1, 16), repeat=3):
        if not any(masks[j] & (masks[j-1] | masks[j-2]) == 0 for j in range(3)):
            continue
        moduli = []
        for mask in masks:
            q = 1
            for j, p in enumerate(primes):
                if mask >> j & 1:
                    q *= p
            moduli.append(q)
        total = 0
        for x in range(210):
            term = 1
            for y, q in zip(ys, moduli):
                term *= q*int((x-y) % q == 0)-1
            total += term
        assert total == 0
        tests += 1
    print("Centered products with isolated support", tests)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable Python assertions")
    vectors()
    conics()
    layers()
    split_grid()
    rotations()
    centered()
