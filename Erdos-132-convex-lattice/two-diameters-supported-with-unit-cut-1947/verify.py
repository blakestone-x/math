"""Exact diagnostics for the two supported diameters proof, no dependencies."""
from fractions import Fraction as Q
from itertools import combinations, product


def scales():
    m = Q(21, 100)
    m_lo = Q(18, 100)
    s3_up = Q(1733, 1000)
    s3_lo = Q(1732, 1000)
    assert s3_lo**2 < 3 < s3_up**2
    assert Q(22, 7)/15 < m
    assert Q(1415, 1000)**2 > 2
    assert (Q(1415, 1000) + m)**2 < 3
    D = Q(1177, 1000)
    assert 1-m*m/8 + s3_up*m/2 < D
    assert D**2-1 < Q(386, 1000)
    assert m + Q(386, 1000) < 1
    assert (1-m)**2 + 1-m > Q(386, 1000)
    assert (1-m_lo)**2 > Q(2, 3)
    assert Q(1155, 1000)**2 > Q(4, 3)
    assert Q(1155, 1000) + 2*m_lo < Q(1524, 1000)
    assert Q(1524, 1000)**2 < Q(12, 5)
    angle = Q(3, 10)
    assert 1-(D+2*m)**2/2 > -(angle-angle**3/6)
    assert angle-m_lo < Q(1, 5)
    assert (8*m)**2 < 3
    ell = Q(994,1000)
    assert ell**2 < 1-m*m/4
    slope = Q(839,1000)
    assert s3_lo/2-m/(4*(1+ell)) > slope
    assert s3_lo*ell + m_lo/2 > Q(18,10)
    assert s3_lo*slope > 1
    Dlo = 1 + slope*m
    assert Dlo/2 - 2*m*(1+m)/Dlo > Q(15, 100)
    assert D/2 < Q(6,10)
    assert (1+slope*m_lo)/2 > Q(57,100)
    assert s3_up/8 + 15*m/(8*(1+slope*m_lo)) < Q(6,10)
    c = Q(23,100)
    assert Q(98,100)**2 < 1-Q(15,100)**2
    assert Q(15,100)*ell + Q(98,100)*m_lo/2 > c
    assert 3*s3_up < 2*Q(18,10)**2
    assert Q(82,100)**2 < 1-Q(57,100)**2
    assert Q(97,100)**2 < 1-c*c
    assert Q(18,10)+3*(c*Q(82,100)+Q(57,100)*Q(97,100)) > 4
    # (2m cos(delta/2))^2 / m^2 exceeds (2 cos(pi/12))^2.
    assert 4-m*m > 2 + s3_up
    print("threshold, sector and step comparisons: pass")


def chains():
    # Every selected edge cell is comparable; include only lists using
    # every index on both sides (C has no isolates).
    tests = 0
    for s, t in product(range(1, 5), repeat=2):
        cells = list(product(range(s), range(t)))
        for L in range(max(s, t), s+t):
            for edges in combinations(cells, L):
                if {x for x, _ in edges} != set(range(s)):
                    continue
                if {y for _, y in edges} != set(range(t)):
                    continue
                if any(a[1] > b[1] for a, b in zip(edges, edges[1:])):
                    continue
                parts = [{i} for i in range(s+t)]
                for x, y in edges:
                    A = next(p for p in parts if x in p)
                    B = next(p for p in parts if s+y in p)
                    assert A is not B
                    parts.remove(B)
                    A.update(B)
                assert s+t-L == len(parts)
                for e, i in product(range(3), range(5)):
                    # Extremal N=n+1; larger N increases both budgets.
                    for b in (s+t, s+t+10):
                        n = 4+b+i
                        N = n+1
                        assert N-e+L >= n
                        assert N-e-L-(b-s-t) >= 4+i
                tests += 1
    print("ordered cut forests tested:", tests)


def runs():
    # k<=3, T<=11 imply b<=17. Enumerate all longer-side locations.
    rows = owners = 0
    for b in range(15, 18):
        for k in range(1, 4):
            for gaps in combinations(range(b), k):
                T = sum(j not in gaps and (j-1) % b not in gaps
                        for j in range(b))
                z = sum(j in gaps and (j-1) % b in gaps
                        for j in range(b))
                assert T == b-2*k+z
                if T > 11:
                    continue
                assert k >= 2
                if k == 2:
                    assert z == 0
                rows += 1
                for V in range(k+1, 5):
                    # List the mate-end counts with triangle owners first.
                    for U in product(range(3), repeat=4):
                        if sum(U) < 4:
                            continue
                        mixed = 8-sum(U[:V])
                        assert T+k+mixed <= b+4
                        owners += 1
    print("retained gap patterns:", rows)
    print("occupied-end ledgers tested:", owners)


if __name__ == "__main__":
    scales()
    chains()
    runs()
