"""Exact diagnostics for fixed-k shell stability. Standard library, Python 3.9+."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations, combinations_with_replacement, product
from math import comb, gcd, lcm
from fractions import Fraction as F

checks = Counter()


def formulas(m):
    b = m // 2
    D = 1 if m <= 2 else b + int(m % 6 != 0)
    if m <= 3:
        K = 1
    elif m % 6 == 0:
        K = b-1
    elif m % 6 >= 4:
        K = b
    else:
        K = b+1
    return D, K


def circle(A, n):
    # A is a nonempty subset of the n-grid. Compare actual pair counts,
    # not directed counts and not the support of one arbitrary pin.
    m = len(A)
    def chord(x, y):
        return min((x-y) % n, (y-x) % n)
    counts = Counter(chord(x, y) for x, y in combinations(A, 2))
    d = len(counts)
    assert d >= m//2 and max(counts.values(), default=0) <= m
    if m >= 3 and d == m//2:
        H = len({(i-j) % n for i in A for j in A})
        assert H == m or (m % 2 == 0 and H == m+1)
    radius = n//6 if n % 6 == 0 else -1
    c = counts[radius]
    counts[radius] += m
    D = len(counts)
    K = sum(q <= m+1 for q in counts.values())
    assert D == d + (c == 0) and K == D - (c >= 2)
    a, b = formulas(m)
    assert D >= a and K >= b
    if c == 1:
        checks['equality at centered threshold'] += 1
    checks['one-shell configurations'] += 1
    return D, K


def small_group():
    for n in range(1, 15):
        for bits in range(1, 1 << n):
            A = {i for i in range(n) if bits >> i & 1}
            V = {(a-b) % n for a in A for b in A}
            subgroup = all((x-y) % n in V for x in V for y in V)
            if 2*len(V) < 3*len(A):
                assert subgroup
                for x in V:
                    assert 2*sum((t+x) % n in A for t in A) > len(A)
                checks['strict 3/2 subgroup tests'] += 1
            elif 2*len(V) == 3*len(A) and not subgroup:
                checks['boundary failures at 3/2'] += 1
            circle(A, n)
    assert checks['boundary failures at 3/2']
    for m in range(1, 125):
        Hs = {m, 6*((m+5)//6)}
        options = [circle(range(m), H) for H in Hs]
        assert tuple(map(min, zip(*options))) == formulas(m)
        checks['attained centered minima'] += 1


def exact_div(f, g):
    # Monic integer polynomials in ascending coefficient order.
    assert g[-1] == 1 and len(f) >= len(g)
    q, u = [0]*(len(f)-len(g)+1), list(f)
    for i in range(len(q)-1, -1, -1):
        q[i] = u[i+len(g)-1]
        for j, b in enumerate(g):
            u[i+j] -= q[i]*b
    assert not any(u)
    return q


@lru_cache(None)
def cyclo(n):
    p = [-1] + [0]*(n-1) + [1]
    for d in range(1, n):
        if n % d == 0:
            p = exact_div(p, cyclo(d))
    return tuple(p)


def cos_table(n):
    # Reduce z^t + z^(-t) modulo Phi_n. The resulting integer vectors are
    # exact representatives for twice the cosines of grid differences.
    p = cyclo(n)
    d = len(p)-1
    y = (1,) + (0,)*(d-1)
    powers = []
    for _ in range(n):
        powers.append(y)
        y = tuple((y[i-1] if i else 0)-y[-1]*p[i] for i in range(d))
    assert y == powers[0]
    C = [tuple(a+b for a, b in zip(powers[t], powers[-t])) for t in range(n)]
    assert len(set(C)) == n//2 + 1 and all(C[t] == C[-t] for t in range(n))
    return C


def cyclotomic():
    for n in range(1, 49):
        C = cos_table(n)
        labels = {}
        for a, b in combinations_with_replacement(range(1, 8), 2):
            support = defaultdict(set)
            for t, c in enumerate(C):
                key = tuple((a*a+b*b if i == 0 else 0) - a*b*v
                            for i, v in enumerate(c))
                support[key].add(t)
            assert len(support) == n//2+1
            assert all(len(U) in (1, 2) for U in support.values())
            labels[a, b] = support
        for (a, b), (c, d) in combinations(labels, 2):
            lam, beta = F(a*b, c*d), F(c*c+d*d-a*a-b*b, 2*c*d)
            assert lam > 0 and (lam, beta) != (1, 0)
            assert ((beta-1)**2, (beta+1)**2) != (lam**2, lam**2)
            S, T = labels[a, b], labels[c, d]
            U = set(S) & set(T)
            orbits = [len(S[key])*len(T[key]) for key in U]
            assert sum(x < 4 for x in orbits) <= 2
            assert 4*len(U)-6 <= sum(orbits) <= 44 and len(U) <= 12
            checks['distinct radius-label pairs'] += 1
            checks['common squared lengths'] += len(U)
            checks['exceptional endpoint orbits'] += sum(x < 4 for x in orbits)
            if a == b and c == d:
                assert (0,)*len(C[0]) in U
                checks['common zero'] += 1


def cosets():
    for H in range(1, 9):
        V = [tuple(i for i in range(H) if mask >> i & 1)
             for mask in range(1 << H) if 2*bin(mask).count('1') > H]
        # A quarter-step and a three-quarter-step do not align.
        n = 4*H
        for shift in range(4):
            for A, B in product(V, repeat=2):
                X = {(4*a-4*b+shift) % n for a in A for b in B}
                assert len(X) == H
                neg = {(-x) % n for x in X}
                assert (X == neg) == (shift % 2 == 0)
                T = {min(x, (-x) % n) for x in X}
                if shift % 2 == 0:
                    assert H <= 2*len(T) <= H+2
                else:
                    assert len(T) == H and not X.intersection(neg)
                checks['dense rotated pairs'] += 1
    for h, j in product(range(1, 21), repeat=2):
        n = lcm(h, j)
        a, b = range(0, n, n//h), range(0, n, n//j)
        V = Counter((x-y) % n for x in a for y in b)
        assert set(V.values()) == {gcd(h, j)}
        checks['cross-order representation counts'] += 1


def slack():
    assert F(106, 100) < F(3, 2)*F(96, 100)
    assert F(96, 100)**2 / F(106, 100) > F(53, 100)
    for k in range(1, 18):
        N = comb(k+1, 2)
        B = 24*comb(N, 2)+k+1
        for H in range(37, 55):
            m = [H-(i % 3) for i in range(k)]
            n = sum(m)
            baseline = (k+1)*F(n, 4)
            excess = sum(abs(x-y) for x, y in combinations(m, 2))
            assert sum(max(x, y) for x, y in combinations_with_replacement(m, 2)) == 2*baseline+F(excess, 2)
            assert F(N*H, 2)-baseline == (k+1)*F(k*H-n, 4)
            assert F(N*H, 2)-B == F(N*H, 2)-12*comb(N, 2)-1-(12*comb(N, 2)+k)
            checks['shell count identities'] += 1


if __name__ == '__main__':
    assert __debug__
    small_group()
    cyclotomic()
    cosets()
    slack()
    for key in sorted(checks):
        print(key, checks[key])
