"""Exact finite checks of adaptive tree and interval bounds."""
from fractions import Fraction as F
from functools import lru_cache

@lru_cache(None)
def product(n):
    if n==1: return 1
    return n*product(n//2)*product(n-n//2)

@lru_cache(None)
def path_sum(n):
    if n==1: return F(0)
    return F(1,n-1)+max(path_sum(n//2),path_sum(n-n//2))

for n in range(1,2001):
    assert n*product(n)<=5**(n-1)
    assert path_sum(n)<=2
print("Balanced subtree product and path sums: 2000 exact checks")

for m in range(2,40):
    K=64*m
    for l in range(1,10):
        a=F(1,2**(l+1))
        delta=a/(2*K)
        for j in (0,K//2,K-1):
            c=a+(2*j+1)*delta
            radius=min(c,1-c)/(16*m)
            assert delta/radius<=F(1,8)
print("Adaptive dyadic-radius inequalities: PASS")
print("PASS")
