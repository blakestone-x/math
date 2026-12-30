"""Finite diagnostic for the prime-field cyclic-covering zero threshold.
Each irreducible factor of X^n-1 gives a simple cyclic component. A
linear functional nonzero on all powers of X certifies that this
component cannot cover; a rank-two factor with projective orbit size
p+1 certifies that it does cover. No floating point arithmetic.
"""
from math import gcd
from random import Random
from sympy import Poly, symbols, factor_list, primerange
import warnings

warnings.filterwarnings("ignore", category=Warning)
X=symbols("X")
rng=Random(20261230)

def powers(f,p,n):
    d=f.degree()
    coeff=[int(f.nth(i))%p for i in range(d)]
    v=[1]+[0]*(d-1)
    out=[]
    for j in range(n):
        out.append(tuple(v))
        lead=v[-1]
        v=[(-lead*coeff[0])%p]+[(v[i-1]-lead*coeff[i])%p for i in range(1,d)]
    assert v==[1]+[0]*(d-1)
    return out

def projective(v,p):
    inv=pow(next(x for x in v if x),-1,p)
    return tuple(x*inv%p for x in v)

def witness(points,p):
    d=len(points[0])
    for j in range(100000):
        v=tuple(rng.randrange(p) for _ in range(d))
        if any(v) and all(sum(a*b for a,b in zip(v,w))%p for w in points):
            return j+1,v
    return None

trials=0
factors=0
positive=0
for p in primerange(3,38):
    cases=0; local=0
    for n in range(1,2*(p+1)+1):
        # Positive exactly at the sharp boundary if p == 3 mod 4.
        predicted=(n==2*(p+1) and p%4==3)
        # Remove characteristic multiplicity, as in simple quotient proof.
        m=n
        while m%p==0:m//=p
        fs=factor_list(Poly(X**m-1,X,modulus=p))[1]
        cover=False
        for f,e in fs:
            assert f.is_irreducible and e==1
            points=powers(f,p,m)
            d=f.degree()
            # All projective points in a 2D component.
            if d==2 and len(set(projective(v,p) for v in points))==p+1:
                cover=True; positive+=1
            else:
                w=witness(points,p)
                assert w is not None,(p,n,f)
                trials+=w[0]
                assert all(sum(a*b for a,b in zip(w[1],v))%p for v in points)
                local+=1
            factors+=1
        assert cover==predicted,(p,n)
        cases+=1
    print(p,cases,local,flush=True)
print("PASS",factors,"irreducible factors;",positive,"rank-two cover factors;",trials,"tested witness vectors")
