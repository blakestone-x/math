"""Independent check of primitive root graph plus two digit basis axes."""
from math import isqrt

def check(p):
    b=isqrt(p-1)+1
    g=next(k for k in range(1,p) if len({pow(k,x,p) for x in range(p-1)})==p-1)
    A=set(range(b))|{-i*b for i in range(b)}
    S={(x,pow(g,x,p)) for x in range(p-1)} | {(i,0) for i in A}|{(0,i%p) for i in A}
    assert (0,0) in S
    assert len(S)<=p+4*b+4
    pairs={((x-u)%(p-1),(y-z)%p) for x,y in S for u,z in S}
    assert len(pairs)==p*(p-1)
    return len(S),len(pairs)

primes=[p for p in range(3,132) if all(p%q for q in range(2,isqrt(p)+1))]
results=[check(p) for p in primes]
print(len(results),'prime tests passed through',primes[-1],sum(n for k,n in results),'ordered difference targets.')
