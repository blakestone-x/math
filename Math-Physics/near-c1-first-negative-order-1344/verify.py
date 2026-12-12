"""Exact binomial and reference-lattice checks. Standard library only."""
from fractions import Fraction as F
from math import factorial as fac, prod, isqrt

def binom(x,n):
    return prod(x-i for i in range(n))/fac(n)

cnt=0
for eta in (F(1,2), F(1,7), F(1,100), F(1,10**5)):
    x=4+eta
    for n in range(5,86):
        r=prod(1-eta/j for j in range(1,n-4))
        assert 0<=1-r<=sum(eta/j for j in range(1,n-4))
        rhs=(-1)**(n-5)*eta*prod(i+eta for i in range(1,5))*fac(n-5)/fac(n)*r
        assert rhs==binom(x,n) and (rhs<0)==(n%2==0)
        cnt+=1
print("PASS:",cnt,"fractional binomial products, signs and harmonic bounds.")

def rows(N):
    b=isqrt(N)
    for m in range(-b,b+1):
        for n in range(-b,b+1):
            if 0<m*m+n*n<=N:
                yield (m*m+n*n,m*n)

for N in range(4,151):
    levels=list(rows(N))
    levels.remove((4,0))
    levels.extend([(2,-1),(2,1)])
    assert levels.count((1,0))==4
    assert len(levels)==sum(2*isqrt(N-m*m)+1 for m in range(-isqrt(N),isqrt(N)+1))
    t=0
    for d,j in sorted(levels):
        t+=j
        assert t<=0
    assert t==0
print("PASS: 147 reference cutoffs, shell counts and nonpositive spin prefixes.")
