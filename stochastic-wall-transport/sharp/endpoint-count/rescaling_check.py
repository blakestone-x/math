"""Symbolic checks for the endpoint energy-rescaling lemma."""

import sympy as s

p, delta, D, J = s.symbols("p delta D J", nonzero=True)
R = p + D - delta
linearized = p * (R + delta * (R - J) / (p + delta))
target = p**2 + p * D + delta * (D - J)
remainder = -delta**2 * (D - J + 2 * p) / (p + delta)
assert s.simplify(linearized - target - remainder) == 0

# For x >= 0 and 1/2 <= t <= 3/2,
# 2*x^2/(1+t*x)^3 <= 16/(1+x).  It is enough to check the
# stronger denominator replacement 1+t*x >= (1+x)/2.
x, t = s.symbols("x t", nonnegative=True)
lhs_after_replacement = 16 * x**2 / (1 + x) ** 3
rhs = 16 / (1 + x)
assert s.simplify(rhs - lhs_after_replacement
                  - 16 * (2 * x + 1) / (x + 1) ** 3) == 0

print("rescaling identity and second-derivative majorant: PASS")
