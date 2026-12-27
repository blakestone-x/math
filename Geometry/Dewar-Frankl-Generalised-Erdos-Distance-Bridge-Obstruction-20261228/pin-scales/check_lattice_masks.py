"""Test coefficient refinements, nonmaximal lattices and the rotation norm estimate."""
from itertools import product
from collections import Counter
from math import gcd
from random import Random


def lifts():
    rng = Random(604)
    total = cases = 0
    for p, k, f in ((3,1,1),(3,2,1),(3,1,2),(5,1,1),(5,1,2),(7,1,1)):
        # Local split lattice Lambda={(x,ux+p^f y)}. Both projections primitive.
        n, m = p**k, p**(k+f)
        for u in (1,2):
            base = list(product(range(n),repeat=2))
            for size in (1, 2, n, n*n//2, n*n):
                S = set(rng.sample(base,size))
                C = Counter((x,(u*x+p**f*y)%m) for x,y in product(range(m),repeat=2)
                            if (x%n,y%n) in S)
                assert set(C.values())=={p**f} and len(C)==size*p**f
                for j in range(k+1):
                    for side in (0,1):
                        raw = Counter(((x,u*x+p**f*y)[side]) % p**j for x,y in S)
                        higher = Counter(a[side] % p**j for a in C)
                        assert higher == Counter({t:p**f*b for t,b in raw.items()})
                        total += len(C)
                cases += 1
    print("Coefficient masks",cases,"projected lift cases",total)


def norm_bound():
    # In the integral basis 1,w, q is the index of {x: x*u integral}.
    total = 0
    for d in range(1,101):
        if any(d%(a*a)==0 for a in range(2,11)):
            continue
        half = d%4==3
        t,s = (1,(1+d)//4) if half else (0,d)
        for a,b in product(range(1,41),range(1,31)):
            if gcd(a,b)!=1:
                continue
            h = gcd(a,d)
            n = a*a+d*b*b
            # Multiplication by gamma^2 has matrix with determinant n^2.
            c = a*a-d*b*b-(2*a*b if half else 0)
            e = (4 if half else 2)*a*b
            assert c*(c+t*e)+s*e*e==n*n
            first = gcd(c,e)
            second = n*n//first
            q = (n//gcd(n,first))*(n//gcd(n,second))
            assert q <= n and n<=4*h*q
            if n<=64:
                pre = sum((c*x-s*e*y)%n==0 and (e*x+(c+e*t)*y)%n==0
                          for x,y in product(range(n),repeat=2))
                assert q*pre==n*n
            total += 1
    print("Primitive imaginary quadratic parameters",total)


if __name__=="__main__":
    lifts()
    norm_bound()
    print("PASS")

