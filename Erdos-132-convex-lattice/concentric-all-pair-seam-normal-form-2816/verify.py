"""Exact embedded controls; no numerical search is needed to verify them."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter

def add(a,b):
    return tuple(x+y for x,y in zip(a,b))

def scale(k,a):
    return tuple(k*x for x in a)

def sq(a,b):
    return sum((x-y)**2 for x,y in zip(a,b))

for den,delta,count in [(10,500,5),(11,500,6),(12,1000,8),(13,2000,6)]:
    t=F(2 if den==13 else 1,den)
    c,s=(1-t*t)/(1+t*t),2*t/(1+t*t)
    v=c-F(1,delta)
    q=2*(c-v)/((c-v)**2+s*s)
    D=1+v*q
    C,U=s*s-c*c,2*c*s
    ell=2*D*s
    X=[(F(0),F(0))]
    e=(D,F(0))
    for _ in range(count-1):
        X.append(add(X[-1],e))
        e=(e[0]*C-e[1]*U,e[0]*U+e[1]*C)
    Y=[]
    for i in range(1,count-1):
        b=add(add(X[i-1],X[i+1]),scale(-2,X[i]))
        Y.append(add(X[i],scale(q/(2*D*c),b)))
    points=X+Y
    ds={(i,j):sq(points[i],points[j]) for i,j in combinations(range(len(points)),2)}
    assert len(set(points))==len(points) and 1<D<=F(7,6)
    edges={(i,i+1) for i in range(count-1)}
    assert {p for p,a in ds.items() if a==D*D}==edges
    assert max(a for p,a in ds.items() if p not in edges)==1
    assert min(ds.values())==q*q
    for i,y in enumerate(Y,1):
        assert sq(X[i-1],y)==sq(X[i+1],y)==1
        assert sq(X[i],y)==q*q
        assert sq(X[i-1],X[i+1])==ell*ell
    lam=(1-q*q)/(D*D)
    T=[F(1),C]
    for _ in range(2,count):
        T.append(2*C*T[-1]-T[-2])
    for i,j in combinations(range(count),2):
        assert sq(X[i],X[j])==D*D*(1-T[j-i])/(1-C)
    for i,j in combinations(range(len(Y)),2):
        assert sq(Y[i],Y[j])==lam*lam*D*D*(1-T[j-i])/(1-C)
    assert ell*ell>=D*(D-1) and ell<F(2,3)
    # Since w² < 4σ²/3, the following confirms the last strict inequality.
    assert (lam*ell)**2>F(8,3)*(D-1)**2
    m=len(Y)
    Fjs=[D*D*(1-v)/(1-C) for v in T]
    for i,y in enumerate(Y,1):
        for j,x in enumerate(X):
            assert sq(x,y)==q*q+lam*Fjs[abs(i-j)]
    expected=Counter()
    for h in range(1,m+2):
        expected[Fjs[h]]+=m+2-h
    for h in range(1,m):
        expected[lam*lam*Fjs[h]]+=m-h
    expected[q*q]+=m
    for h in range(1,m+1):
        expected[q*q+lam*Fjs[h]]+=2*min(m,m+1-h)
    assert expected==Counter(ds.values())
    assert q*q<(lam*ell)**2<q*q+lam*ell**2<ell**2<1<D*D
    print("extended vertices",count,"selected",m,"exact pairs",sum(expected.values()),"mixed formula and weighted labels pass")
