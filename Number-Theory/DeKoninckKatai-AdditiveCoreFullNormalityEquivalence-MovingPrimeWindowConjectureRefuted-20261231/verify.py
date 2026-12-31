from itertools import product
from fractions import Fraction as F
from math import prod, log
from collections import Counter

# Enumerate each complete period, compare with independent local CRT convolution.
checks=0
for ps in [(3,5),(5,7),(5,7,11),(7,11)]:
    period=prod(ps)
    for hs in [(0,), (0,1), (0,2,4)]:
        if min(ps)<=max(hs): continue
        for q in (2,3,4):
            direct=Counter(tuple(sum((n+h)%p==0 for p in ps)%q for h in hs) for n in range(period))
            theory={tuple(0 for h in hs):F(1)}
            for p in ps:
                loc=[(tuple(0 for h in hs),F(p-len(hs),p))]
                loc += [(tuple(int(i==j) for j in range(len(hs))),F(1,p)) for i in range(len(hs))]
                nxt=Counter()
                for x,w in theory.items():
                    for y,v in loc: nxt[tuple((a+b)%q for a,b in zip(x,y))]+=w*v
                theory=nxt
            assert all(F(direct[x],period)==theory.get(x,0) for x in product(range(q),repeat=len(hs)))
            checks+=1
print('Complete-period CRT moving-window digit laws:', checks)

# Test the local capped correction by two independent constructions.
def val(n,p,E):
    for e in range(E):
        if n%p: return e
        n//=p
    return E
checks=0
for ps,E in [((2,3),3),((2,5),2),((3,5),2)]:
    M=prod(p**E for p in ps)
    for forms in [((1,0),(1,1)),((2,1),(3,2)),((3,0),(6,3))]:
        for q in (2,3,4):
            def local(p,n):
                return tuple((1-val(a*n+b,p,E))%q if (a*n+b)%p==0 else 0 for a,b in forms)
            D=Counter(tuple(sum(local(p,n)[j] for p in ps)%q for j in range(len(forms))) for n in range(M))
            theory={tuple(0 for _ in forms):F(1)}
            for p in ps:
                localhist=Counter(local(p,n) for n in range(p**E)); nxt=Counter()
                for x,w in theory.items():
                    for y,v in localhist.items(): nxt[tuple((a+b)%q for a,b in zip(x,y))]+=w*F(v,p**E)
                theory=nxt
            assert all(F(D[x],M)==theory.get(x,0) for x in product(range(q),repeat=len(forms)))
            checks+=1
print('Capped omega-minus-Omega correction CRT laws:', checks)
# Harmonic prime mass counterexample uses analytic asymptotic, this is a parameter diagnostic.
for t in (2,10,100,1000,10000,10**6,10**12):
    a=t**(1/3); b=(t*(1+log(t)))**(1/3)
    assert b>=a and b<t
    assert (1+1/(1+log(t)))/(3*t)<1
print('Thin-window endpoint monotonicity diagnostics: 7')
print('PASS')
