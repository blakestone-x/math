"""Exact short-time checks of lattice.md on unbounded stable initial laws.

u_k=(2+beta) B(k,2+beta) uses the Euler beta function. Then u_1=1,
u_{k+1}/u_k=k/(k+2+beta). Summing under the beta integral gives
sum u_k = (2+beta)/(1+beta), sum k u_k = (2+beta)/beta.
For v_k = m u_k-u_{k+1}, sum m^(-k) v_k = 1 by telescoping.
Therefore f_0(k)=c v_k for k>0 and f_0(0)=1-c is normalized and
critical with c=beta/((m-1)^2 (2+beta)). This law has exponent 2+beta
and infinite tilted third moment for each tested beta.

A finite triangular prefix of coefficients is exact, as an output at k
only uses inputs through k+1. The code never discards or renormalizes the
remaining tail. The shifted masses use f_j/A_j, omitting the common factor
a A, which cancels from the identities. No limit is certified here.
"""

from fractions import Fraction as Q
from itertools import combinations
from math import comb, prod


def compositions(total, count):
    """Ordered tuples of positive integers using cuts between cells."""
    for split in combinations(range(1, total), count - 1):
        yield tuple(b - a for a, b in zip((0,) + split, split + (total,)))


def check(m, beta, depth=4, maximum=13):
    a = m - 1
    s0, s1 = (2 + beta) / (1 + beta), (2 + beta) / beta
    c = 1 / (a*a*s1)
    g, e = 1 + a*c*s0, c*(a*s1+s0)
    u = Q(1)
    f = [1-c]
    for k in range(1, maximum+1):
        u1 = u*k/(k+2+beta)
        f.append(c*(m*u-u1))
        u = u1
    h = [f]
    A = Q(1)
    seen = set()
    cases = ties = 0
    for j in range(depth):
        p = f[0]
        assert a*e == g
        # The normalized weight of the other m-1 inputs has mean one.
        assert a*e*g**(a-1) == g**a
        # Direct m-fold polynomial product on the tilted coefficients.
        poly = [Q(1)] + [Q(0)]*(len(f)-1)
        for _ in range(m):
            poly = [sum(poly[t]*f[k-t] for t in range(k+1))
                    for k in range(len(f))]
        nxt = [poly[k]/m for k in range(1, len(f))]
        nxt[0] += poly[0]
        A1 = A*p**a
        h.append([v/A1 for v in nxt])
        for K in range(j+2, maximum+1):
            target = K-j
            merge = Q(0)
            for r in range(2, m+1):
                coef = comb(m, r)*p**(m-r)*A**r/(m*A1)
                for xs in compositions(target, r):
                    bs = tuple(x+j for x in xs)
                    assert sum(bs)-K == (r-1)*j
                    assert (K, bs) not in seen
                    seen.add((K, bs))
                    merge += coef*prod(h[j][b-j] for b in bs)
            assert h[j+1][K-j-1] == h[j][K-j]+merge
            # Direct check of the largest-input bound, including ties.
            upper = Q(0)
            for xs in compositions(target+m, m):
                if xs[0] == max(xs):
                    upper += prod(f[x-1] for x in xs)
                    ties += xs.count(xs[0]) > 1
            assert upper >= nxt[target-1]
            cases += 1
        g, e = (g**m+a*p**m)/m, g**a*e-(g**m-p**m)/m
        f, A = nxt, A1
    assert a*e == g and ties
    return cases, len(seen), ties


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with Python assertions enabled.")
    rows = [check(m, Q(b, 2)) for m in (2, 3, 4) for b in (1, 2, 3, 4)]
    print("laws, positive-site checks, distinct meeting tuples, ties")
    print(len(rows), *(sum(vals) for vals in zip(*rows)))
