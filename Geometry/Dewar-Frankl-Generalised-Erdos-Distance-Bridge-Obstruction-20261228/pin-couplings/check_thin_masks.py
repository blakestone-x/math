"""Exact finite checks for thin-masks.md. Python 3.10+, no dependencies."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import prod
from random import Random

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def subsets(s):
    return [frozenset(t) for j in range(len(s)+1) for t in combinations(sorted(s), j)]


# Product-group tests use scalar observations. The record lemma only
# uses a finite product and the two independently drawn inputs.
bases = (2, 3, 5)
full = frozenset(range(len(bases)))
sub = subsets(full)
points = list(product(*(range(n) for n in bases)))
N = len(points)
threshold, cutoff = F(4, 3), F(1, 32)


def restrict(x, s):
    return tuple(x[i] for i in sorted(s))


def density(weights):
    f = {}
    for s in sub:
        hist = Counter()
        for x in points:
            hist[restrict(x, s)] += weights[x]
        denom = sum(weights.values())
        volume = prod(bases[i] for i in s)
        f[s] = {x: F(volume*hist[restrict(x, s)], denom) for x in points}
    return f


def record_test(f, tally):
    records = {x: set() for x in points}
    for s in sub[1:]:
        parts = subsets(s)[:-1]
        for x in points:
            if all(f[t][x] >= cutoff and f[s][x] > threshold*f[t][x] for t in parts):
                records[x].add(s)
                tally[len(s)] += 1
        for t in parts:
            # t fixed, compare the uniform and actual conditional laws.
            u, p, mass = Counter(), Counter(), Counter()
            for x in points:
                key = restrict(x, t)
                mass[key] += f[full][x]
                if s in records[x]:
                    u[key] += 1
                    p[key] += f[full][x]
            for key in mass:
                fiber = prod(bases[i] for i in full-t)
                assert threshold*u[key]*mass[key] <= p[key]*fiber
                tally["conditional"] += 1
    return records


def convolution(f, g, rec, other, tally):
    # On S, z is the difference. Check each step of the recursive
    # upper bound, including the average over the omitted coordinates.
    costs = {}
    peak = F(0)
    for s in sub:
        parts = set(subsets(s))
        hist = Counter()
        for x, y in product(points, repeat=2):
            if any(min(f[t][x], g[t][y]) < cutoff for t in parts):
                continue
            if rec[x] & other[y] & parts:
                tally["shared"] += 1
                continue
            z = tuple((b-a) % m for a, b, m in zip(x, y, bases))
            hist[restrict(z, s)] += f[full][x]*g[full][y]
        volume = prod(bases[i] for i in s)
        costs[s] = {z: hist[restrict(z, s)]*volume/(N*N) for z in points}
        for z in points:
            val = costs[s][z]
            if s:
                assert val <= 2*threshold*sum(costs[t][z] for t in parts-{s})
            assert val <= (2**(len(full)+1)*threshold)**len(s)
            peak = max(peak, val)
            tally["differences"] += 1
    return peak


def spectral(f, tally):
    h = {s: [sum((-1)**len(s-t)*f[t][x] for t in subsets(s)) for x in points]
         for s in sub}
    for s, t in combinations(sub, 2):
        assert sum(a*b for a, b in zip(h[s], h[t])) == 0
        tally["orthogonal"] += 1
    norm = {s: sum(v*v for v in h[s])/N for s in sub}
    w = {s: F(1, prod(bases[i] for i in s)) for s in sub}
    for r in sub:
        for i, x in enumerate(points):
            assert f[r][x] == sum(h[s][i] for s in subsets(r))
    assert sum(norm.values()) == sum(v*v for v in f[full].values())/N
    for d in range(len(full)):
        # Fourier remainder followed by the signed-support Euler sum.
        left = F(0)
        for r in sub:
            for i, x in enumerate(points):
                lo = sum(h[s][i] for s in subsets(r) if len(s) <= d)
                left += w[r]*(f[r][x]-lo)**2/N
        right = sum(norm[s]*w[s]*prod(1+F(1, bases[i]) for i in full-s)
                    for s in sub if len(s) > d)
        assert left == right
        tally["support sums"] += 1


def product_examples():
    rng = Random(604)
    laws = [density({x: int((x[0]+x[1]+x[2]) % 2 == 0) for x in points})]
    for _ in range(10):
        laws.append(density({x: rng.choice((0, 0, 1, 1, 1, 2, 3, 9, 14))
                             for x in points}))
    tally = Counter()
    rec = [record_test(f, tally) for f in laws]
    for f in laws:
        spectral(f, tally)
    peak = max(convolution(f, laws[(j+1) % len(laws)], rec[j],
                            rec[(j+1) % len(laws)], tally)
               for j, f in enumerate(laws))
    assert min(tally[i] for i in (1, 2, 3)) > 0 and tally["shared"]
    print("records by size", [tally[i] for i in (1, 2, 3)],
          "conditional checks", tally["conditional"])
    print("restricted differences", tally["differences"],
          "shared cases", tally["shared"], "peak ratio", peak)
    print("orthogonal pairs", tally["orthogonal"],
          "weighted support identities", tally["support sums"])


# Integral basis 1, omega in Q(sqrt(-7)), omega^2 = omega-2.
def times(u, v):
    a, b = u
    c, d = v
    return a*c-2*b*d, a*d+b*c+b*d


def conj(u):
    a, b = u
    return a+b, -b


def add(u, v):
    return tuple(a+b for a, b in zip(u, v))


def lift(p, depth):
    z = next(i for i in range(p) if (i*i-i+2) % p == 0)
    for j in range(1, depth):
        m = p**j
        z = next(t for t in range(z, p*m, m) if (t*t-t+2) % (p*m) == 0)
    return z


def evaluate(u, t):
    return u[0]+t*u[1]


def rotation_examples():
    # Q0 x is integral. Use extra label precision only at 2.
    alpha = (1, 2)
    for _ in range(3):
        alpha = times(alpha, (0, 1))
    beta = conj(alpha)
    q = 2**3*11
    assert times(alpha, beta) == (q, 0)
    num = times(alpha, alpha)
    q0 = 2**4*11**2
    rng = Random(17)
    tests = Counter()
    for _ in range(80):
        x = rng.randrange(q0), rng.randrange(q0)
        v = rng.randrange(q0), rng.randrange(q0)
        y = add(x, times(beta, v))
        z = add(x, times(alpha, v))
        for p, e, k, r in ((2, 4, 3, 3), (11, 2, 0, 1)):
            m = p**(e+k)
            power = p**r
            root = lift(p, e+k+2*r)
            for t in (root, 1-root):
                a, b = evaluate(x, t), evaluate(y, t)
                h = evaluate(num, t)
                inv = pow(q//power, -1, m)
                if h % p:
                    # Expanding. Only the higher difference digits matter.
                    u = (b-a) % (m*power)
                    assert u % power == 0
                    out = a % m + inv*h*(u//power)
                    tests[p, "expanding"] += 1
                else:
                    assert h % power == 0
                    out = a % m + inv*(h//power)*((b-a) % m)
                    tests[p, "contracting"] += 1
                assert (out-evaluate(z, t)) % m == 0
                # Translate both physical inputs by a common free-index
                # increment preserving the two coarse residues.
                shift = q0*p**k*rng.randrange(1, 100)
                assert (a+shift) % m == a % m
                assert (b+shift) % m == b % m
                assert (b+shift-(a+shift)) % (m*power) == (b-a) % (m*power)
    assert len(tests) == 4 and set(tests.values()) == {80}
    print("discriminant 7, denominator", q, "label checks", sum(tests.values()))


if __name__ == "__main__":
    product_examples()
    rotation_examples()
