#!/usr/bin/env python3
from fractions import Fraction
from itertools import product
from collections import Counter

def divs(n):
    n=abs(n);p=2;result=[]
    while p*p<=n:
        if n%p==0:
            result.append(p)
            while n%p==0:n//=p
        p+=1
    if n>1:result.append(n)
    return result

F=[(1,0,1),(-2,0,0,1),(1,1,1,1,1),(6,0,-6,0,6),(0,-1,0,1)]
def value(f,n):return sum(c*n**i for i,c in enumerate(f))
count=0;large=0
for f,N,b in product(F,range(4,33),range(2,8)):
    weights=Counter()
    D=len(f)-1
    for n in range(N,2*N):
        a=value(f,n)
        if not a:continue
        selected=[p for p in divs(a) if p>b]
        assert b**len(selected)<=abs(a)
        weights.update(selected)
    for p,k in weights.items():
        if all(c%p==0 for c in f):continue
        assert k<=D*(N//p+1)
        if p>N:large+=1
        count+=1
    assert sum(weights.values())==sum(sum(p>b for p in divs(value(f,n))) for n in range(N,2*N) if value(f,n))
print(f'polynomial incidence root-weight bounds: {count} cases ({large} primes>N) PASS')
# Exact second moments of independent weighted retention for finite samples.
# Enumerate all outcomes rather than assuming the variance identity.
cases=0
for raw in product(range(1,4),repeat=4):
    w=[Fraction(x,9) for x in raw]
    for probs in [(Fraction(1,2),)*4,(Fraction(1,3),Fraction(2,3),Fraction(1,4),Fraction(3,4))]:
        mean=Fraction(0);second=Fraction(0);mass=Fraction(0)
        for bits in product((0,1),repeat=4):
            z=sum(a*b for a,b in zip(bits,w))
            pr=Fraction(1)
            for a,p in zip(bits,probs):pr*=p if a else 1-p
            mass+=pr;mean+=pr*z;second+=pr*z*z
        assert mass==1
        assert mean==sum(p*a for p,a in zip(probs,w))
        assert second-mean*mean==sum(p*(1-p)*a*a for p,a in zip(probs,w))
        assert second-mean*mean<=max(w)*sum(w)
        cases+=1
print(f'exact weighted Bernoulli moments: {cases} distributions PASS')
