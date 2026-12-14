"""Exact diagnostics for the strip spectrum. No asymptotic claim uses this run."""
from collections import defaultdict
from fractions import Fraction
from itertools import product
from math import comb, gcd, isqrt

import sympy as S


def monomials(d):
    return [(i, j, k, d-i-j-k) for i in range(d+1)
            for j in range(d-i+1) for k in range(d-i-j+1)]


def weight(m):
    # Weighted basis is K, P, T, L.
    return m[0] - m[3]


def rank_mod(rows, p):
    pivots = {}
    for row in rows:
        while any(row):
            j = next(i for i, u in enumerate(row) if u % p)
            if j not in pivots:
                inv = pow(row[j], -1, p)
                pivots[j] = [u*inv % p for u in row]
                break
            row = [(v - row[j]*w) % p for v, w in zip(row, pivots[j])]
    return len(pivots)


def expand(X, d, p):
    # Columns are K,J,N,T monomials. Rows are K,P,T,L monomials.
    basis = monomials(d)
    out = {m: [] for m in basis}
    for powers in basis:
        cur = {(0, 0, 0, 0): 1}
        for form, count in zip(X, powers):
            for _ in range(count):
                nxt = defaultdict(int)
                for i, v in enumerate(form):
                    if not v:
                        continue
                    for m, u in cur.items():
                        key = m[:i] + (m[i]+1,) + m[i+1:]
                        nxt[key] = (nxt[key] + u*v) % p
                cur = nxt
        for m in basis:
            out[m].append(cur.get(m, 0))
    return out


def conjugates():
    # A nonzero minor mod p certifies characteristic-zero rank.
    p = 97
    roots = [[v for v in range(p) if v*v % p == n] for n in (2, 3)]
    assert list(map(len, roots)) == [2, 2]
    pairs = list(product(*roots))
    assert len({(4*r-3*s) % p for r, s in pairs}) == 4
    assert rank_mod([[1, r, s] for r, s in pairs], p) == 3
    for d in range(1, 8):
        D = comb(d+3, 3)
        assert len(monomials(d)) == D
        assert sum(map(weight, monomials(d))) == 0
        for h in (-19, -7, 0, 3):
            rows = []
            for r, s in pairs:
                tau = (114-4*r-12*s-48*r*s-3*h)*pow(6, -1, p) % p
                X = [[1, 0, 0, 0], [r, 1, 0, 0],
                     [s, 4*pow(3, -1, p), -tau*pow(3, -1, p), -pow(3, -1, p)],
                     [0, 0, 1, 0]]
                assert rank_mod(X, p) == 4
                M = expand(X, d, p)
                rows.extend(row for m, row in M.items() if weight(m) > 0)
            assert rank_mod(rows, p) == D - 1
        print(f'd={d}  positive-weight rank {D-1}/{D} at each of four shifts mod {p}')


def pivots():
    # All shifts of tied and lower terms in a test polynomial row.
    def key(entry):
        i, m = entry
        return weight(m), m, i

    count = 0
    for t in range(1, 6):
        for g in range(1, 5):
            row = [(i, m) for i in range(t) for m in monomials(g)
                   if weight(m) <= 1]
            for d in range(g, 10):
                lead = set()
                for M in monomials(d-g):
                    shifted = [(i, tuple(a+b for a, b in zip(m, M))) for i, m in row]
                    term = max(shifted, key=key)
                    assert key(term)[0] == 1 + weight(M)
                    lead.add(term)
                E = comb(d-g+3, 3)
                assert len(lead) == E and sum(weight(m) for _, m in lead) == E
                count += E
    print('Distinct pivots and weight sums checked for', count, 'multiples')
    for denom in (10, 100, 1000):
        eps = Fraction(1, denom)
        d = 16 * denom
        D, E = comb(d+3, 3), comb(d+1, 3)
        full = Fraction(5, 4)*(D-E)-eps*E
        assert full < 0
        for g in range(1, 9):
            Eg = comb(d-g+3, 3)
            quot = (Fraction(1, 4)-eps)*(5*D-Eg)-Eg
            assert quot < 0
        print(f'epsilon=delta=1/{denom}  d={d}  worst tested exponents {full}, {quot}')
    assert Fraction(5, 4)*(comb(5, 3)-1)-Fraction(1, 10) > 0


def b_bounds(K):
    # Integer bounds for 18*scale*b_*(K/2), strict on both sides.
    a = 9*K*K-15*K+228
    lo = hi = scale*a
    for c, t in zip((48*K-8, -36*K-24, -96), roots_scaled):
        lo += min(c*t, c*(t+1))
        hi += max(c*t, c*(t+1))
    return lo, hi


scale = 1 << 112
roots_scaled = tuple(isqrt(v*scale*scale) for v in (2, 3, 6))


def sample(K):
    lo, hi = b_bounds(K)
    e = K % 2
    n = e + 2*((lo-18*scale*e)//(36*scale))
    assert 18*scale*n <= lo < hi <= 18*scale*(n+2)
    if K*(lo-18*scale*n) >= 40*18*scale:
        return None
    assert K*(hi-18*scale*n) <= 40*18*scale
    assert n >= 5 and 0 <= K//2 <= n//2-2

    return cutoffs(n, K)


def cutoffs(n, K):
    e = n % 2
    assert K % 2 == e

    def twice_w(four_v):
        # Nearest integer of parity e to sqrt(four_v), ties rounded up.
        a = isqrt(four_v)
        return a + ((a-e) % 2)

    J = twice_w(4*n-3-e)
    both = [twice_w(4*n-8+(K+j)**2) for j in (-1, 1)]
    assert sum(both) % 2 == 0 and both[1]-both[0] in (0, 2)
    N = sum(both)//2
    return n, K, J, N


def Y_values(K, J, N):
    return K, J, N, J*J-2*K*K, N*N-3*K*K


def all_terms(K, J, N):
    return (1, K, J, N, K*K, K*J, K*N, J*J, J*N, N*N)


def gram(K, J, N):
    Y = Y_values(K, J, N)
    x = all_terms(K, J, N)
    assert gcd(*Y) == gcd(K, J, N)
    for v in (Y, x[1:]):
        A = S.eye(len(v)).row_join(-S.Matrix(v))
        assert A*S.Matrix((*v, 1)) == S.zeros(len(v), 1)
        assert (A*A.T).det() == 1+sum(z*z for z in v)
    # Expanded kernel of (1,Y), in the ten ordinary coefficient coordinates.
    B = S.zeros(5, 10)
    for i, j in enumerate((1, 2, 3, 7, 9)):
        B[i, 0], B[i, j] = -Y[i], 1
    B[3, 4], B[4, 4] = -2, -3
    assert B*S.Matrix(x) == S.zeros(5, 1)
    assert B[:, [1, 2, 3, 7, 9]] == S.eye(5)
    det = (B*B.T).det()
    base = 1+sum(v*v for v in Y)
    # Added rank-one Gram term has squared vector length 13.
    assert base <= det <= 14*base


def minima(x, limit=9):
    # Meet in the middle over all ten coefficients, independently of Y.
    for h in range(1, limit+1):
        table = defaultdict(list)
        for c in product(range(-h, h+1), repeat=5):
            table[sum(u*v for u, v in zip(c, x[:5]))].append(c)
        rows = []
        for c in product(range(-h, h+1), repeat=5):
            for b in table.get(-sum(u*v for u, v in zip(c, x[5:])), ()):
                row = b+c
                if any(row):
                    rows.append(row)
        A = S.Matrix(rows) if rows else S.zeros(0, 10)
        rank = A.rank()
        if h == 1:
            out = []
        out += [h]*(rank-len(out))
        if rank == 9:
            return out
    raise AssertionError('increase search limit')


def dual_test(Y):
    # Exact distances with denominator K, and a direct congruence witness.
    K, *tail = Y
    best = K
    for q in range(1, 65):
        p = [(2*q*y+K)//(2*K) for y in tail]
        dist = max(abs(q*y-K*z) for y, z in zip(tail, p))
        best = min(best, dist)
        seen = {}
        for v in product(range(isqrt(isqrt(q))+1), repeat=4):
            c = sum(t*z for t, z in zip(v, p)) % q
            if c in seen:
                b = tuple(u-vv for u, vv in zip(v, seen[c]))
                num = sum(u*z for u, z in zip(b, p))
                assert num % q == 0
                a = (-num//q, *b)
                assert q*abs(sum(i*j for i, j in zip(a, Y))) <= 4*isqrt(isqrt(q))*dist
                break
            seen[c] = v
        else:
            raise AssertionError('no collision')
    return best


def strip():
    assert cutoffs(27, 9) == (27, 9, 11, 14)
    assert sample(14) == (86, 14, 18, 23)
    lo, _ = b_bounds(9)
    assert 9*(lo-18*scale*27) > 40*18*scale
    lo, hi = b_bounds(20)
    assert 18614*18*scale < 100*lo < 100*hi < 18615*18*scale
    points = [p for K in range(8, 100001) if (p := sample(K))]
    assert (186, 20, 28, 34) in points
    for n, K, J, N in points:
        gram(K, J, N)
        dual_test(Y_values(K, J, N))
    print('Sample strip points (one nearest lower parity order per K):', len(points))
    print('Nonprimitive Y:', sum(gcd(*p[1:]) > 1 for p in points))
    print('All q=1,...,64 tested per point. Gram, saturation and congruence checks passed.')
    for n, K, J, N in [(186, 20, 28, 34), points[len(points)//3], points[len(points)//2]]:
        x = all_terms(K, J, N)
        print('n,K,J,N =', (n, K, J, N), 'successive minima', minima(x))


if __name__ == '__main__':
    assert __debug__, 'enable Python assertions'
    conjugates()
    pivots()
    strip()
