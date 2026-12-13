#!/usr/bin/env python3
"""Independent finite diagnostics; Python 3.9+, integer/rational only.

Abstract thrackles need not all be realizable as diameter graphs. The
trapezoids test local algebra separately from cyclic even-ring counts.
"""
from fractions import Fraction as F
from itertools import combinations,product
from math import isqrt


def thrackles(n):
    # All subsets of vertex pairs in convex order with every pair
    # sharing an endpoint or crossing, and no isolated vertices.
    edges=list(combinations(range(n),2))
    def ok(e,f):
        i,j=e
        u,v=f
        return i in f or j in f or ((i<u<j)!=(i<v<j))
    allowed=[sum(1<<j for j,f in enumerate(edges) if j>i and ok(e,f))
             for i,e in enumerate(edges)]
    sites=[(1<<i)+(1<<j) for i,j in edges]
    def go(rem,cov,chosen):
        if cov==(1<<n)-1:yield chosen
        while rem:
            bit=rem&-rem
            rem-=bit
            k=bit.bit_length()-1
            yield from go(rem&allowed[k],cov|sites[k],chosen+[edges[k]])
    yield from go((1<<len(edges))-1,0,[])


def gaps():
    count=isolated=tests=0
    for n in range(3,12):
        P=range(n)
        for G in thrackles(n):
            count+=1
            adj=[set() for _ in P]
            for i,j in G:
                adj[i].add(j)
                adj[j].add(i)
            repeated={i for i in P if adj[i]&adj[(i+1)%n]}
            assert len(repeated)==2*len(G)-n
            rows=sorted((i,j if j>i else j+n) for i in P for j in adj[i])
            after=rows[1:]+[(rows[0][0]+n,rows[0][1]+n)]
            assert all((k-i,l-j) in ((1,0),(0,1),(1,1))
                       for (i,j),(k,l) in zip(rows,after))
            # Give every allowed gap a double, except for a marked
            # missing transition, then additionally mark one site as
            # lacking two active-unit contacts. Also test no marks.
            single={i:next(iter(adj[i])) for i in P if len(adj[i])==1}
            mutual={i:j for i,j in single.items() if j in single}
            opp={}
            for i,j in mutual.items():
                if (i+1)%n in mutual:
                    assert mutual[(i+1)%n]==(j+1)%n
                    assert len({i,j,(i+1)%n,(j+1)%n})==4
                    opp[i]=j
            assert all(opp[j]==i for i,j in opp.items())
            isolated+=len(opp)
            for mark in range(-1,n):
                bad=set() if mark<0 else {mark}
                missing=repeated if mark<0 else repeated|{(mark+2)%n}
                clean={i:j for i,j in opp.items()
                       if i not in missing and j not in missing
                       and not ({i,j,(i+1)%n,(j+1)%n}&bad)}
                assert all(clean[j]==i for i,j in clean.items())
                assert n-len(clean)<=6*len(repeated)+4*len(bad)+2*len(missing)
                tests+=1
    return count,isolated,tests


def roots(x):
    scale=10**400
    q=isqrt(x.numerator*scale**2//x.denominator)
    return F(q,scale),F(q+1,scale)


def trapezoids():
    total=0
    v=[F(1,k) for k in (100,101,150,251,1000,10**6,10**12,10**40,10**90)]
    for s,t in product(v,v):
        h2=1-(s-t)**2/4
        assert h2+(s+t)**2/4==1+s*t
        hl,hr=roots(h2)
        def z2(a,b):
            # Bound the vertical offset via rationalization, including
            # a tiny base compared with the opposite base.
            g2=1-b*b/4
            gl,gr=roots(g2)
            assert 4*(g2-h2)==a*a-2*a*b
            pre=abs(g2-h2)
            lo,hi=pre/(gr+hr),pre/(gl+hl)
            assert hi<=a*(a+2*b)/7
            return a*a/4+lo*lo,a*a/4+hi*hi
        x,y=z2(s,t)
        r,w=z2(t,s)
        if s==t:
            assert (x,y)==(r,w) and hl==1
            # m^2=2-2 sqrt(1-p/4).
            gl,gr=roots(1-s*s/4)
            assert x<=2-2*gl and y>=2-2*gr
        elif s<t:assert y<r
        else:assert x>w
        total+=1
    return total


def lengths():
    tests=0
    for k in list(range(100,350))+[10**6,10**20,10**100]:
        m=F(1,k)
        p=4*m*m-m**4
        r=(1-m*m)/2
        assert (r+F(1,2))**2==1-p/4
        assert p/4+(F(1,2)-r)**2==m*m
        assert (1+p)/4+r*r+r==1
        # Squared chords at the two nearest subunit alternatives.
        s=2*r
        A2=(1-p)**2/(1+p)
        T1=1-4*r*p/(1+p)
        assert max(A2,T1)<s*s<1
        assert 1+p-s*s==6*m*m-2*m**4
        # All d' in (s,1): new radius > .48, offset >= 2 theta.
        assert (1+p)/4<F(51,100)**2 and s>F(99,100)
        assert 4*r*F(48,100)*p/(1+p)>m*m
        tests+=1
    return tests


def masks():
    cases=probes=0
    for k in range(8,202,2):
        # Alternating outer/inner sites at integral multiples of pi/k.
        S=range(2*k)
        drop={k-1,k,k+1}
        counts=[[0]*4,[0]*4]
        for i,j in combinations(S,2):
            gap=min(j-i,2*k-(j-i))
            if gap==k:kind=2 if i%2 else 0 # inner opposite / diameter
            elif gap==k-1 or (gap==k-2 and not i%2):kind=1
            elif gap==1:kind=3
            else:continue
            counts[0][kind]+=1
            if i not in drop and j not in drop:counts[1][kind]+=1
            probes+=1
        assert counts[0]==[k//2,3*k,k//2,2*k]
        assert all(0<b<=a<=b+18 for a,b in zip(*counts))
        assert min(abs(i-k) for i in S if i not in drop)==2
        assert [i for i in S if i not in drop and abs(i-k)==k]==[0]
        cases+=1
    return cases,probes


def tilts():
    # cos(pi/5)>.8 and sin(pi/5)<.6 from the regular pentagon.
    assert F(11,5)**2<5
    assert (F(6,1000)+F(3,5)/3)/F(4,5)<F(1,3)
    for tilt,allow in ((F(2,100),F(6,1000)),(F(1,1000),F(1,2000))):
        assert tilt-tilt**3/6>allow
    assert F(1,1000)+2*F(16,10000)*F(101,100)<F(1,100)
    return "PASS"


if __name__=="__main__":
    if not __debug__:raise RuntimeError("assertions required")
    print("packing margins:",tilts())
    print("abstract diameter graphs / opposite jumps / marked tests:",gaps())
    print("trapezoids including unequal tiny bases:",trapezoids())
    print("locked-length and insertion bounds:",lengths())
    print("even-ring deletions / highest-three or shortest pairs:",masks())
    print("Finite exact diagnostics: PASS")
