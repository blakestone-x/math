"""Count dimer strings by rational integration and certify truncation bounds."""

from fractions import Fraction as F
from math import factorial


def K(p):
    # K applied to x^n gives 1/(n+2)+x^(n+2)/((n+1)(n+2)).
    return [sum(a / (i + 2) for i, a in enumerate(p)), F(0)] + [
        a / ((i + 1) * (i + 2)) for i, a in enumerate(p)
    ]


def inner_x(p):
    return sum(a / (i + 2) for i, a in enumerate(p))


M = 100
poly = [F(0), F(1)]
Z = [F(0)]
for m in range(1, M + 1):
    Z.append(inner_x(poly))
    poly = K(poly)
raw = sum((m - 2) * Z[m] for m in range(3, M + 1))
thin = sum(Z[i - 1] * Z[m - i] for m in range(3, M + 1) for i in range(2, m))
assert all(0 < Z[i - 1] * Z[m - i] < Z[m] for m in range(3, M + 1) for i in range(2, m))
# ||K|| <= 1/sqrt(2) < 71/100. Bound the discarded sum by a geometric derivative.
r = F(71, 100)
tail = r**M / 3 * ((M - 1) / (1 - r) + r / (1 - r) ** 2)
el = sum(F(1, factorial(n)) for n in range(40))
eu = el + F(2, factorial(40))
assert raw < (3 * el**2 - 13) / 6 < (3 * eu**2 - 13) / 6 < raw + tail
assert thin < 1 < thin + tail
print("components through length", M)
print("raw intensity ratio", float(raw))
print("corrected ratio", float(thin))
print("tail bound", float(tail))
