#!/usr/bin/env python3
"""A292180: independent exact checks of the next digit."""
from math import comb, factorial

def valuation(x):
    assert x > 0
    return (x & -x).bit_length()-1

def odd_part(n):
    return n >> valuation(n)

def k_from_factorization(m):
    k = 0
    p = 3
    while p*p <= m:
        odd = False
        while m % p == 0:
            m //= p
            odd = not odd
        if odd and p % 4 == 3:
            k += 1
        p += 2
    return k + (m % 4 == 3)

def sign(k):
    return 1 if (k//2).bit_count() % 2 == 0 else -1

def verify_quotient(numerator, denominator, target):
    t = denominator & -denominator
    assert numerator % t == 0
    assert (numerator//t - target*(denominator//t)) % 4 == 0

N = 16384
a, sig = [0]*(N+1), [0]*(N+1)
for d in range(1,N+1):
    cm2, cm1 = 0, 1
    for j in range(1,N//d+1):
        c,rem = divmod(2*d*cm1+(j-2)*cm2,j)
        assert rem == 0
        if (d+j)%2 == 0:
            a[d*j] += 2*c
        if d*j % 2:
            sig[d*j] += d
        cm2,cm1 = cm1,c

for n in range(1,N+1):
    m = odd_part(n)
    if n == m:
        verify_quotient(a[n],4*sig[m],sign(k_from_factorization(m)))
    elif n == 2*m:
        assert a[n] == 0
    else:
        verify_quotient(a[n],4*n*sig[m],n//(2*m)-1)
assert a[21] == 1408 and sig[21] == 32
print("Original-series recurrence: all 16384 indices agree, including exact zeros.")

# Compute jets independently by the exponential-polynomial coefficients,
# with no Stirling-number or normalized averaging implementation.
P = [1]
pairs = [(1,1),(1,3),(3,7),(5,9),(13,31),(-3,63),(65537,19)]
singles, products = 0,0
for h in range(1,21):
    w = (2*h-1)**2
    P = [a-b*w for a,b in zip([0]+P,P+[0])]
    den = factorial(2*h)
    t = den & -den
    # For the product/2 jets suffices to know each jet mod 4.
    mod = 4*t
    inv = pow(den//t,-1,4)
    def jets(d):
        x = [c*pow(d,2*i,mod)%mod for i,c in enumerate(P)]
        out = []
        for n in range(65):
            v = sum(x)%mod
            assert v % t == 0
            u = v//t*inv%4
            assert u%2 == (n == h)
            out.append(u)
            x = [a*2*i%mod for i,a in enumerate(x)]
        return out
    for d,j in pairs:
        f,g = jets(d),jets(j)
        singles += 2*len(f)
        for n in range(65):
            J = sum(comb(n,i)*f[i]*g[n-i]*(-1)**(n-i)
                    for i in range(n+1))%4
            expected = 2 if n==2*h and (h & (h-1))==0 else 0
            assert J == expected, (h,d,j,n,J,expected)
            products += 1
print(f"Expanded central-factorial polynomials: {singles} individual and {products} product jets agree.")

# Large indices: independent finite binomial expansion modulo a chosen
# power, truncating terms by their explicit factor 2^(r-1).
# The factors supplied here are primes. Include repeated exponents separately.
cases = []
P = [3,7,11,19,23,31,43,47,59,67,71,79]
for k in range(13):
    cases.append([(p,1) for p in P[:k]])
cases += [[(p,e) for p,e in zip([3,5,7,11,13,19,31],[3,3,2,3,2,1,1])],
          [(31,1),(127,1),(191,1),(223,1),(383,1),(8191,1),(131071,1),(524287,1),(2147483647,1)]]
upper_k=upper_s=0
for fac in cases:
    divs=[1]
    for p,e in fac:
        old=divs[:]
        for i in range(1,e+1):
            divs += [q*p**i for q in old]
    m=max(divs)
    sigma=sum(divs)
    s=valuation(sigma)
    B=1<<(s+2)
    v=0
    for d in divs:
        j=m//d
        X=Y=1
        for r in range(1,min(d,j,s+2)+1):
            X=X*(d-r+1)//r
            if r>1:
                Y=Y*(j-r+1)//(r-1)
            v += ((1<<(r-1))*(X%B)*(Y%B)) % B
    k=sum(p%4==3 and e%2==1 for p,e in fac)
    verify_quotient(v,sigma,sign(k))
    upper_k=max(k,upper_k)
    upper_s=max(s,upper_s)
print(f"Divisor-binomial stress: {len(cases)} cases; max k={upper_k}, max v2(sigma)={upper_s}.")
