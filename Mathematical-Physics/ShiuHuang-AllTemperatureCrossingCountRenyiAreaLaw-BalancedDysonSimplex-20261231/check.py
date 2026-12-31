"""Exact finite diagnostic for balanced beta-tree splitting."""
from itertools import product
from fractions import Fraction as F
from math import factorial, ceil, log2

def moment(exponents):
    """Expected product of leaf powers under independent beta splits."""
    n = len(exponents)
    if n == 1:
        return F(1)
    a = n//2
    b = n-a
    x,y = exponents[:a],exponents[a:]
    m,r = sum(x),sum(y)
    beta = F(factorial(a+m-1)*factorial(b+r-1)*factorial(a+b-1),
             factorial(a-1)*factorial(b-1)*factorial(a+b+m+r-1))
    return beta*moment(x)*moment(y)

def weak_compositions(t,n):
    if n==1:
        yield (t,)
    else:
        for i in range(t+1):
            for rest in weak_compositions(t-i,n-1):
                yield (i,)+rest

def depth(n):
    if n==1: return 0
    return 1+max(depth(n//2),depth(n-n//2))

count=0
for leaves in range(2,13):
    assert depth(leaves)<=ceil(log2(leaves))
    for order in range(5):
        for e in weak_compositions(order,leaves):
            numerator=factorial(leaves-1)
            for v in e: numerator*=factorial(v)
            expected=F(numerator,factorial(leaves-1+order))
            assert moment(e)==expected
            count+=1
print("Exact mixed Dirichlet moments:",count)

# The p-independent radius condition uses delta/r <= 4h/K = 1/8.
for h in range(1,20):
    for ell in range(1,20):
        a=F(1,2**(ell+1))
        K=32*h
        delta=a/(2*K)
        for j in range(K):
            c=a+(2*j+1)*delta
            radius=min(c,1-c)/(8*h)
            assert delta/radius<=F(1,8)
print("Dyadic interval radius inequalities: PASS")
print("PASS")
