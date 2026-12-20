"""Check the inequalities in ring-test.md by rational bounds."""
from fractions import Fraction as F


def exp_bounds(x):
    """Positive arguments below eight. Bound the remaining series geometrically."""
    assert 0 <= x < 8
    term = total = F(1)
    for k in range(1, 41):
        term *= x / k
        total += term
    return total, total + term * x / (41 - x)


if not __debug__:
    raise RuntimeError("Please run with Python assertions enabled")

s, t, gap = F("2.23606"), F("6.08276"), F("0.00001")
assert s**2 < 5 < (s + gap)**2 and t**2 < 37 < (t + gap)**2
l0, l1, ne0 = 1 + s, (1 + t) / 3, s - 1
l0h, l1h = l0 + gap, l1 + gap
d0, d1 = 2 * s, 2 * t / 3

p = F(".1")
width = F(".05")
amp2 = F(".01")
p2 = p**2 * (width + F(".25"))
b1 = width / 2 + 2 * p2
bmax = (1 + p**2) / 2
energy = F(".063")
assert b1 == F(".031") and 4 * bmax * b1 < energy
assert 1 - F(".02") + F(".02")**2 / 2 - F(".02")**3 / 6 + F(".02") - 1 > energy * amp2**2
e2 = exp_bounds(F(".02"))[1]
e4 = exp_bounds(F(".04"))[1]
assert 2 / e2 > F("1.9") and e2 / 2 < F(".52")
assert 16 * e4 + 1 < 18 and 32 * e4 + 2 < 36
assert l0h / d0 < F(".75") and l1h / d1 < F(".75") and d0 > d1 > 4

assert b1 + F("1.5") * 18 * energy * amp2 < width
assert F("1.5") * (1 / l1 + 1 / ne0) < 2
assert 2 * 36 * width * amp2 < 1
assert F("1.5") * (1 / (l1 - 2) + 1 / ne0) < 6
weighted = F(".034")
assert b1 / (1 - 6 * 18 * width * amp2) < weighted
err = F(".014")
assert 9 * weighted**2 * (1 / (4 - l1h) + 1 / l1 + 1 / (4 + ne0)) < err
c0, c1 = F(".007"), F(".001")
assert b1 / d0 < c0
assert ((1 - width * l1h) * F(".04") - 2 * p * width) / (6 * (d1 + gap)) > c1
ratio = F(".075")
assert 1 / exp_bounds(3 * (l0 - l1h))[0] < ratio
margin = F(".0006")
assert F("1.9") * (c1 - ratio * c0 - err * amp2) > margin
lower = margin * amp2 / exp_bounds(3 * l1h)[1]
assert lower > F("4.8e-9")
print("All rational ring checks passed")
print("At amplitude 0.1 and scaled time -3")
print("Hot excess and cold deficit both exceed 4.8e-9")
