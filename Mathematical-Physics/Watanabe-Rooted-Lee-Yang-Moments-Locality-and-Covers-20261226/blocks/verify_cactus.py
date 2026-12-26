"""Rational spin sums on nonregular cacti, plus nonplanar insertion tests."""
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, prod
from pathlib import Path
import sys
from sympy import Poly, Symbol
from verify_marks import check

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from verify import K, Model
from verify_onset import distances


def spin_data(n, edges):
    for s in product((1, -1), repeat=n):
        yield s, prod(p.numerator if s[u] != s[v] else p.denominator
                      for u, v, p, _ in edges)


def imag(n, edges, y):
    # tan(angle_i) = y[i] / 100. Divide by product cosines.
    # Sum of angles below pi/2 guarantees the first region termwise.
    assert sum(y) < 150
    den = 0
    num = [0]*n
    for s, w in spin_data(n, edges):
        a, b = w, 0
        for v, d in zip(s, y):
            a, b = 100*a-d*v*b, 100*b+d*v*a
        assert a > 0
        den += a
        for i in range(n):
            num[i] += s[i]*b
    return [F(a, den) for a in num]


def cactus(m, perm, other, short):
    I = tuple(range(m))
    edges = [(0, 1, F(1, 2), I), (1, 0, F(3, 4), perm),
             (1, 2, F(2, 5), I), (2, 1, F(1, 7), other)]
    base = [(u, v, p, 0) for u, v, p, _ in edges]
    lift = [(u+3*s, v+3*t[s], p, 0)
            for u, v, p, t in edges for s in I]
    N = 3*m
    for y in [[1, 0, 0], [0, 4, 2], [3, 3, 3]]:
        M, H = imag(3, base, y), imag(N, lift, y*m)
        assert all(H[x] > M[x%3] for x in range(N))
    print("orbits", perm, other, "pointwise tests", 3*N)
    if not short:
        return
    check("nonregular cactus", 3, m, edges, 6)
    G, H = Model(3, base), Model(N, lift)
    d = [distances(lift, x) for x in range(N)]
    onset = []
    for x in range(N):
        R = min(d[x][a]+d[a][b] for a in range(N) for b in range(N)
                if a != b and a%3 == b%3)
        onset.append(R)
        for k in range(K+1):
            gap = H.q[x][k]-G.q[x%3][k]
            assert (gap == 0 if k < R else gap > 0)
    print("onsets", onset, "checked through", K)


def insertion(n, pairs, directions):
    edges = [(u, v, F((2*u+v)%5+1, 7), 0) for u, v in pairs]
    x = Symbol('x')
    atoms = list(spin_data(n, edges))
    count = 0
    for y in directions:
        # For integer y and x=tan(t), clear cos(t)^sum(y).
        # The real part of (1+ix)^a(1-ix)^b is a polynomial.
        assert sum(v > 0 for v in y) >= 2
        D = sum(y)
        cols = [[(-1)**(k//2)*sum((-1)**j*comb(a, k-j)*comb(D-a, j)
                                  for j in range(k+1))
                 for k in range(0, D+1, 2)] for a in range(D+1)]
        terms = [(s, w, cols[sum(d for v, d in zip(s, y) if v == 1)])
                 for s, w in atoms]
        for mask in range(1<<n):
            if mask.bit_count()%2:
                continue
            coeff = [0]*(D//2+1)
            for s, w, row in terms:
                sign = prod(s[i] for i in range(n) if mask>>i&1)
                for i, a in enumerate(row):
                    coeff[i] += w*sign*a
            assert coeff[0] > 0
            P = Poly.from_list(coeff[::-1], x)  # variable tan(t)^2
            (l, r), _ = P.intervals(inf=0, eps=F(1, 10**14))[0]
            if mask == 0:
                bl, br, B = l, r, P
            elif r >= bl:
                assert l <= br and P.gcd(B).count_roots(max(l, bl), min(r, br))
            count += int(mask != 0)
    print(n, "vertices, nonplanar insertion checks", count)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    insertion(5, combinations(range(5), 2),
              [[1]*5, [2, 0, 1, 0, 3], [0, 0, 0, 1, 1]])
    insertion(6, product(range(3), range(3, 6)),
              [[1]*6, [2, 0, 3, 0, 0, 1], [0, 1, 0, 2, 0, 0]])
    cactus(3, (1, 2, 0), (1, 0, 2), True)
    cactus(4, (1, 2, 0, 3), (0, 1, 3, 2), True)
    cactus(4, (1, 2, 3, 0), (1, 0, 2, 3), False)
