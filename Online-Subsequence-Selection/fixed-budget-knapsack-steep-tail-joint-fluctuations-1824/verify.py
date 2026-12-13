"""Finite exact diagnostics for the two-normal and conditional rounding arguments.

Run python3 -IB verify.py. No input or dependencies besides standard Python.
Finite toy laws are not asserted to satisfy the asymptotic steep-tail hypotheses.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import product, permutations
from math import floor, ceil

support=(F(1,4),F(1),F(3,2))
Y=lambda t: t if t<=1 else F(0)
a=sum(map(Y,support))/3
var=sum((Y(t)-a)**2 for t in support)/3
nu=var/a

def rank(n):
    # Rank permutation uniform conditional on every original unordered list.
    # Fresh sorted list has the exact weights of its multiset.
    bags=Counter(tuple(sorted(w)) for w in product(support,repeat=n))
    rp=list(permutations(range(n)))
    order=3**n
    second=[[F(0)]*n for _ in range(n)]
    total=cost=0
    for b,nb in bags.items():
        old=Counter(); new=Counter()
        for c,nc in bags.items():
            mism=sum(abs(Y(x)-Y(y)) for x,y in zip(b,c))
            # Check the integral-of-prefix-differences argument including
            # the jump at 1. The indicator is 1_{t<x<=1}.
            actual=upper=0
            pref=lambda b,t:sum(x<=t for x in b)
            for l,r in ((0,F(1,4)),(F(1,4),1)):
                actual+=(r-l)*sum((l<x<=1)!=(l<y<=1) for x,y in zip(b,c))
                upper+=(r-l)*(abs(pref(b,1)-pref(c,1))+abs(pref(b,l)-pref(c,l)))
            assert mism==actual<=upper
            for p in rp:
                w=tuple(b[i] for i in p)
                v=tuple(c[i] for i in p)
                old[w]+=nc
                new[v]+=nc
                weight=nb*nc
                delta=[Y(x)-Y(y) for x,y in zip(w,v)]
                total+=weight
                cost+=weight*mism
                for i,x in enumerate(delta):
                    for j,y in enumerate(delta):
                        second[i][j]+=weight*x*y
        assert len(old)==nb and set(old.values())=={order*len(rp)//nb}
        assert len(new)==order and set(new.values())=={len(rp)}
    assert total==order**2*len(rp)
    assert sum(map(sum,second))==2*n*var*total
    assert all(second[i][j]==second[0][int(i!=j)] for i,j in product(range(n),repeat=2))
    print("rank n",n,"bags",len(bags),"weighted assignments",total,
          "L1",cost/total,"diag",second[0][0]/total,"offdiag",second[0][1]/total)

def energy(n):
    tests=0
    for k0 in range(1,n):
        J=range(k0+1,n+1)
        K={(j,k):F(min(j,k)-1-k0,(j-1)*(k-1)) for j in J for k in J}
        tr=sum(K[j,j] for j in J)
        tr2=sum(v*v for v in K.values())
        assert tr==sum(F(r-k0,r*r) for r in range(k0,n))
        assert tr2==sum((2-int(i==j))*F((i-k0)**2,(i*j)**2)
                        for j in range(k0,n) for i in range(k0,j+1))
        assert all(0<=v<=F(1,max(j,k)-1) for (j,k),v in K.items())
        mean=0
        for w in product(support,repeat=n):
            eta={j:a-Y(w[j-1]) for j in J}
            d=u=0
            for j in reversed(J):
                u+=a*d**2
                d+=eta[j]/(a*(j-1))
            bilinear=sum(v*eta[j]*eta[k]/a for (j,k),v in K.items())
            assert u==bilinear
            mean+=u
            tests+=1
        assert mean==3**n*nu*tr
    print("energy n",n,"exact path/kernel and mean tests",tests)

def wass(A,B):
    # Equal-weight integer samples, sorted primal coupling vs CDF formula.
    lo=min(min(A),min(B)); hi=max(max(A),max(B))
    assert len(A)==len(B)
    w=sum(abs(x-y) for x,y in zip(sorted(A),sorted(B)))
    c=sum(abs(sum(x<=j for x in A)-sum(y<=j for y in B)) for j in range(lo,hi))
    tv=sum(abs(A.count(j)-B.count(j)) for j in range(lo,hi+1))
    assert w==c and tv<=2*w
    return F(w,len(A))

def rounding(m):
    t=[F(2*i+1,2*m) for i in range(m)] # midpoint integration exact for these y
    ys=[F(i,m) for i in range(-2*m,2*m+1)]
    for y in ys:
        r=[ceil(y-s) for s in t]
        assert sum(r)==m*y and sum(map(abs,r))==m*abs(y)
        assert sorted(r)==sorted(floor(y+s) for s in t)
        for x in ys:
            assert floor(x)-floor(x-y)==ceil(y-(x-floor(x)))
            assert sum(abs(floor(x+s)-floor(y+s)) for s in t)==m*abs(x-y)
    for j in range(m+1):
        y=F(j,m); mix=[ceil(y-s) for s in t]
        assert sum(wass([x]*m,mix) for x in mix)==2*m*y*(1-y)
    clouds=[]
    for j in range(m):
        vals=[F(j-2,m),F(j+1,m),F(j+3,m),F(j+8,m)]
        groups=[[ceil(y-s) for y in vals] for s in t]
        mix=sum(groups,[])
        gaps=[wass(group*m,mix) for group in groups]
        assert sum(abs(x-y) for x,y in zip(gaps,gaps[1:]))<=1
        clouds.append(sum(gaps)/m)
    print("rounding denominator",m,"ordered pairs",len(ys)**2,"phase W1 profiles",len(clouds))

rank(4)
for n in (3,4,5,6): energy(n)
for m in (5,8,13): rounding(m)
