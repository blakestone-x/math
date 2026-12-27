"""Finite identities in norm-digit.md. Python 3.10+ with no dependencies."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import isqrt


def split_prime(p):
    assert p % 4 == 1 and all(p % a for a in range(2, isqrt(p)+1))


def density():
    checked = 0
    for p in (5, 13, 17, 29, 37, 41):
        split_prime(p)
        r = next(a for a in range(p) if (a*a+1)%p == 0)
        for eta in range(1, p):
            counts = Counter()
            for a,b in product(range(p), repeat=2):
                u,v = (a+b*r)%p, (a-b*r)%p
                z = (eta*u*v)%p
                assert z == eta*(a*a+b*b)%p
                if z:
                    counts[z,u] += 1
                    checked += 1
            assert len(counts) == (p-1)**2 and set(counts.values()) == {1}
            for z in range(1, p):
                lam = 1+(z+eta)%(p-1)
                assert sum(counts[z,(lam*h)%p] for h in (1,-1,2)) == 3
    print("conditional unit uniformity",checked,"nonzero projections")


def representation():
    p,k,d,w = 1009,2,4,3
    split_prime(p)
    hs = [h for h in range(1-d,d) if h]
    vectors = list(product(range(1-w,w),repeat=k))
    products = {tuple(h*i for i in u) for h in hs for u in vectors}
    def proj(c,u):
        return sum(x*y for x,y in zip(c,u)) % p
    c = next((1,a) for a in range(1,p)
             if len({proj((1,a),v) for v in products}) == len(products))
    assert sum(1 for u in vectors if proj(c,u)==0)==1
    lam = {}
    ratios = set()
    for h,u in product(hs,vectors):
        z = (h*proj(c,u))%p
        if z:
            h0,u0 = lam.setdefault(z,(h,u))
            assert all(h*x == h0*y for x,y in zip(u,u0))
            r = Fraction(h,h0)
            assert 0 < abs(r.numerator) < w and r.denominator < w
            ratios.add(r)
    assert len(ratios) > 2
    print("short rational list",c,len(lam),"norm residues",len(ratios),"ratios")


def allocation():
    p, D = 65537, 6
    split_prime(p)
    assert D**6 <= p < (D+1)**6
    S = {x%p for x in range(1-D,D) if x}
    SS = {x*y%p for x,y in product(S, repeat=2)}
    lookup = {}
    multipliers = []
    for m in range(1,p):
        values = {m*z%p for z in SS}
        if lookup.keys().isdisjoint(values):
            lookup.update((z,len(multipliers)) for z in values)
            multipliers.append(m)
            if len(multipliers)==32:
                break
    assert len(multipliers)==32
    count = 0
    for j,m in enumerate(multipliers):
        A = {m*x%p for x in range(D)}
        for x,y,b,c in product(A,A,range(D),range(D)):
            if x!=y and b!=c:
                unit = (x-y)*(b-c)%p
                assert lookup[unit]==j
                count += 1
    assert count == 32*(D*(D-1))**2
    print("allocation from norm digit",count,"ordered digit comparisons")


if __name__=="__main__":
    density()
    representation()
    allocation()
    print("PASS")

