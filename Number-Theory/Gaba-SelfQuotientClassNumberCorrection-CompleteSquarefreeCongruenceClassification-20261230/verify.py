"""Exact finite certificate for the prime cases; Python 3 standard library."""
from math import gcd, isqrt

def nonambiguous(D):
    for a in range(2, isqrt((-D)//3)+1):
        for b in range(1, a):
            if (b*b-D)%(4*a)==0:
                c=(b*b-D)//(4*a)
                if c>a and gcd(gcd(a,b),c)==1:
                    return (a,b,c)

def eligible_discriminants(p):
    result=set()
    for t in range(1,2*p):
        if t%p==0:
            continue
        r=4*p*p-t*t
        for u in range(1,isqrt(r)+1):
            if r%(u*u):
                continue
            D=-r//(u*u)
            if D%4 not in (0,1) or (t-u*(D%4))%2:
                continue
            if gcd(u,(t-u*(D%4))//2)!=1 or D%p==0:
                continue
            result.add(D)
    return sorted(result)

small_primes=[p for p in range(2,53) if all(p%d for d in range(2,isqrt(p)+1))]
assert small_primes==[2,3,5,7,11,13,17,19,23,29,31,37,41,43,47]
expected={
 2:[-15,-7],
 3:[-35,-32,-20,-11,-8],
 5:[-99,-96,-91,-84,-64,-51,-36,-24,-19,-16,-11,-4],
}
for p in (2,3,5):
    ds=eligible_discriminants(p)
    assert ds==expected[p]
    assert all(nonambiguous(D) is None for D in ds)
    print("abelian",p,ds)
for p in small_primes[3:]:
    for t in range(1,2*p):
        if t%p==0:
            continue
        D=t*t-4*p*p
        w=nonambiguous(D)
        if w:
            a,b,c=w
            assert b*b-4*a*c==D and 0<b<a<c and gcd(gcd(a,b),c)==1
            assert D in eligible_discriminants(p)
            print("nonabelian",p,t,D,w)
            break
    else:
        raise AssertionError(p)
assert 2*53-2>66+37
print("PASS: all finite cases and large-prime pigeonhole threshold")
