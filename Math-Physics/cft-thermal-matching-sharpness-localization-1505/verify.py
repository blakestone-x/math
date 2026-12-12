"""Exact guards and shell checks. The upper construction uses 1340 as a theorem."""
from collections import Counter
from fractions import Fraction as F
from math import factorial
from itertools import product

a = F(1, 10_000)
p = F(22, 7)
# Taylor bounds, geometric majorant for the exponential tail starting at n=5.
e4 = sum(F(1, factorial(k)) for k in range(5))
assert e4 > F(8, 3)
assert e4 + F(1, 120) / (1-F(1, 6)) < F(11, 4)
assert sum(F(3**k, factorial(k)) for k in range(5)) > 16
assert F(11, 4)**9 < 10_000 < F(8, 3)**10
assert F(1, 64)-36*a > F(1, 84)
assert 4 * F(1, 16)**3 < F(1, 1000)
assert F(1, 1) + F(1, 3) + F(10, 9) < F(5, 2)
assert 16*p*F(5, 2)*F(1, 1000) < F(1, 6)
assert F(6, 5)*(1+F(1, 1000)) + F(1001, 1000) < 3
assert F(6, 5)*16 < 20
ratio = 30*(3*84+20*a)/F(8, 3)**10
assert ratio < F(1, 2)
print("PASS lower guard, exponential moments, tail ratio < 1/2")

assert 1/(1-p/32) < F(111, 100)
assert F(111, 100)*(F(4004, 1000)-F(9, 16)) < 4
assert 336 + 256*a < 19**2
assert 2*(336 + 256*a) < 26**2
print("PASS full RMS > sqrt(a)/19, localized shift > sqrt(a)/26")

assert F(48, 100)*8*3**2/2 - 1 > 0  # alpha >= 1 including worst beta
lattice = Counter((F(m*m+n*n, 2), m*n)
                  for m, n in product(range(-2, 3), repeat=2)
                  if 0 < m*m+n*n <= 4)
assert lattice == Counter({(F(1, 2), 0): 4, (1, 1): 2, (1, -1): 2, (2, 0): 4})
reference = lattice.copy()
reference[2, 0] -= 1
for j in (-1, 1):
    reference[1, j] += 1
assert reference[2, 0] == 3 and reference[1, 1] == reference[1, -1] == 3
for alpha in (F(1), F(101, 100), F(5, 4)):
    assert 4*alpha-2 >= 2 and 4*alpha-2+1-3 == 4*(alpha-1)
print("PASS circle coefficient guard, scalar and spin-one shell adjustments")

# A finite residual coupling: quantile intervals of each marginal intersect.
def intervals(masses):
    x = F(0)
    for weight in masses:
        yield x, x+weight
        x += weight


left = [F(1), F(1), F(1)]
right = [F(1, 11), F(5, 3), F(41, 33)]
assert sum(left) == sum(right)
plan = [[max(F(0), min(b, d)-max(a, c)) for c, d in intervals(right)]
        for a, b in intervals(left)]
assert list(map(sum, plan)) == left
assert list(map(sum, zip(*plan))) == right
assert any(sum(x > 0 for x in row) > 1 for row in plan)
print("PASS split-atom example: both marginals full")
