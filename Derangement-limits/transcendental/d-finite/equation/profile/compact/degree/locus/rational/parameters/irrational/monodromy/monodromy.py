"""Paired Frobenius cycles on the 756 ordered generic collisions."""
from collections import Counter
from hashlib import sha256
from math import prod
from pathlib import Path
import sys
from flint import fmpz, nmod_poly as F

if not __debug__:raise RuntimeError("Enable assertions")
P=1000000009
X=F([0,1],P)
assert fmpz(P).is_prime()

def interpolate(values):
    # Newton forward differences on 1,...,757
    v=[int(y) for y in values]
    s=0*X
    basis=X**0
    for k in range(len(v)):
        s+=v[0]*basis
        basis=basis*(X-(k+1))*pow(k+1,-1,P)
        v=[(y-x)%P for x,y in zip(v,v[1:])]
    return s

def check_irreducible(f):
    n=f.degree()
    y=X.pow_mod(P**n,f)
    assert y==X%f
    for d in range(2,n+1):
        if n%d==0 and fmpz(d).is_prime():
            assert f.gcd(X.pow_mod(P**(n//d),f)-X)==1

def fiber(t):
    R=[F([0]*j+[int(h(t-j)) for h in Q],P) for j in range(3)]
    a,b,c=R
    a=a+c
    assert a.degree()==29 and a.gcd(b)==a.gcd(c)==1
    def node(x):
        d=a(x)
        f,r=divmod(d*b-b(x)*a,X-x)
        g,s=divmod(d*c-c(x)*a,X-x)
        assert d and not r and not s and f.degree()==g.degree()==28
        return int(f.resultant(g)/d**28)
    D=interpolate([node(i) for i in range(1,758)])
    assert D.degree()==756 and D[0] and a.gcd(D)==1
    assert D.gcd(D.derivative())==1
    assert D.gcd(a*b.derivative()-b*a.derivative()).gcd(a*c.derivative()-c*a.derivative())==1
    assert all(int(D(i))==node(i) for i in (943,1234,2160))
    k,fac=D.factor()
    assert k*prod(f**m for f,m in fac)==D and all(m==1 for _,m in fac)
    factors=[f for f,_ in fac]
    for f in factors:check_irreducible(f)
    print("t",t,"degree pattern",sorted(f.degree() for f in factors))
    print("  D ascending residues",sha256(repr(list(map(int,D))).encode()).hexdigest())
    return factors,R

def pairs(factors,R):
    # A single orbit of even length must exchange partners halfway;
    # a duplicated orbit length requires a direct test.
    counts=Counter(f.degree() for f in factors)
    swaps=[]
    regular=Counter()
    for f in factors:
        n=f.degree()
        if n%2:
            regular[n]+=1
            continue
        if counts[n]==1:
            swaps.append(n//2)
            continue
        assert n in (2,8)
        y=X.pow_mod(P**(n//2),f)
        def subst(r):
            h=0*X
            for u in reversed(r):h=(h*y+u)%f
            return h
        a,b,c=R
        a=a+c
        # At duplicated even lengths the halfway point is NOT the partner.
        assert (subst(a)*b-subst(b)*a)%f or (subst(a)*c-subst(c)*a)%f
        regular[n]+=1
    assert all(v%2==0 for v in regular.values())
    even=sorted(n for n,m in regular.items() for j in range(m//2))
    assert sum(even)+sum(swaps)==378
    print("  untwisted",even,"twisted",sorted(swaps),
          "signs",(-1)**(len(even)+len(swaps)),(-1)**len(factors))
    return even,sorted(swaps)

if __name__=='__main__':
    raw=Path(sys.argv[1]).read_bytes()
    assert sha256(raw).hexdigest()=="4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688"
    Q=[F([int(x)%P for x in line.split(b',')],P) for line in raw.splitlines()]
    S=set(range(1,379))
    for t in range(100,104):
        factors,R=fiber(t)
        if t<=102:
            bits=1
            for f in factors:bits|=bits<<f.degree()
            S={d for d in S if bits>>d&1}
            print("  common proper subset sizes",sorted(S))
        if t!=102:
            assert pairs(factors,R)=={
                100:([2,7,97],[272]),
                101:([8,101],[269]),
                103:([2,23,37,87,193],[9,27]),
            }[t]
    assert not S and fmpz(193).is_prime()
