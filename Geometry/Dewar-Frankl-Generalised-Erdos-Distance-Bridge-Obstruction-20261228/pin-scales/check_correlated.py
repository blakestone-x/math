"""Finite tests of the two Cauchy bounds in correlated.md."""
from itertools import product
from math import gcd
from collections import Counter


def fibers():
    tests = 0
    # The projection can be singular for 1-u. Test all small histograms.
    for n in (3,4,5,6):
        for f in product(range(4),repeat=n):
            T = [v for v in range(n) if f[v]]
            if not T:
                continue
            for u in range(n):
                if gcd(n,u)!=1:
                    continue
                pairs = sum(f[w]*f[((1-u)*v+u*w)%n] for w in T for v in T)
                assert pairs <= len(T)*sum(b*b for b in f)
                tests += 1
    return tests


def energies():
    tests = 0
    grid = list(product(range(3),repeat=2))
    for code in range(1,2**len(grid)):
        P = {p for i,p in enumerate(grid) if code & (1<<i)}
        cnt = Counter((a-c,b-d) for (a,b),(c,d) in product(P,repeat=2))
        E = sum(t*t for t in cnt.values())
        for A,B,H in ((0,1,1),(-1,0,1),(3,4,5),(-3,4,5),(5,12,13)):
            assert A*A+B*B==H*H
            hits = 0
            for (a,b),(c,d) in product(P,repeat=2):
                x = H*a+A*(c-a)-B*(d-b)
                y = H*b+B*(c-a)+A*(d-b)
                hits += (x%H==y%H==0 and (x//H,y//H) in P)
            assert hits*hits<=len(P)*E
            tests += 1
    return tests


if __name__=="__main__":
    print("Projection histograms and unit multipliers",fibers())
    print("Rotation and energy comparisons",energies())
    print("PASS")

