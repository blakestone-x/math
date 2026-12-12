"""Finite checks for the column alignment and the exponent arithmetic."""
from fractions import Fraction
from math import gcd

if not __debug__:
    raise SystemExit("Run without -O.")

a = Fraction(250,419)
assert (1-a)/(2-a) == Fraction(169,588) < Fraction(29,100)
assert Fraction(4,5)*(1-a) == Fraction(676,2095) < Fraction(13,40)
print("Exponent inequalities passed.")
states = 0
for q in range(2,81):
    for L in range(2,q+1):
        h = q//L
        assert q <= 2*L*h and L*h <= q
        cols = [set() for _ in range(L)]
        for r in range(q):
            shift = 0
            y = r
            while y >= h:
                y = (y+h) % q
                shift += 1
                assert shift <= 2*L
            for j in range(L):
                v = (r+(shift+j)*h) % q
                assert j*h <= v < (j+1)*h
                cols[j].add(v)
            states += 1
        assert sum(map(len,cols)) == len(set.union(*cols))
print("Initial residues tested", states)
blocks = 0
for q in (7,12,31,60,101,1009,10**30+37):
    for L in (2,5,7):
        for b in range(1,min(q,23)):
            if gcd(b,q) != 1:
                continue
            D = [b+j*q for j in range(7)]
            M = max(D)
            h = q//L
            c = (h*pow(b,-1,q)) % q
            for z in (-10**35, -23, 0, 10**37+17):
                cols = [set() for _ in range(L)]
                for d in D:
                    x = z+(-z)%d
                    shift = next(i for i in range(2*L+1) if (c*(x+i*d)) % q < h)
                    for j in range(L):
                        v = x+(shift+j)*d
                        assert v % d == 0 and z <= v < z+3*L*M
                        assert j*h <= (c*v) % q < (j+1)*h
                        cols[j].add(v)
                assert sum(map(len,cols)) == len(set.union(*cols))
                blocks += 1
print("Intervals tested", blocks)
print("All finite checks passed.")
