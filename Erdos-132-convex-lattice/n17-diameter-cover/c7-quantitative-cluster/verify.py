"""Exact anchor reconstructions in Q(sqrt(5)) and integer cluster caps."""
from itertools import product
import sympy as s
R=s.sqrt(5)
L=(3-R)/2

def red(x):
    return s.expand(s.radsimp(x))

def sign(x):
    x=red(x)
    b=x.coeff(R); a=x-b*R
    assert a.is_Rational and b.is_Rational,(a,b)
    z=lambda v:(v>0)==True
    if not a: return int(z(b))-int(z(-b))
    if not b: return int(z(a))-int(z(-a))
    if z(a)==z(b):return 1 if z(a) else -1
    d=a*a-5*b*b
    assert d
    return 1 if z(a)==z(d) else -1

def absorb(x):return x if sign(x)>=0 else -x

def anchors(kind):
    G=s.Matrix([[1,s.Rational(1,2)],[s.Rational(1,2),1]]) if kind==3 else s.Matrix([[1,L/2],[L/2,L]])
    C=[0,1] if kind==3 else [0,L,1]
    inv=G.inv().applyfunc(red)
    assert sign(9-sum(absorb(v) for v in inv))>=0
    X=[s.zeros(2,1),s.Matrix([1,0]),s.Matrix([0,1])]
    if kind==5:X += [s.Matrix([(R-1)/2,(1-R)/2]),s.Matrix([(R-1)/2,1])]
    def norm(y):return red((y.T*G*y)[0])
    def project(r):
        return (inv*s.Matrix([(G[j,j]+r[0]-r[j+1])/2 for j in range(2)])).applyfunc(red)
    seen=set()
    rejected=0
    gap=s.Rational(1,3) if kind==3 else 1-2*R/5
    assert sign(gap-s.Rational(1,10))>0
    for r in product(C,repeat=3):
        y=project(r)
        D=[norm(y-a) for a in X]
        if any(sign(absorb(a-b)-gap)>=0 for a,b in zip(D,r)) or any(all(sign(absorb(a-b)-gap)>=0 for b in C) for a in D[3:]):
            rejected+=1
        else:
            assert D[:3]==list(r) and all(a in C for a in D)
            idx=[i for i,v in enumerate(D) if not v]
            assert len(idx)==1 and idx[0] not in seen
            seen.add(idx[0])
    assert seen==set(range(kind))
    print(kind,"anchors:",len(C)**3,"tuples;",rejected,"rejected; certified gap",gap)

def cap(k,q,m):
    return max((sum(n*(n-1)//2 for n in ns) for ns in product(range(1,m+1),repeat=k) if sum(ns)==17),default=None)

anchors(3);anchors(5)
for k in (3,5):
    qs=range(1,6)
    for q in qs:
        upper=cap(k,q,2*q+1 if q<=4 else 12)
        assert upper is None or upper<18*q
        print(k,"anchors;",q,"short levels;",'fewer than 17 points' if upper is None else f'{upper} < {18*q} within-cluster pairs')
