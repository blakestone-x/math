from math import gcd
from fractions import Fraction
def orbits(e,b,indices):
    unseen=set(indices)
    while unseen:
        j=min(unseen); o=[j]; x=b*j%e
        while x!=j:
            assert x in unseen and x not in o
            o.append(x); x=x*b%e
        unseen.difference_update(o)
        yield tuple(sorted(o))
def avg(o): return Fraction(sum(o),len(o))
expected=((1,6,210),(3,3,210),(5,6,210),(7,2,126),
          (9,3,294),(11,6,294),(15,3,210),(19,6,294),
          (21,1,126),(33,3,294),(49,2,378),(63,1,378))
for b in (53,65):
    O=list(orbits(84,b,range(1,84,2)))
    assert tuple((min(o),len(o),6*avg(o)) for o in O)==expected
    assert [o for o in O if avg(o)==min(map(avg,O))]==[(7,35),(21,)]
    for u in range(1,84):
        if gcd(u,84)==1:
            assert Fraction((u*7)%84+(u*35)%84,2)==(u*21)%84
    assert pow(b,6,84)==1
    assert all(pow(b,k,84)!=1 for k in range(1,6))
    assert gcd(sum(pow(b,k,84) for k in range(6)),84)==42
    print('base',b,'odd orbit table',[(min(o),len(o),int(6*avg(o))) for o in O])
# Mod 84 the base tie remains after lifting orders through 7^n.
# Use representatives b with v_7(b^6-1)=1; they need not themselves
# be prime, since these are exact residue computations only.
for c in (53,65):
    for b in [c+84*k for k in range(7) if pow(c+84*k,6,49)!=1][:2]:
        for n in range(4):
            e=84*7**n
            f=6*7**n
            assert pow(b,f,e)==1
            for ell in (2,3,7):
                if f%ell==0: assert pow(b,f//ell,e)!=1
            assert gcd(sum(pow(b,k,e) for k in range(f)),e)==e//2
            O=list(orbits(e,b,range(1,e,2)))
            minimum=min(map(avg,O)); least=[o for o in O if avg(o)==minimum]
            assert minimum==Fraction(e,4)
            assert least==[(7**(n+1),35*7**n),(21*7**n,)]
            print('tower',b,n,'degree-bound 2',least)
print('TOWERS PASS')
