"""Exact CRT multiplicativity checks. Standard library."""
from math import gcd
from functools import lru_cache

@lru_cache(None)
def c(d,r):
    return d*int(r%d==0)-sum(c(h,r%h) for h in range(1,d) if d%h==0)

checks=0
for q in range(2,49):
    for r in range(q):
        for p in (2,3,5,7,11):
            if q%p==0: continue
            s=r+q*((1-r)*pow(q,-1,p)%p)
            assert s%q==r and s%p==1
            for d in range(1,q+1):
                if q%d==0:
                    assert c(d,s%d)==c(d,r%d)
                    assert c(d*p,s%(d*p))==-c(d,r%d)
                    checks+=1
print("PASS:",checks,"exact Ramanujan-sum comparisons under CRT refinement.")
