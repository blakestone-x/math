#!/usr/bin/env python3
"""Exact finite diagnostics, not a substitute for either proof.

Only integer/rational arithmetic, Python 3.9+. Two-block arc data below
test a local hypothesis, not completion to a global planar optimizer.
"""
from collections import Counter,defaultdict
from fractions import Fraction as F
from itertools import combinations,product
from math import gcd


def circle(t):
    return (1-t*t)/(1+t*t),2*t/(1+t*t)


def sub(u,v):
    return u[0]-v[0],u[1]-v[1]


def dot(u,v):
    return u[0]*v[0]+u[1]*v[1]


def norm(u):
    return dot(u,u)


def incidence():
    # Tensor coefficients in (1,x,x^2) x (1,y,y^2), after
    # multiplying (5) by 2(1+x^2)(1+y^2).
    vec=((1,0,-1),(0,2,0),(1,0,1))
    basis=[tuple(vec[i][a]*vec[j][b] for a,b in product(range(3),repeat=2))
           for i,j in ((0,2),(1,2),(2,0),(2,1),(2,2))]
    pivots={}
    for v in basis:
        row=list(map(F,v))
        for i,e in pivots.items():
            row=[a-row[i]*b for a,b in zip(row,e)]
        k=next(i for i,x in enumerate(row) if x)
        pivots[k]=[x/row[k] for x in row]
    assert len(pivots)==5
    P=[p for p in product(range(-3,4),repeat=2) if p!=(0,0)]
    t=sorted({F(i,j) for i in range(-5,6) for j in range(1,4)})
    X=[circle(v) for v in t]
    assert len(set(X))==len(X) and all(norm(a)==1 for a in X)
    dist={(p,i):norm(sub(a,p)) for p in P for i,a in enumerate(X)}
    freq=Counter(dist.values())
    grid={}
    for i,x in enumerate(t):
        for j,y in enumerate(t):
            z,w=x.numerator,x.denominator
            r,s=y.numerator,y.denominator
            grid[i,j]=tuple(a*b for a in (w*w,z*w,z*z)
                            for b in (s*s,r*s,r*r))
    polys=set()
    incid=defaultdict(list)
    diag=off=equal=0
    for p,q in product(P,repeat=2):
        delta=norm(p)-norm(q)
        h=Counter(dist[p,i] for i in range(len(X)))
        g=Counter(dist[q,i] for i in range(len(X)))
        true=sum(h[v]*g[v] for v in h)
        if not delta:
            assert true<=2*len(X)
            equal+=true
            continue
        coeffs=(2*p[0],2*p[1],-2*q[0],-2*q[1],-delta)
        poly=tuple(sum(c*v for c,v in zip(coeffs,col)) for col in zip(*basis))
        factor=gcd(*poly)
        if next(c for c in poly if c)<0:factor=-factor
        primitive=tuple(c//factor for c in poly)
        assert primitive not in polys
        polys.add(primitive)
        hits=0
        for (i,j),mon in grid.items():
            if sum(c*z for c,z in zip(primitive,mon))==0:
                assert dist[p,i]==dist[q,j]
                incid[i,j].append(len(polys))
                if i==j:diag+=1
                else:off+=1
                hits+=1
        assert hits==true
    shared=Counter(c for curves in incid.values() for c in combinations(curves,2))
    assert max(shared.values())<=4
    assert sum(v*v for v in freq.values())==equal+diag+off
    return len(polys),len(grid),equal,diag+off,len(shared),max(shared.values())


def mul(z,w):
    return z[0]*w[0]-z[1]*w[1],z[0]*w[1]+z[1]*w[0]


def rot(a,d):
    # e^(2 i arctan(a/d)), integer numerator and denominator.
    return (d*d-a*a,2*a*d),d*d+a*a


def arc(k,d,offset,shift):
    # All coordinates have the same integer denominator S; the two
    # blocks use the same angular step and different starting phases.
    # With shift purely vertical we have a reflection symmetry at
    # offset=0, giving actual repeated values on parallel index lines.
    step,b=rot(1,d)
    powers=[(1,0)]
    for _ in range(1,k):powers.append(mul(step,powers[-1]))
    powers=[(x*b**(k-1-i),y*b**(k-1-i)) for i,(x,y) in enumerate(powers)]
    left,w=rot(-40*k,d)
    right,z=rot((40+offset)*k,d)
    den=d*d
    S=w*z*den*b**(k-1)
    def times(x,c):
        return x[0]*c,x[1]*c
    P=[times(mul(left,(x,-y)),z*den) for x,y in reversed(powers)]
    C=(shift[0]*S//den,shift[1]*S//d)
    Qrad=[times(mul(right,x),w*den) for x in powers]
    Q=[(C[0]+x,C[1]+y) for x,y in Qrad]
    pts=P+Q
    rad=P+Qrad
    for i,r in enumerate(rad):
        assert norm(r)==S*S and 50*abs(r[1])<S and r[0]>0
        assert all(dot(r,sub(x,pts[i]))<0 for j,x in enumerate(pts) if i!=j)
    for i,j in combinations(range(len(pts)),2):
        v=sub(pts[j],pts[i])
        assert v[1]>0 and 10000*v[1]**2>=99**2*norm(v)
    table=defaultdict(list)
    for i,j in product(range(k),repeat=2):
        table[norm(sub(P[i],Q[j]))].append((i,j))
    maxmult=max(map(len,table.values()))
    if C==(0,0):
        assert maxmult==k and len(table)==2*k-1
    else:
        assert maxmult<=6 and 6*len(table)>=k*k
        slopes=set()
        for hits in table.values():
            for (i,j),(u,v) in combinations(hits,2):
                assert u>i and v>j
                slopes.add(F(v-j,u-i))
        assert len(slopes)<=1
    return (len(table),k*k,maxmult,F(min(table),S*S),F(max(table),S*S))


def arc_suite():
    total=entries=lengths=ties=controls=0
    for k in (4,8,13,19,24):
        for d in (10**5*k**3,10**18*k**3):
            for shift in ((0,3),(1,3),(-2,0)):
                last=0
                for offset in (0,20,40):
                    count,num,mult,lo,hi=arc(k,d,offset,shift)
                    assert last<lo
                    last=hi
                    total+=1
                    entries+=num
                    lengths+=count
                    ties+=int(mult>1)
            arc(k,d,0,(0,0))
            controls+=1
    assert ties>0
    return total,entries,lengths,ties,controls


if __name__=="__main__":
    if not __debug__:raise RuntimeError("assertions required")
    print("quartics / chart points / same-radius equalities / incidences /")
    print("intersecting quartic pairs on chart sample / max common points:",incidence())
    print("arc blocks / entries / within-block distinct / blocks with repeats /")
    print("same-center controls:",arc_suite())
    print("Finite exact diagnostics: PASS")
