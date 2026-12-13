"""Finite exact checks, not a proof of the asymptotic inequalities."""
from fractions import Fraction as F
from itertools import combinations, product
from collections import defaultdict,Counter
from math import gcd
from random import Random

def sub(p,q): return (p[0]-q[0],p[1]-q[1])
def dot(p,q): return p[0]*q[0]+p[1]*q[1]
def det(p,q): return p[0]*q[1]-p[1]*q[0]
def n(p): return dot(p,p)
def dist(p,q): return n(sub(p,q))
def sig(T): return tuple(dist(p,q) for p,q in combinations(T,2))
def prof(x,T): return tuple(dist(x,p) for p in T)
def energies(X,Ts):
    all_counts=Counter()
    class_counts=Counter()
    for T in Ts:
        assert det(sub(T[1],T[0]),sub(T[2],T[0]))
        code=sig(T)
        used=set()
        for x in X:
            p=prof(x,T)
            assert p not in used
            used.add(p)
            all_counts[p]+=1
            class_counts[code,p]+=1
    return tuple(sum(x*x for x in C.values()) for C in (all_counts,class_counts))

def examples():
    for m in range(1,33):
        X=[(i,0) for i in range(m)]
        Ts=[((i,1),(i+1,b),(i+3,c))
            for i,b,c in product(range(m),(-2,2),(-7,7))]
        E,Ec=energies(X,Ts)
        assert E==4*Ec and 3*Ec==4*(2*m**3+m)
    # Common regular square, exact integral coordinates.
    for q in range(2,17):
        lists=[[(r,0),(0,r),(-r,0),(0,-r)] for r in range(1,q+1)]
        X=sum(lists,[])
        Ts=[tuple((S+S)[i:i+3]) for S in lists for i in range(4)]
        E,Ec=energies(X,Ts)
        assert Ec==q*q*4**3 and q*E==(2*q-1)*Ec
    print('line and square energy fixtures:',32,15)

def residual(T,U):
    # Numerator of y=Kx+t, denominator 2 det. Test all polynomials
    # by comparing coefficients obtained on an interpolation grid.
    a,b,c=T
    x,y,z=U
    L,M=sub(y,x),sub(z,x)
    J=2*det(L,M)
    def value(p):
        l=2*dot(sub(b,a),p)+n(y)-n(x)-n(b)+n(a)
        r=2*dot(sub(c,a),p)+n(z)-n(x)-n(c)+n(a)
        w=l*M[1]-r*L[1],r*L[0]-l*M[0]
        d=tuple(J*J*dist(p,i)-dist(w,(J*j[0],J*j[1])) for i,j in zip(T,U))
        assert d[0]==d[1]==d[2]
        return d[0]
    P=tuple(value(x) for x in ((0,0),(1,0),(0,1),(2,0),(0,2),(1,1)))
    g=gcd(*P)
    if g:
        if next(v for v in P if v)<0:g=-g
        return tuple(k//g for k in P)
    return None

def uniqueness():
    G=list(product(range(-2,3),repeat=2))
    pool=[t for t in combinations(G,3) if det(sub(t[1],t[0]),sub(t[2],t[0]))]
    Ts=Random(2132).sample(pool,96)
    Ts += [tuple(reversed(T)) for T in Ts[:12]]
    mapping=collisions=zeros=0
    for T in Ts:
        seen={}
        shapes=defaultdict(set)
        for U in Ts:
            Q=residual(T,U)
            assert bool(Q)==(sig(T)!=sig(U))
            if Q:
                if Q in seen:
                    assert seen[Q]==sig(U)
                    collisions+=1
                seen[Q]=sig(U)
            else: zeros+=1
            for x in G:
                sc=sig(U)
                shape=tuple(F(s,sc[0]) for s in sc)
                shapes[shape,prof(x,U)].add(sc)
        assert max(map(len,shapes.values()))<=2
        mapping+=len(seen)
    print('source-locus keys, repeated keys, zero residuals:',mapping,collisions,zeros)

def scalar():
    h=F('.666')
    n0=10**8
    assert F(2,3)*n0-4>h*n0
    assert 24/(1000*h)+32/(h*h*n0)<F('.04')
    b=3*F('.96')**4*(2*h)**3/512
    assert b>2*F('.0047')
    assert (b-2*F('.0047'))**2*h*n0>18**2
    assert (F('.0047')*h-F('.001'))*n0/2-1>F('.001')*n0
    print('inverse energy ratio lower:',b)

if __name__=='__main__':
    examples()
    uniqueness()
    scalar()
