#!/usr/bin/env python3
"""Exact finite checks, using integer coordinate models and rational cosine data."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd

def rank(rows):
    pivots = {}
    for row in rows:
        while any(row):
            i = next(i for i, x in enumerate(row) if x)
            if i not in pivots:
                pivots[i] = row
                break
            p = pivots[i]
            a, b = row[i], p[i]
            h = gcd(a,b)
            row = tuple((b//h)*x - (a//h)*y for x,y in zip(row,p))
    return len(pivots)

def plus(x,y):
    return tuple(a+b for a,b in zip(x,y))

def minus(x,y):
    return tuple(a-b for a,b in zip(x,y))

def square(u,tri):
    a,b = u
    return a*a+b*b+(a*b if tri else 0)

def dot2(u,v,tri):
    return square(plus(u,v),tri)-square(u,tri)-square(v,tri)

def primes(d):
    return {p for p in range(2,d+1)
            if d%p == 0 and all(p%k for k in range(2,p))}

def analyze(P,tri,counts):
    def L(x,y):
        return square(minus(x,y),tri)
    labels = sorted(set(L(x,y) for x,y in combinations(P,2)))
    r = len(labels)-1  # all positive labels are integers
    # Enumerate each direct motion with >=2 matches once. Specify rotation
    # by twice cosine and by the sign of the determinant, then the image of 0.
    segments = defaultdict(list)
    for x,y in product(P,P):
        if x!=y:
            segments[L(x,y)].append((x,y))
    motions = {}
    for t,pairs in segments.items():
        for (x,y),(X,Y) in product(pairs,pairs):
            u,v=minus(y,x),minus(Y,X)
            q = F(dot2(u,v,tri),t)
            det = u[0]*v[1]-u[1]*v[0]
            h = F(det,t)
            # Multiplication in basis 1,i or 1,exp(i*pi/3):
            # unit multiplier = (q-h)/2 + h*exp(i*pi/3) or q/2+h*i.
            a=(q-(h if tri else 0))/2
            def rot(z):
                s,b=z
                return (a*s-h*b,h*s+a*b+(h*b if tri else 0))
            shift=minus(X,rot(x))
            tag=(q,h,shift)
            if q==2 and shift==(0,0):
                continue
            if tag not in motions:
                assert rot(u)==v
                G={z:plus(rot(z),shift) for z in P}
                motions[tag]={z:w for z,w in G.items() if w in P}
            assert motions[tag][x]==X and motions[tag][y]==Y
    T=set()
    rows=[]
    byprime=defaultdict(dict)
    for (q,_,_),G in motions.items():
        for x,y in combinations(G,2):
            t,u,s,j,k=L(x,G[x]),L(y,G[y]),L(x,y),L(x,G[y]),L(y,G[x])
            row=Counter()
            for z,c in ((t,1),(u,1),(s,q),(j,-1),(k,-1)):
                if z:
                    row[z]+=int(c*q.denominator)
            row={z:c for z,c in row.items() if c}
            assert sum(z*c for z,c in row.items())==0
            T.update(row)
            v=tuple(row.get(z,0) for z in labels)
            rows.append(v)
            for p in primes(q.denominator):
                assert row[s]%p
                byprime[p][s]=v
    assert len(T)<=5*r and rank(rows)<=r
    for p,M in byprime.items():
        assert len(M)<=r and rank(M.values())==len(M)
        counts['prime_pools']+=1
    for (q,h,shift),G in motions.items():
        m=len(G)
        fixed={x for x in G if x==G[x]}
        assert len(fixed)<=1
        X=set(G)-fixed
        Z={x for x in X if L(x,G[x]) not in T}
        K=len(T)
        internal={L(x,y) for x,y in combinations(G,2)}
        if q.denominator>1:
            assert internal<=T and len(internal)<=r
            counts['nonintegral']+=1
        else:
            counts['q='+str(q)]+=1
        if q==2:
            assert internal<=T
        if q==-2 and m>=3:
            assert internal<=T
        if q==-1:
            assert len({L(x,G[x]) for x in Z})<=1
            assert len(internal-T)<=1
        if q==0:
            assert len(Z)<=2
            good=set(G)-Z
            assert {L(x,G[y]) for x,y in product(good,good)}<=T|{0}
            assert len(good)<=2*K*K+2
        if q==1:
            # Check bipartiteness independently of directions.
            col={}
            for start in X:
                if start in col:
                    continue
                col[start]=0
                todo=[start]
                while todo:
                    i=todo.pop()
                    for j in X:
                        if j!=i and L(i,j) not in T:
                            if j not in col:
                                col[j]=1-col[i]
                                todo.append(j)
                            assert col[i]!=col[j]
        if r==0:
            assert m<={-2:2,-1:3,0:2,1:2}.get(q,1)
        assert m<=2*(K+1)**2+1
        counts['center_in_P']+=bool(fixed)
        counts['overlapping']+=bool(set(G)&set(G.values()))
        counts['motions']+=1
    counts['sets']+=1

def main():
    assert __debug__
    counts=Counter()
    for tri in [False,True]:
        G=list(product(range(3),range(2)))
        for n in range(2,len(G)+1):
            for P in combinations(G,n):
                analyze(P,tri,counts)
    for tri,P in [(False,list(product(range(3),repeat=2))),
                  (True,[(0,0),(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]),
                  (False,[(0,0),(5,0),(3,4),(4,3),(-3,4),(0,5),(5,5),
                          (13,0),(5,12),(12,5)])]:
        analyze(P,tri,counts)
    # Quarter-turn extremizer: b transcendental, a^2=1-2b-b^2.
    # Coefficients relative to 1,b,a of t_x,t_y,s, in that order.
    assert rank([(2,0,0),(2,-4,0),(2,-2,-2)])==3
    for key in ['prime_pools','nonintegral','center_in_P','overlapping',
                'q=-2','q=-1','q=0','q=1','q=2']:
        assert counts[key]>0
    for k in sorted(counts):
        print(k,counts[k])
    print('PASS')
if __name__=='__main__':
    main()
