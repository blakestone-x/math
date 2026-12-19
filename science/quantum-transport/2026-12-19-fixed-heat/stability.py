"""Exact interval certificate for the raw probe Jacobian throughout the box."""
from fractions import Fraction as F
from itertools import product
from fixed_heat import bounds, center, radius, v


def positive_pivots(A):
    """Unpivoted symmetric elimination. Work only with exact rationals."""
    pivots = []
    while A:
        p = A[0][0]
        assert isinstance(p, F) and p > 0
        pivots.append(p)
        A = [[x-row[0]*y/p for x,y in zip(row[1:], A[0][1:])]
             for row in A[1:]]
    return pivots


def check():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    for k, (low, high) in enumerate([("1.6549","1.7284"), ("-.1312","-.0828")]):
        a,b = -center[2*k], -center[2*k+1]
        da,db = radius[2*k:2*k+2]
        assert F(1,2) < b-db and b+db < 1
        assert 0 < a-da and a+da < 2
        assert F(low) < 2*v-(a+da)/(b-db)
        assert 2*v-(a-da)/(b+db) < F(high)
    rows = [bounds(6, [F(i==j) for j in range(6)], raw=True)
            for i in range(4)]
    floor = F(4,25)
    count = 0
    for tail in product([-1,1],repeat=3):
        s = (1,)+tail
        W = []
        for i,(intervals,err) in enumerate(rows):
            W.append([(x.lo-e if s[i]==s[j] else x.hi+e)
                      for j,(x,e) in enumerate(zip(intervals,err))])
        Q = [[(W[i][j]+W[j][i])/2 - floor*(i==j)
              for j in range(4)] for i in range(4)]
        pivots = positive_pivots(Q)
        print(s, "pivots", *[round(float(p),7) for p in pivots])
        count += len(pivots)
    assert count==32 and min(radius)/25==F(".0000732")
    print("PASS",count,"positive pivots, symmetric Jacobian > 0.16 I")


if __name__ == "__main__":
    check()
