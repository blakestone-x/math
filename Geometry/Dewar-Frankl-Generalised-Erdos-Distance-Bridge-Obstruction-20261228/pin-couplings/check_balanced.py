"""Exact finite diagnostics for balanced.md. Run with assertions enabled.

These check identities and examples, not the asymptotic pin bound.
"""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import prod


def affine(x, y, u, n):
    """Local split coordinates, with the paired multipliers u and 1/u."""
    return tuple((a + t*(b-a)) % n for a, b, t in zip(x, y, u))


def units(p, n):
    return [(a, pow(a, -1, n)) for a in range(n) if a % p not in (0, 1)]


def words(primes):
    # First side 0 or 1. Second side -1, 0, 1, with no adjacent nonzeros.
    ans = [()]
    for p in primes:
        ans = [w + ((a, b % p),) for w in ans for a in (0, 1)
               for b in (-1, 0, 1) if not (w and b and w[-1][1])]
    return ans


def path_weights():
    primes = (17, 13, 5)
    labels = words(primes)
    size = len(labels)
    counts = Counter(w[:i] for w in labels for i in range(len(primes)+1))
    probs = {w: tuple(Fraction(counts[w[:i+1]], counts[w[:i]])
                      for i in range(len(primes))) for w in labels}
    assert all(prod(q) == Fraction(1, size) for q in probs.values())
    assert len({counts[w[:1]] for w in labels}) > 1
    for j in range(len(primes)):
        weights = {q[j] for q in probs.values()}
        assert max(weights) <= 5 * min(weights)
        assert len({w[j] for w in labels}) == 6
        assert Counter(w[j][0] for w in labels) == {0: size//2, 1: size//2}

    # Cube both sides to compare exactly. Check all triples of distinct
    # probability profiles, then genuine comparisons for the rotations -1, i, -i.
    profiles = set(probs.values())
    altered = tests = 0

    def check(f, g, h):
        ordinary = [a*b for a, b in zip(f, g)]
        cubes = [(a*b*c)**2 for a, b, c in zip(f, g, h)]
        assert prod(ordinary)**3 == prod(cubes) == Fraction(1, size**6)
        assert all(v <= 25*w**3 for v, w in zip(cubes, ordinary))
        return any(v != w**3 for v, w in zip(cubes, ordinary))

    for f, g, h in product(profiles, repeat=3):
        altered += check(f, g, h)
        tests += 1
    assert altered
    roots = (4, 5, 2)
    assert all((a*a+1) % p == 0 for a, p in zip(roots, primes))
    valid = changed = 0
    for first in ((-1,)*3, roots, tuple(-a for a in roots)):
        u = tuple((a, pow(a, -1, p)) for a, p in zip(first, primes))
        for x, y in product(labels, repeat=2):
            z = tuple(affine(a, b, t, p) for a, b, t, p in zip(x, y, u, primes))
            if z in probs and x != y:
                changed += check(probs[x], probs[y], probs[z])
                valid += 1
    assert 0 < changed <= valid
    print("Probability profile triples", tests, "with local changes", altered)
    print("Valid nonzero comparisons", valid, "with local changes", changed)


def am_gm():
    # Work on the full pair space, including zero-probability atoms.
    # The three pair densities have common denominator F*G*H.
    cases = triples = strict = equality = 0
    for p, k in ((5, 1), (5, 2), (13, 1)):
        n = p**k
        group = list(product(range(n), repeat=2))
        for u in units(p, n):
            for uniform in (True, False):
                def weights(j):
                    if uniform:
                        return {x: 1 for x in group}
                    return {(a, b): (a*a + 2*b + j*a + j*j) % 7
                            for a, b in group}
                f, g, h = map(weights, (1, 2, 3))
                F, G, H = [sum(t.values()) for t in (f, g, h)]
                total_a = total_b = total_c = 0
                sharp = True
                for (a, b), fx in f.items():
                    for (c, d), gy in g.items():
                        hz = h[(a + u[0]*(c-a)) % n, (b + u[1]*(d-b)) % n]
                        A, B, C = fx*gy*H, fx*hz*G, gy*hz*F
                        gap = (A+B+C)**3 - 27*A*B*C
                        assert gap >= 0 and (gap == 0) == (A == B == C)
                        sharp &= gap == 0
                        total_a += A
                        total_b += B
                        total_c += C
                assert total_a == total_b == total_c == F*G*H
                assert sharp == uniform
                triples += len(group)**2
                equality += sharp
                strict += not sharp
                cases += 1
    print("AM-GM cases", cases, "sharp", equality, "strict", strict,
          "pair evaluations", triples)


def subgroups(p, k):
    # All subgroups for k=1,2. A noncyclic proper subgroup at k=2
    # is pG or the inverse image of a line modulo p.
    n = p**k
    group = frozenset(product(range(n), repeat=2))
    subs = {group}
    for a, b in group:
        subs.add(frozenset((a*t % n, b*t % n) for t in range(n)))
    if k == 2:
        subs.add(frozenset((a, b) for a, b in group if a % p == b % p == 0))
        for a, b in [(1, r) for r in range(p)] + [(0, 1)]:
            subs.add(frozenset((x, y) for x, y in group if (b*x-a*y) % p == 0))
    assert len(subs) == (8 if k == 1 else 45)
    return subs


def fixed_output_digits():
    p = 5
    checks = Counter()
    explicit = 0
    for k in (1, 2):
        n = p**k
        groups = subgroups(p, k)
        for u in units(p, n):
            for X in groups:
                # Kernel (x,y) with (1-u)x + uy = 0. Both projections
                # of the kernel are bijective onto their matching groups.
                ker = [(x, tuple((1-pow(t, -1, n))*a % n
                                 for t, a in zip(u, x))) for x in X]
                Y = frozenset(y for _, y in ker)
                Z = {affine(x, (0, 0), u, n) for x in X}
                assert Y in groups and len(Y) == len(X)
                assert Z == {affine((0, 0), y, u, n) for y in Y}
                assert all(affine(x, y, u, n) == (0, 0) for x, y in ker)
                step = [n//len({x[i] for x in X}) for i in (0, 1)]
                base = (1, 2)
                other = tuple((base[i]+(i+1)*step[i]) % n for i in (0, 1))
                for i in (0, 1):
                    if step[i] == n:
                        continue  # No internal digit on this side.
                    mod = p*step[i]
                    hist = Counter((x[i]-y[i]) % mod for x, y in ker)
                    assert hist == {a*step[i]: len(X)//p for a in range(p)}
                    # Each output occurs once as the image of (base, b),
                    # with b traversing the second coset. Its preimage is
                    # this representative plus the entire kernel.
                    shifts = {}
                    for y in Y:
                        b = tuple((r+s) % n for r, s in zip(other, y))
                        z = affine(base, b, u, n)
                        assert z not in shifts
                        shifts[z] = (b[i]-base[i]) % mod
                        assert p*hist[shifts[z]] == len(X)
                        checks[k, step[i]] += 1
                    assert len(shifts) == len(X)
                    # Cross-check by direct enumeration of both full cosets
                    # for every unit at 5 and one unit at 25.
                    if k == 1 or u[0] == 2:
                        pairs, hits = Counter(), Counter()
                        for x in X:
                            a = tuple((r+s) % n for r, s in zip(base, x))
                            for y in Y:
                                b = ((other[0]+y[0]) % n, (other[1]+y[1]) % n)
                                z = ((a[0]+u[0]*(b[0]-a[0])) % n,
                                     (a[1]+u[1]*(b[1]-a[1])) % n)
                                pairs[z] += 1
                                hits[z] += (a[i]-b[i]) % mod == 0
                        assert pairs.keys() == shifts.keys()
                        assert all(p*hits[z] == pairs[z] == len(X) for z in pairs)
                        explicit += len(pairs)
    assert set(checks) == {(1, 1), (2, 1), (2, 5)}
    print("Fixed outputs by (exponent, digit stride)", sorted(checks.items()))
    print("Fixed outputs also enumerated directly", explicit)


def binary_examples():
    # The two examples in section 6. Use 10 descending split coordinates.
    d = 10
    for pairs, D, expected in ((True, 2, 3**(d//2)), (False, 3, 144)):
        mask = [w for w in product((0, 1), repeat=d)
                if not any(w[i] and w[i+1] for i in range(0, d-1, 2 if pairs else 1))]
        assert len(mask) == expected
        counts = Counter(w[:j] for w in mask for j in range(d+1))
        ratios = []
        for j in range(d):
            q = {Fraction(counts[w[:j+1]], counts[w[:j]]) for w in mask}
            ratios.append(max(q)/min(q))
        assert max(ratios) == D
        if not pairs:
            cuts = 0
            for tail in product((0, 1), repeat=d-1):
                side = (0,)+tail
                if not any(side):
                    continue
                projections = [set(tuple(a for a, i in zip(w, side) if i == s)
                                   for w in mask) for s in (0, 1)]
                assert prod(map(len, projections)) > len(mask)
                cuts += 1
            print("Binary chain bipartitions excluding product structure", cuts)
        print("Binary", "paired" if pairs else "chain", "labels", len(mask),
              "maximum transition ratio", max(ratios))


def ambient_gap():
    # d levels with 6 labels each as in words(). The sign strings number
    # a_d = a_{d-1} + 2 a_{d-2}, a_0=1, a_1=3. In any history with
    # previous sign zero, each of six extensions has probability >=1/10.
    # Otherwise each of two extensions has probability 1/2. The ratio is
    # therefore <=5. The all-zero history always has all six extensions,
    # so every equal-branching superset, including every Cartesian product
    # superset, has size >=6^d. The density a_d/3^d tends to zero.
    d = 14
    a = [1, 3]
    for j in range(2, d+1):
        a.append(a[-1]+2*a[-2])
        assert a[j] == (2**(j+2)-(-1)**j)//3
        assert 5*a[j-2] >= a[j] and 3*a[j-1] >= a[j]
    size = 2**d*a[d]
    # Stronger check. Suppose an equal-branching set has h levels with
    # width <6. Even for partial overlaps its intersection with our set
    # has relative mass <= (29/30)^ceil(h/2). Select disjoint blocks
    # consisting of a deficient step and its predecessor (if any). At the
    # predecessor the chance of a zero sign is >=1/3, and then a missing
    # extension costs >=1/10. These are bounds given any earlier history.
    # Maximize overlap by backwards recursion for widths 5 and 6, which
    # dominate all deficient and unrestricted levels respectively.
    for deficient in product((0, 1), repeat=d):
        free = forced = 1
        for drop in reversed(deficient):
            assert free >= forced
            free, forced = 2*free+(4-drop)*forced, 2*free
        j = (sum(deficient)+1)//2
        assert free*30**j <= size*29**j
        if not j:
            assert free == size
    print("Unequal branching levels", d, "labels", size,
          "minimum flat superset", 6**d, "width profiles", 2**d)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable exact checks")
    path_weights()
    am_gm()
    fixed_output_digits()
    binary_examples()
    ambient_gap()
    print("PASS")
