"""Exact rational verification of the canonical Gauss-word growth bounds."""
from fractions import Fraction as F
from math import factorial

# Forgotten Open Questions II, p.32: rooted prime-word counts.
p = [None, 1, 0, 1, 2, 6, 30, 113, 538, 2578]
# OEIS A264759, actual b-file n=10,...,23: unrooted prime spherical curves.
u = [364, 1610, 7202, 34659, 170692, 864590, 4463287,
     23415443, 124526110, 670224294, 3644907768,
     20011145443, 110794212315, 618187581204]
r = F(4, 27)
B = F(4, 3) - r
expected9 = F(19401475082067353767104064, 2153693963075557766310747)
expected23 = F(107009225223685443482477855922352,
               92709463147897837085761925410587)
for n in range(2, 24):
    q = F(2 * factorial(3*n-3), factorial(n)*factorial(2*n-1))
    assert q.denominator == 1
    b = p[n] if n <= 9 else 4*n*u[n-10]
    B -= max(0, q-b)*r**n
    if n == 9:
        assert B**2/r == expected9 < F(9009, 1000)
        print("source-only:", B**2/r)
assert B == expected23
assert B**2/r < F(8993, 1000)
print("through n=23:", B**2/r)
print("PASS")
