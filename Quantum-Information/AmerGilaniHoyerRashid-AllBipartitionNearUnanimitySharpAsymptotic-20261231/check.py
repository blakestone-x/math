from fractions import Fraction as F
from math import comb
from collections import defaultdict
import random

def C(n,k): return comb(n,k) if 0<=k<=n else 0
def hyper(n,k,m,a):
    return F(C(k,a)*C(n-k,m-a),C(n,m))

def check(n,z,k):
    d=z-1; l=n-k; eta=F(z,n); mu=k*eta
    R=[2**i for i in range(n.bit_length()) if z<=2*2**i and 4*2**i<=n]
    H=({d,d+2}|{v for r in R for v in (d+r,d+r+1)})-{z}
    weights={m:100*eta for m in H}
    weights[z]=1-100*eta*len(H)
    mass=defaultdict(F)
    if mu<=F(1,4):
        r=next(r for r in R if F(1,8)<=F(k*r,n)<=F(1,4))
        for m,a,bound in [(d,0,F(4,3)),(z,1,1/eta),(d+r,0,F(2)),(z+r,1,F(24))]:
            rho=1/hyper(n,k,m,a)
            assert rho<=bound
            mass[m,a]+=rho
    else:
        ok=lambda a: 0<=a<=k and 0<=d-a<=l and a<=2*mu
        G=sum(hyper(n,k,d,a) for a in range(min(d,k)+1) if ok(a))
        assert G>=F(1,2)
        for a in range(min(d,k)+1):
            if not ok(a): continue
            D=1/G
            X=F(n-d,z)*F(a+1,k-a)/G
            Y=F(n-d,z)*F(z-a,l-d+a)/G
            Z=F((n-d)*(n-d-1),z*(z+1))*F((a+1)*(z+1-(a+1)),(k-a)*(l-d+a))/G
            assert D<=2 and X<=24 and Y<=8 and Z<=96
            mass[d,a]+=D;mass[z,a+1]+=X;mass[z,a]+=Y;mass[d+2,a+1]+=Z
        assert all(v<=32 for (m,a),v in mass.items() if m==z)
    assert all(m==z or m in H for m,a in mass)
    if weights[z]>0:
        q=eta*weights[z]
        assert all(q*v<=weights[m] for (m,a),v in mass.items())
    return mu<=F(1,4),weights[z]>0

rng=random.Random(51145)
small=large=nontrivial=0
for n in [32,64,100,128,256,1024,4096,10**5,10**6]:
    for z in sorted(set([1,min(2,n//32),min(5,n//32),min(32,n//32)])):
        ks=set([1,2,n//2,max(1,n//(4*z)),min(n//2,n//(4*z)+1)])
        ks.update(rng.randint(1,n//2) for _ in range(20))
        for k in ks:
            regime,positive=check(n,z,k)
            small+=regime;large+=not regime;nontrivial+=positive
print(f'{small} small-count and {large} large-count exact corner checks PASS')
print(f'{nontrivial} positive hard-law cases: aggregate pointwise domination PASS')
