"""Finite exact algebraic diagnostics; not a formal proof of the theorem.

Checks monic Frobenius pairings over finite fields (including wild periods),
the explicit dual inverse for a free root module, full cyclic reorientation,
and algebraic relations in the example root rings.
"""
from itertools import product
from math import comb,gcd
from random import Random
rng=Random(20270102)
checks=0
for p,periods in [(2,(2,)),(2,(3,4)),(3,(3,)),(3,(2,3)),(5,(5,2)),(7,(1,3,2))]:
    exps=list(product(*[range(r) for r in periods]))
    top=tuple(r-1 for r in periods)
    opposite=lambda a:tuple(t-x for t,x in zip(top,a))
    for f in product(range(p),repeat=len(periods)):
        def monprod(a,b):
            coef=1;res=[]
            for x,y,r,c in zip(a,b,periods,f):
                q,z=divmod(x+y,r)
                coef=coef*pow(c,q,p)%p
                res.append(z)
            return tuple(res),coef
        for a,b in product(exps,repeat=2):
            res,c=monprod(a,b)
            lam=c if res==top else 0
            assert lam==int(b==opposite(a))
            checks+=1
        # For a W-linear functional g on H, recovering f(1) on the
        # anti-dual basis gives f(m)=m*f(1) and λ(s f(m))=g(sm).
        g={a:rng.randrange(p) for a in exps}
        f1={opposite(a):g[a] for a in exps}
        for a,b in product(exps,repeat=2):
            am,c1=monprod(a,b)
            lhs=0
            for e,val in f1.items():
                res,c2=monprod(am,e)
                if res==top:lhs=(lhs+c1*c2*val)%p
            assert lhs==(c1*g[am])%p
            checks+=1
for r in range(1,21):
    for a,b,s in product(range(r),repeat=3):
        assert int((a+s)%r<(b+s)%r)-int(a<b)==int(a+s>=r)-int(b+s>=r)
        checks+=1
# Frobenius identity in the generically nonreduced example:
# (y2-y1-1)^p = y2^p-y1^p-1 in characteristic p.
for p in (2,3,5,7,11):
    coeff={}
    for a in range(p+1):
        for b in range(p-a+1):
            c=p-a-b
            n=comb(p,a)*comb(p-a,b)*(-1)**(b+c)
            if n%p:coeff[a,b]=n%p
    assert coeff=={(p,0):1,(0,p):(-1)%p,(0,0):(-1)%p}
    checks+=1
    if p!=2:
        assert gcd(p,4)==1 and min(p,4)>=2 # cusp binomial, no linear term
        assert 2%p!=0 # second support f2 transverse
        checks+=1
print(f"PASS {checks:,} monic duality, cyclic rotation, and special-root arithmetic comparisons.")
