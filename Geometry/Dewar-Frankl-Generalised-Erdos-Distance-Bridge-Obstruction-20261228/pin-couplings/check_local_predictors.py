"""Finite identities in local-predictors.md. Python 3.10+ and no dependencies."""
from collections import Counter
from itertools import product
from math import isqrt


def order(z, p, cap):
    k = 0
    while k < cap and z % p == 0:
        k += 1
        z //= p
    return k


def tree(depth, p):
    d = isqrt(p)
    rows = []
    for word in product(range(d), repeat=depth):
        a = b = 0
        for i, x in enumerate(word):
            # Cyclically shift children according to parent and depth.
            y = (x + a + i + 1) % d
            a += x * p**i
            b += y * p**i
        rows.append((a, b))
    assert len(rows) == d**depth == len(set(b for a, b in rows))
    for coord in (0, 1):
        counts = Counter(row[coord] % p for row in rows)
        assert len(counts) == d
        assert sum(c*c for c in counts.values())*d == len(rows)**2
    # Compare every ordered pair.
    for (a,b),(c,e) in product(rows, repeat=2):
        j, jp = order(a-c,p,depth), order(b-e,p,depth)
        assert j == jp == (j+jp)//2
    print("prefix map",p,depth,len(rows)**2,"ordered pairs")


def transfer():
    transfers = 0
    p = 5
    for r, rp, denom in product(range(6), repeat=3):
        r0, r1 = max(0,r-denom), max(0,rp-denom)
        for a, b in product(range(1, p**2), repeat=2):
            j0, j1 = order(a,p,2), order(b,p,2)
            j, jp = j0+r0,j1+r1
            assert abs(j-r) <= j0+denom
            assert abs(jp-rp) <= j1+denom
            t, tnew = j+jp,j0+j1
            assert t == tnew+r0+r1
            f = (t+2)//3
            fnew = min(tnew,max(0,(tnew+r0+r1+2)//3-r0))
            assert (j==f) <= (j0==fnew)
            assert (j==0) <= (j0==0)
            digit = (p**r0*a)//p**j % p
            unit = 1 + (t+r+2*rp)%(p-1)
            digitnew = unit*a//p**j0 % p
            lam = 1 + (t+denom)%(p-1)
            lamnew = unit*lam % p
            assert (digit in {lam,(-lam)%p}) == (
                digitnew in {lamnew,(-lamnew)%p}
            )
            transfers += 1
    print("lattice shifts and predictor restrictions",transfers)


def local_density():
    total = 0
    for p in [5,13,17,29,37,41,53,61]:
        for r0,r1 in product(range(4), repeat=2):
            unit = 1 + (r0+3*r1) % (p-1)
            pred = lambda t: 1 + (3*t+2)%(p-1)
            R = {1,2}
            # At relative order zero on both sides, the total is r0+r1.
            allowed = {pred(r0+r1)*z % p for z in R}
            count = sum(
                1 for a,b in product(range(p),repeat=2)
                if a==0 or b==0 or (unit*a)%p in allowed
            )
            assert count == 2*p-1 + len(R)*(p-1)
            assert count <= (2+len(R))*p
            total += p*p
    print("type III local density checks",total,"residue pairs")


if __name__=="__main__":
    tree(8,5)
    tree(4,13)
    tree(4,17)
    tree(4,29)
    transfer()
    local_density()
    print("PASS")

