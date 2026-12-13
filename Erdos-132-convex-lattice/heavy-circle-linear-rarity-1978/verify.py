#!/usr/bin/env python3
"""Exact diagnostics for angular maps and the population extraction.
Python 3.9+, integers and rationals only. Not an asymptotic proof.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations,combinations_with_replacement,product


def profiles():
    # Angle indices mod 12.  Each entry encodes twice a cosine as a+b sqrt(3).
    cos2=[(2,0),(0,1),(1,0),(0,0),(-1,0),(0,-1),
          (-2,0),(0,-1),(-1,0),(0,0),(1,0),(0,1)]
    radius=list(range(1,11))+[10**15,10**15+1]
    pairs=list(combinations_with_replacement(radius,2))
    values={(r,s):[(r*r+s*s-r*s*a,-r*s*b) for a,b in cos2] for r,s in pairs}
    tests=exceptions=worst=hits=0
    for P,Q in combinations(pairs,2):
        R={(x,y) for x,y in product(range(12),repeat=2)
           if values[P][x]==values[Q][y]}
        # For the same curve through two points this is also the count
        # of common translate labels, up to reversing the offset.
        count=Counter(((a-x)%12,(b-y)%12) for (a,b),(x,y) in product(R,repeat=2))
        mu0=sum(t*t for t in P)==sum(t*t for t in Q)
        if R:hits+=1
        for shift in product(range(12),repeat=2):
            if shift==(0,0):continue
            if shift==(6,6) and mu0:
                assert count[shift]==len(R)
                exceptions+=1
            else:
                tests+=1
                worst=max(worst,count[shift])
                assert count[shift]<=4
    assert hits and exceptions and worst==4
    return len(pairs),hits,tests,exceptions,worst


def popular():
    # All nonempty pairs of angular subsets mod 8. Same squared
    # distance means differences equal up to sign for two fixed radii.
    subsets=[[i for i in range(8) if mask>>i&1] for mask in range(1,1<<8)]
    tests=shifts=0
    for A,B in product(subsets,repeat=2):
        m=max(len(A),len(B))
        h=Counter((a-b)%8 for a,b in product(A,B))
        counts=Counter(min(t,8-t) for t in ((a-b)%8 for a,b in product(A,B)))
        E=sum(v*v for v in counts.values())
        assert E<=2*sum(v*v for v in h.values())
        # Set beta=E/(4*m^3) for this trial. Use common denominator 8*m^2.
        V={t for t in h if h[t]*4*m*m>=E}
        assert len(V)*E<=4*m**4 and sum(h[t] for t in V)*4*m>=E
        neighbors={a:{b for b in B if (a-b)%8 in V} for a in A}
        keep={a for a in A if len(neighbors[a])*8*m*m>=E}
        assert sum(len(neighbors[a]) for a in keep)*8*m>=E
        rows={b:[a for a in keep if b in neighbors[a]] for b in B}
        anchor=max(B,key=lambda b:len(rows[b]))
        assert len(rows[anchor])*8*m*m>=E
        pool={(b-anchor)%8 for b in B}
        for a in rows[anchor]:
            x=(a-anchor)%8
            available={s for s in pool if (x-s)%8 in V}
            assert available=={(b-anchor)%8 for b in neighbors[a]}
            assert len(available)*8*m*m>=E
            shifts+=len(available)
        tests+=1
    return tests,shifts


def accounts():
    tests=0
    for k in range(2,21):
        for first in range(1,101):
            for second in range(1,first+1):
                n=first+(k-1)*second+1
                if 4*second>=first:
                    assert k*first+second-n>=first-1
                else:
                    assert 4*(k*first-n)>3*first-4
                tests+=1
    for e in [F(1,1000),F(1,20),F(1,8),F(249,1000)]:
        a=F(3,4)+e
        assert a+F(7,4)+e/2-(2*a+1)==-e/2
        assert F(4,3)*(a+1)-(2*a+1)==-F(1,6)-2*e/3
        assert 2-4*a/3==1-4*e/3
    return tests


if __name__=="__main__":
    if not __debug__:raise RuntimeError("assertions required")
    print("radius pairs / overlapping pair comparisons / translated intersections /")
    print("antipodal symmetry cases / maximum nonexceptional intersection:",profiles())
    print("dense angular profiles / valid shifts after extraction:",popular())
    print("shell population balances:",accounts())
    print("Finite exact diagnostics: PASS")
