"""Exact finite diagnostics of refined monomial normal form and full labels.
These are finite checks, not proofs of the K-theory, descent or Morita theorem.
"""
from itertools import product,combinations
from collections import Counter
checks=0
for l in range(1,10):
    # Monomial matrix entries are (column, exponent of v).
    w=[((u-1)%l,int(u==0)) for u in range(l)]
    cur=[(u,0) for u in range(l)]
    for j in range(0,8*l):
        q,s=divmod(j,l)
        assert cur==[((u-s)%l,q+int(u<s)) for u in range(l)]
        for u,(v,power) in enumerate(cur):
            assert (p:=power-q)==int(u<v)
            checks+=1
        cur=[(w[v][0],power+w[v][1]) for v,power in cur]
    for e in range(2,8):
        r=e*l
        for a,b,u,v in product(range(e),range(e),range(l),range(l)):
            assert int(a<b)+int(a==b)*int(u<v)==int(a*l+u<b*l+v)
            checks+=1
        for j,rot,g in product(range(r),range(r),range(e)):
            assert ((j+rot)%r+l*g)%r==((j+l*g)%r+rot)%r
            checks+=1
# Explicit full-orbit projection counts and omitted base label enumeration.
for p in (2,3,5):
    P=list(product(range(p),repeat=3))
    G=list((g,g,g) for g in range(p))
    def orbit(a): return tuple((x-a[0])%p for x in a)
    O=sorted(set(map(orbit,P)))
    levels=(2,3,2)
    U=list(product(*[range(l) for l in levels]))
    for I in [(0,), (1,), (2,), (0,1), (0,2), (1,2), (0,1,2)]:
        def proj(a): return tuple(a[i] for i in I)
        def activeorbit(a): return tuple((x-a[0])%p for x in a)
        # Virtual inertial reduced rank b and signed component ranks.
        for b in (1,2,3):
            c={(u,o):((sum(u)+sum(o))%5)-2 for u in U for o in O}
            actual=Counter()
            for u,a in product(U,P):
                actual[proj(u),proj(a)]+=b*c[u,orbit(a)]
            for u0,a0 in product(list(product(*[range(levels[i]) for i in I])),
                                 list(product(range(p),repeat=len(I)))):
                wanted=b*sum(c[u,o] for u,o in c
                    if proj(u)==u0 and activeorbit(proj(o))==activeorbit(a0))
                assert actual[u0,a0]==wanted
                checks+=1
print(f"PASS {checks:,} refined monomial, full-level order/carry and base-orbit rank comparisons.")
