"""Exact checks on the TARGET return, with analytic estimates in the note.
No device integration or sampling of a hyperbolic set is needed.
"""
from fractions import Fraction as F
from math import gcd

for k in [*range(2, 4097), 10**6, 10**20]:
    lam = F(1, 128*k**5)
    lip = k*lam/(1-lam)
    # Max norm in (radial magnitude, Euclidean Y, clock radius).
    assert 1-lam > F(1, 2) and 1+lam < F(3, 2) and F(3, 2)*lam < 1
    assert lip < F(1, 40)
    assert max(lip, F(3, 2)*lam) + max(lam, F(1, k**4)) < F(1, k**3)
print("4097 exact cone and diameter checks")
for k in range(2, 8):
    for n in range(1, 8):
        D = k**n-1
        assert gcd(k, D) == 1
        # Every nonzero difference between periodic histories must separate.
        first = 0
        for diff in range(1, D):
            z = diff
            for j in range(n):
                if 2*k*min(z, D-z) >= D:
                    first = max(j+1, first)
                    break
                z = (z*k) % D
            else:
                raise ArithmeticError((k, n, diff))
        print("k", k, "n", n, "fixed", D, "largest separation time (1-based)", first)
