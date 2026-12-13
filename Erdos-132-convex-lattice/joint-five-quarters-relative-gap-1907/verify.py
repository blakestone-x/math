#!/usr/bin/env python3
"""Exact local diagnostics, not an exhaustive proof. Run python3 -IB verify.py."""
from fractions import Fraction as F
from itertools import combinations, product


def dot(x,y):
    return x[0]*y[0]+x[1]*y[1]


def minus(x,y):
    return x[0]-y[0],x[1]-y[1]


def sq(x,y=(0,0)):
    d=minus(x,y)
    return dot(d,d)


def direction(t):
    # t = tan(angle/2); use rational points on a circle.
    return (1-t*t)/(1+t*t), 2*t/(1+t*t)


def repeats():
    # Common mate O, one X at unit radius and two leaves on radius D.
    # Check the exact distance ranks and a grid of intermediate directions.
    checks=0
    O=(0,0)
    X=(1,0)
    for k in (7,19,80,500,10**6,10**12):
        for offset in range(1,10):
            D=1+F(offset,10*k)
            r=F(1,k)
            x,y=direction(r)
            i,j=(D*x,D*y),(D*x,-D*y)
            m2=sq(i,X)
            assert 0<m2<sq(i,j)<1<D*D<2
            assert sq(X,O)==1 and sq(i,O)==sq(j,O)==D*D
            assert sq(j,X)==m2 and m2>(D-1)**2
            assert (i[0]+j[0])>0 and i[1]+j[1]==0
            for h in range(-24,25):
                v=direction(r*h/25)
                z=(D*v[0],D*v[1])
                assert sq(z,X)<m2
                checks+=1
    return checks


def matched():
    # An actual four-site distance set. i=(0,0), X=(-m,0), mates P,Q.
    # Also probe other radius-m directions against both partner disks.
    checks=0
    for k,h in product((1000,2000,10001,10**6,10**12),range(1,9)):
        m=F(h,k)
        A,b=direction(F(1,k))
        i,X=(0,0),(-m,0)
        P,Q=(-m-A,b),(-m-A,-b)
        D2=sq(P)
        assert sq(Q)==D2 and 1<D2<2
        assert D2<=(1+m)**2 and (D2-1)/m>1
        assert sq(X,P)==sq(X,Q)==1 and sq(X)==m*m
        # Only h small enough gives m <= |P-Q|. Otherwise check the
        # directional algebra, not the claimed minimum of these four sites.
        if h<=3:
            assert m*m<sq(P,Q)<1
        X2=(-m-2*A,0)
        assert sq(X2,P)==sq(X2,Q)==1
        assert sq(X,X2)==4-sq(P,Q)>m*m
        for j in range(-40,41):
            x,y=direction(F(j,10*k))
            Y=(-m*x,-m*y)
            assert sq(Y)==m*m
            assert (max(sq(Y,P),sq(Y,Q))<=1)==(j==0)
            checks+=1
    return checks


def support():
    # All subsets of a local direction grid with at least 2 elements.
    # Two simultaneous tight constraints must use the extreme normals.
    normals=[direction(F(j,1250)) for j in range(-4,5)]
    checks=ties=0
    for h in range(-22,23):
        w=direction(F(h,2500))
        vals=[dot(w,v) for v in normals]
        assert min(vals)>0
        for mask in range(1,1<<len(normals)):
            keys=[j for j in range(len(normals)) if mask>>j&1]
            if len(keys)<2:
                continue
            minimum=min(vals[j] for j in keys)
            tight=[j for j in keys if vals[j]==minimum]
            if len(tight)>1:
                assert tight==[keys[0],keys[-1]]
                a,b=[normals[j] for j in tight]
                v=a[0]+b[0],a[1]+b[1]
                assert dot(w,v)>0 and dot(w,v)**2==sq(v)
                ties+=1
            checks+=1
    assert ties>0
    return checks,ties


def spare():
    # Put the disk normal along x, projection along (1,sigma).
    # Include exact boundary directions, not merely a strict interior grid.
    checks=boundary=0
    for k in (28,35,70,100,1000,10**6):
        sigma=F(2*k,k*k-1)
        proj=1,sigma
        sa,ca=F(2*k,k*k+1),F(k*k-1,k*k+1)
        assert sigma<F(9,100)
        V=[direction(F(j,16*k)) for j in range(-35,36)]
        rays=[(-y,x) for x,y in V]+[(y,-x) for x,y in V]+[(1,0),(-1,0)]
        assert (sa,-ca) in rays and dot(proj,(sa,-ca))==0
        for e in rays:
            if e[0]>0 or dot(proj,e)<=0:
                continue
            assert e[0]>-sa
            allowed=[d for d in rays if d[0]+e[0]<=0 and dot(d,proj)>0]
            assert all(abs(d[0])<=sa and d[1]>0 for d in allowed)
            for d,f in combinations(allowed,2):
                assert dot(d,f)>F(1,2)
                checks+=1
            # Closed-arc stress: admitting equality could add the
            # opposite endpoint at the limiting sine bound.
            relaxed=[d for d in rays if d[0]<=sa and dot(d,proj)>=0]
            assert (sa,-ca) in relaxed and (sa,-ca) not in allowed
            boundary+=1
    return checks,boundary


def charges():
    # Check extremal permitted values of N,M under (3),(4) without
    # error terms; no geometric realizability assumption. Then audit
    # the four distinct retained-edge accounts under every local split.
    final=local=equal=0
    for a,b in product(range(3,17),range(17)):
        for L,l in product(range(a+1),range(b+1)):
            for q in range(min(a,b-l)//2+1):
                for v in range(min(a,b-l)-2*q+1):
                    for u in (0,1,7,17):
                        n=a+b+u
                        N=a+b-L+q+v
                        M=b+3*u+2*L+l
                        assert 3*N+M<=5*n-2*u-L-3*q
                        assert 4*min(N,M)<=5*n
                        final+=1
                        equal+=int(4*min(N,M)==5*n)
    assert equal
    for b,u,L in product(range(12),range(7),range(6)):
        for t in range(b+1):
            for l in range(b-t+1):
                for s in range(l+1):
                    for y in range(min(l-s,t)+1):
                        for z in range(min(t-y,u)+1):
                            inside=L
                            mixed=s+L+t
                            fromB=b-t+y+z
                            fromU=3*u-z
                            assert inside+mixed+fromB+fromU<=b+3*u+2*L+l
                            local+=1
    return local,final,equal


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    print("intermediate-leaf exclusions:",repeats())
    print("two-disk directional tests:",matched())
    print("active constraints (profiles, ties):",support())
    print("outgoing pairs and strict-projection boundaries:",spare())
    print("local sums, weighted sums, arithmetic equalities:",charges())
    print("Finite rational diagnostics only: PASS")
