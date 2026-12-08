"""Finite exact diagnostic for Hasler's order-family definitions (not a prime-density proof)."""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import gcd, isqrt

BOUND = 50_000
bases = (3, 5, 7, 11, 13, 17)
test_d = (3, 9, 27, 5, 25, 7, 49, 11, 13, 17)
sieve = bytearray(b"\1") * (BOUND + 1)
sieve[:2] = b"\0\0"
for i in range(2, isqrt(BOUND) + 1):
    if sieve[i]:
        sieve[i*i:BOUND+1:i] = bytes((BOUND-i*i)//i+1)
primes = [i for i in range(3, BOUND+1) if sieve[i]]

def order_two(p):
    n = p - 1
    r, divisor = n, 2
    while divisor * divisor <= n:
        if n % divisor == 0:
            while n % divisor == 0:
                n //= divisor
            while r % divisor == 0 and pow(2, r // divisor, p) == 1:
                r //= divisor
        divisor += 1
    if n > 1:
        while r % n == 0 and pow(2, r // n, p) == 1:
            r //= n
    assert pow(2, r, p) == 1
    return r

def parent(d):
    ell = next(x for x in bases if d % x == 0)
    return ell

def in_j_family(p, d, ell, j):
    return ((p-1) % (d*ell**j) == 0
            and pow(2, (p-1)//ell**j, p) == 1
            and pow(2, (p-1)//ell**(j+1), p) != 1)

counts = Counter()
for p in primes:
    r = order_two(p)
    for d in test_d:
        ell = parent(d)
        j = 0
        hits = 0
        while (p-1) % (d*ell**j) == 0:
            hits += in_j_family(p, d, ell, j)
            j += 1
        assert hits == int(r % d == 0), (p, d, r, hits)
        counts[d, p % 4] += hits

def phi_of_small_power(p, a):
    return (p-1)*p**(a-1)

for d in test_d:
    ell=parent(d)
    a=0
    w=d
    while w % ell == 0:
        a += 1
        w //= ell
    assert w == 1
    for j in range(8):
        radical_order = ell**(j+1)
        field_degree = 2*radical_order*phi_of_small_power(ell,a+j)
        assert Fraction(ell-1,field_degree) == Fraction(1,2*d*ell**(2*j))
for ell,q in combinations(bases,2):
    m=ell*q
    phi=(ell-1)*(q-1)
    assert Fraction(phi,m*phi)==Fraction(1,ell)*Fraction(1,q)
print(f"{len(primes)*len(test_d):,} exact order/family checks for {len(primes):,} odd primes up to {BOUND}")
print("d=3 mod-4 family counts", dict((s,counts[3,s]) for s in (1,3)))
