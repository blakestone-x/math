"""Exact rational guards and cyclic bookkeeping for the pentagonal core.

The proof of the geometry is analytic. The cyclic loops enumerate necessary
incidence masks, not a list of geometric realizations. Run with python3 -B.
"""

from fractions import Fraction as F
from itertools import product


def guards():
    # All interval endpoints below are rational.
    a, A = F(".30901"), F(".30902")
    h, H = F(".95105"), F(".95106")
    assert (4*a + 1)**2 < 5 < (4*A + 1)**2
    assert h*h < 1-A*A < 1-a*a < H*H
    assert F(".525")*2*H < 1 < F(".526")*2*h
    assert F(".1564")**2 < (1-H)/2 < (1-h)/2 < F(".1565")**2
    assert F(".8909")**2 < (1+2*a*h)/2 < (1+2*A*H)/2 < F(".8912")**2
    low = 8*a*F(".1564")*F(".8909")
    high = 8*A*F(".1565")*F(".8912")
    q, Q = F(".809"), F(".810")
    assert q*q < 1-high < 1-low < Q*Q
    assert (h-F(".202"))**2 > Q*Q-a*a
    assert (H-F(".204"))**2 < q*q-A*A
    assert 2*h-F(".204") > 4*A*H
    assert q*q + (q-F(".204"))**2 + q*(q-F(".204")) > 1
    assert q-F(".526") > F(".324")*(1-2*a*a)
    assert 2*F(".324")*A < F(".202")
    assert 2*F(".321")*(2*a*h) > F(".204")

    # x0 is the unique acute test angle with sin(x0/2) = .12.
    u = F(".12")
    c, C = F(".99277"), F(".99278")
    assert c*c < 1-u*u < C*C and u < F(".1564")
    v, V = a*c-H*u, A*C-h*u
    assert 0 < v < V and 1-2*V*V > 0
    p_lo, p_hi = 8*a*u*(h*c-A*u), 8*A*u*(H*C-a*u)
    assert F(".269") < p_lo < p_hi < F(".270")
    assert 8*v*v*(1-2*V*V) > F(".274")
    assert 2*(A*(1-2*u*u)-2*h*u*c) < F(".148")
    assert 2*H*F(".15")-F(".15")**2 < F(".263")
    print("rational guards: PASS")


def bookkeeping():
    # Active bridges are indexed by their left pivot (modulo five).
    masks = exceptions = with_i = duplicate = 0
    for counts in product(range(5), repeat=5):
        leaves = sum(counts)
        if not 1 <= leaves <= 4:
            continue
        g = sum(bool(t) for t in counts)
        runs = sum(bool(t) and not counts[k-1] for k, t in enumerate(counts))
        possible = {k for k in range(5) if counts[k] or counts[(k+1)%5]}
        assert len(possible) == g+runs and 1 <= runs <= 2
        for mask in range(32):
            selected = {k for k in range(5) if mask >> k & 1}
            if not selected <= possible:
                continue
            e = len(selected)
            for j in range(6):
                for i in range(5):
                    if e+j <= 5+leaves+i:
                        continue
                    masks += 1
                    assert i+leaves-g < runs and j > 0
                    if i+leaves-g == 0:
                        continue
                    exceptions += 1
                    assert runs == 2 and j == 5 and selected == possible
                    # A singleton run with a single leaf and both bridges
                    # tight forces the midpoint scale and excludes adjacency.
                    midpoint = any(t == 1 and not counts[k-1]
                                   and not counts[(k+1)%5]
                                   for k, t in enumerate(counts))
                    if midpoint and not (leaves == g == 2):
                        continue
                    if i:
                        assert i == 1 and leaves == g == 2 and midpoint
                        with_i += 1
                    else:
                        assert leaves == 4 and g == 3 and not midpoint
                        k = counts.index(2)
                        assert not counts[k-1] and not counts[(k+1)%5]
                        duplicate += 1
    print("necessary cyclic rows (j counted by size):", masks)
    print("exceptional rows before midpoint test:", exceptions)
    print("after midpoint test: unsupported", with_i, "duplicate", duplicate)
    assert with_i == duplicate == 5


if __name__ == "__main__":
    guards()
    bookkeeping()
