"""Exact grid certificate for the edge multiplier and supplementary checks.
Run with Python 3.10+ and assertions enabled. No third-party dependencies.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from random import Random



def raw(r, x, y):
    positive = lambda z: max(z, 0)
    return (positive(x*x-r*r)*y + positive(y*y-r*r)*x
            - positive(1-r*r*x) - positive(1-r*r*y))


def certificate():
    # All sampled coordinates are in units 1/D. Phi uses scale A.
    M = 128
    D = 1000*2*M
    A = 600*D**3
    cuts = [17*D//20, D]
    def phi(x, y):
        def score(r):
            return (max(0, x*x-r*r)*y + max(0, y*y-r*r)*x
                    - max(0, D**3-r*r*x) - max(0, D**3-r*r*y))
        return 3*(62*score(cuts[0]) + 41*score(cuts[1]))
    grid = sorted(set(range(1000,6001,10)) | set(range(1800,2401)))
    assert len(grid) == 1041
    margins = []
    for j,b in zip(grid,grid[1:]):
        a = j*(D//1000)
        slope = Q(5,3)*max(0, Q(j-2190,1000))
        S = slope*A/D
        assert S.denominator == 1
        S = int(S)
        refs = [min(r,a-r) for r in cuts]
        intercept = min(phi(r,a-r)-S*r for r in refs)
        total = 0
        for k in range(M+1):
            x = j*k
            y = a-x
            p = min(phi(x,y),intercept+S*x)
            if k % 32 == 0:
                def f(z):
                    return (62*raw(Q(17,20),z,Q(j,1000)-z)
                            +41*raw(1,z,Q(j,1000)-z))/200
                u = Q(x,D)
                ref = min([f(u)] + [f(Q(q,D))+slope*(u-Q(q,D)) for q in refs])
                assert Q(p,A) == ref
            total += p*(1 if k in (0,M) else 2)
        gap = Q(total,2*M*A) - (Q(b,1000)-Q(25,12))
        assert gap > Q(1,4000)
        margins.append((gap,j,b))
    gap,j,b = min(margins)
    print("certificate",len(margins),"intervals,",M+1,"samples each,",len(margins)*(M+1),"total")
    print("minimum excess over right-end target",gap,"on",Q(j,1000),Q(b,1000))
    print("integer/fraction cross-checks",len(margins)*5)


def incidence():
    # Exhaust nonempty row and column sizes <=4, including isolated rows.
    trials = 0
    good = 0
    failures = 0
    for r,c in product(range(1,5),repeat=2):
        for rows in product(range(1<<c),repeat=r):
            trials += 1
            passes = all((a & b).bit_count()<=1 for a,b in combinations(rows,2))
            good += passes
            cum = sorted((w.bit_count() for w in rows), reverse=True)
            # Sum of positive parts of deg - sqrt(c) <= c, equivalently
            # the same inequality before truncation for each top subset.
            ok = all(max(0,sum(cum[:j])-c)**2<=j*j*c for j in range(1,r+1))
            assert ok or not passes
            failures += not ok
    assert failures > 0
    print("incidence matrices",trials,"quadrilateral-free",good,"failed without hypothesis",failures)


def weighted_checks():
    # Complete each partial orientation in increasing label order. In the
    # random tests each allowed edge has retention probability w/D.
    def check(m, edges, D):
        indeg = [0]*m
        w = [[0]*m for _ in range(m)]
        for i,j,h in edges:
            indeg[j] += 1
            w[i][j] = h
        e = sum(map(sum,w))
        z = sum(w[i][j]*w[i][k]*w[j][k]
                for i in range(m) for j in range(m) for k in range(m))
        v4 = sum((2*i-m+1)**2 for i in indeg)
        # e/D <= 11 m^2/32 - 1/12 - V/m + 2 z/(m D^3).
        assert 96*m*D*D*e <= (33*m**3-8*m-24*v4)*D**3+192*z
    trials = 0
    for m in range(2,6):
        pairs = list(combinations(range(m),2))
        for signs in product((-1,0,1),repeat=len(pairs)):
            check(m,[(i,j,int(s>0)) if s>=0 else (j,i,1)
                     for (i,j),s in zip(pairs,signs)],1)
            trials += 1
    rng = Random(61418)
    for m in range(3,23):
        for _ in range(50):
            edges = []
            for i,j in combinations(range(m),2):
                if rng.randrange(2):
                    i,j = j,i
                edges.append((i,j,rng.randrange(38)))
            check(m,edges,37)
    print("variance inequality",trials,"partial orientations and 1000 rational weighted tournaments")


def variance_diagnostics():
    # Rational samples across both analytic cases, including thresholds.
    count = 0
    for j in range(1,401):
        a = Q(j,40)
        for k in range(65):
            x = a*k/128
            y = a-x
            val = raw(1,x,y)+2*(x-a/2)**2/a
            want = a-2
            if a>=2:
                b = a-2
                want = 2*b+min(b*b,(a-Q(1,2))**2*x/a-3*b/2)
            assert val>=want
            count += 1
    assert Q(4,1)/Q(25,12)==Q(48,25)
    assert 4*Q(5,16)**2/Q(3,2)+Q(1,8)/Q(3,2)==Q(11,32)
    assert 12*(2-2*Q(11,32))==Q(63,4)
    print("variance minorant",count,"rational samples")
    print("multipliers",Q(48,25),Q(63,4))


if __name__=="__main__":
    assert __debug__
    certificate()
    incidence()
    weighted_checks()
    variance_diagnostics()
