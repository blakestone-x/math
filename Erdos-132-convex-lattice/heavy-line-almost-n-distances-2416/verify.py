"""Exact diagnostics.  Run with python3 -IB verify.py, no dependencies."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import prod


def exponents():
    # Every tested exponent difference is affine in epsilon. Test the
    # endpoints of [0, 1/16], with eta=epsilon/100.
    for e in (F(0), F(1, 16)):
        eta = e / 100
        m = F(13, 16) + e
        L = 2 * e / 7
        assert 5 * m / 4 > 1 and m - 2 * L > 0 and F(2, 11) > eta
        nu = F(25, 4) + 8 * eta - 7 * m
        assert nu == F(9, 16) - 7 * e + 8 * eta and nu >= 1 - m
        assert 2 * eta * F(13, 4) <= 8 * eta
        costs = ((2 * nu + 12 * m + 18) / 11 + 2 * eta,
                 (nu + 4 * m + 4) / 3, nu + 2 * m, F(2))
        ratios = tuple(v - 2 * m - 1 for v in costs)
        assert ratios == ((-24*e + 38*eta) / 11,
                          -F(1, 48) - 3 * e + 8 * eta / 3,
                          -F(7, 16) - 7 * e + 8 * eta,
                          -F(5, 8) - 2 * e)
        assert max(ratios) <= -2 * e
        assert 1 - L == 1 + 6 * L - 2 * e and e >= L >= e / 6
    print("column, dyadic incidence, and error exponents: both endpoints OK")


def paths():
    # Check all nonempty subsets of a seven-point line, all truncations.
    subs = [tuple(i for i in range(7) if mask >> i & 1)
            for mask in range(1, 128)]
    checks = 0
    for P, Q in product(subs, repeat=2):
        R = tuple(reversed(Q))
        diff = Counter(x - y for x in P for y in Q)
        sq = Counter((x - y)**2 + 9 for x in P for y in Q)
        used = set()
        for h in range(min(len(P), len(Q))):
            s = h + 1
            end = len(Q) - h - 1
            path = ([(h, y) for y in range(end + 1)]
                    + [(x, end) for x in range(h+1, len(P))])
            seq = [P[i] - R[j] for i, j in path]
            assert all(a < b for a, b in zip(seq, seq[1:]))
            assert not used.intersection(path)
            used.update(path)
            assert len(used) == s * (len(P) + len(Q) - s)
            a = sum(min(v, s) for v in diff.values())
            b = sum(min(v, 2*s) for v in sq.values())
            assert len(used) <= a <= b
            checks += 1
    print("signed and merged path truncations:", checks)


def stages(rows, L, tally):
    n = sum(map(len, rows.values()))
    m = max(map(len, rows.values()))
    assert m >= L * L
    heavy = sorted((len(X) for X in rows.values() if len(X)*L >= m),
                   reverse=True)
    candidates = {}
    levels = []
    u = F(m, L)
    while u <= m:
        H = sorted(y for y, X in rows.items() if len(X) >= u)
        a = H[0]
        for y in H:
            candidates[y-a] = len(levels)
        levels.append((u, a, int(u/L)))
        u *= F(L+1, L)
    assert all(s >= 1 and s*2*L >= u for u, a, s in levels)
    assert sum(F(1, s) for u, a, s in levels) <= F(4*L**3, m)
    G = sorted(candidates, key=lambda g: (-candidates[g], g))[:len(heavy)]
    assert len(G) == len(heavy)
    assert all(levels[candidates[g]][0]*(L+1) >= b*L
               for b, g in zip(heavy, G))
    if len(levels) > 1 and len({v[1] for v in levels}) > 1:
        tally["changing anchors"] += 1
    if len(candidates) > len(G):
        tally["strict trim"] += 1
    dists = {(x-xp)**2+(y-yp)**2 for y, X in rows.items()
             for yp, Xp in rows.items() for x in X for xp in Xp}
    mass = F(0)
    data = {}
    for g in G:
        j = candidates[g]
        u, a, s = levels[j]
        P, Q = rows[a], rows[a+g]
        counts = Counter((x-y)**2 + g*g for x in P for y in Q)
        assert set(counts) <= dists
        w = sum(F(min(v, 2*s), 2*s) for v in counts.values())
        assert w >= F(len(P)+len(Q)-s, 2) >= (1-F(1, 2*L))*u
        mass += w
        data[g] = (j, a, s, counts)
    assert mass >= F(2*L-1, 2*(L+1))*sum(heavy)
    charge = F(0)
    stream = defaultdict(set)
    for g, h in combinations(sorted(G), 2):
        j, a, s, cg = data[g]
        k, b, t, ch = data[h]
        cost = sum(v*ch[d] for d, v in cg.items())
        charge += F(cost, 4*s*t)
        # Reconstruct collisions directly from the two ordered row pairs.
        lhs = defaultdict(list)
        for x, y in product(rows[a], rows[a+g]):
            lhs[(x-y)**2+g*g].append((x, y))
        count = 0
        for xp, yp in product(rows[b], rows[b+h]):
            d = (xp-yp)**2+h*h
            for x, y in lhs[d]:
                image = (x, xp, (y, g), (yp, h))
                assert image not in stream[j, k]
                stream[j, k].add(image)
                count += 1
        assert count == cost
        tally["gaps"] += 1
        tally["ordered collisions"] += cost
    assert len(dists) >= mass - charge
    nu = max(Counter(x for X in rows.values() for x in X).values())
    for (j, k), images in stream.items():
        a, b = levels[j][1], levels[k][1]
        A = set(rows[a]) | set(rows[b])
        T = {(x, y-u) for u in (a, b) for y, X in rows.items() for x in X}
        assert len(A) <= 2*m and len(T) <= 2*n
        assert max(Counter(x for x, y in T).values()) <= 2*nu
        for x, xp, p, q in images:
            assert x in A and xp in A and p in T and q in T
            assert p[1]**2 != q[1]**2
            assert (x-p[0])**2 + p[1]**2 == (xp-q[0])**2 + q[1]**2
        tally["level pairs"] += 1
    tally["row sets"] += 1


def stars():
    tally = Counter()
    for L, masses in ((2, (1, 2, 3, 5, 7)), (3, (2, 4, 8, 9, 12))):
        for w in product(masses, repeat=4):
            if max(w) < L*L:
                continue
            for Y in ((0, 1, 2, 3), (-3, 0, 2, 7)):
                rows = {y: tuple(range(y % 2, y % 2 + b))
                        for y, b in zip(Y, w)}
                stages(rows, L, tally)
    print("level-selection and injectivity checks:", sorted(tally.items()))


def obstruction():
    primes = (3, 5, 7, 11, 13, 17, 19, 23)
    examples = 0
    for t in range(1, len(primes)+1):
        N = prod(primes[:t])
        m = N + 1
        a_values = [prod(word) for i in range(t+1)
                    for word in combinations(primes[:t], i)]
        common = set()
        for a in a_values:
            b = N // a
            if a >= b:
                continue
            i, j = (a+b)//2, (b-a)//2
            assert 0 < j < i <= N and i*i == j*j + N
            assert 2*(m-i) + 2*(m-j) > 2*m
            common.add(i*i)
        assert len(common) == 2**(t-1)
        if t <= 4:
            assert common == ({i*i for i in range(1, m)}
                              & {j*j+N for j in range(m)})
        if t <= 3:
            sites = list(product(range(m), range(2)))
            mu = Counter((x-xp)**2 + N*(y-yp)**2
                         for (x, y), (xp, yp) in combinations(sites, 2))
            assert len(mu) == 2*m - 1 - 2**(t-1)
            assert {d for d, v in mu.items() if v > 2*m} == common
            assert sum(v <= 2*m for v in mu.values()) == 2*m-1-2**t
        examples += 1
    print("two-row factor families:", examples, "largest overlap:", len(common))


if __name__ == "__main__":
    assert __debug__, "enable assertions"
    exponents()
    paths()
    stars()
    obstruction()
