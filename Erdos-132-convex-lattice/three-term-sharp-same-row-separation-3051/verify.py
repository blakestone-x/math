"""Rational arithmetic checks for the two-row asymptotics (3051).
The proof of the uniform bounds and admissibility is analytic, not sampling.
"""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")

# Large-window bootstrap. Use 3.14 < pi < 22/7.
pi_lo, pi_hi, rt2 = F("3.14"), F(22,7), F("1.414")
assert rt2**2 < 2
assert rt2/pi_hi > 4/pi_lo**2
assert rt2 - 1 > 4/pi_lo**2
assert 2*(1-F(1,6)) > 1 + 4/pi_lo**2
print("projection and closing inequalities strictly exclude x <= 1 asymptotically")

# tau = 2 asin(r/2) = r + tau3 r^3 + O(r^5).
tau3 = F(1,24)
assert tau3 - 2*F(1,2)**3/6 == 0
# w = (2/sqrt(3)) sigma (1 + w1 sigma + O(sigma^2)).
w1 = -F(1,6)
assert F(4,3)+2*w1 == 1

# The term after squaring pi/(2r) >= N+sqrt(2)+N*r^2/24-O(N^-2)
# contributes 2*tau3 to r^-2; sigma^-1 = r^-2 - 1.
lower_shift = 2*tau3 - 1
assert lower_shift == -F(11,12)
print("turn cubic", tau3, "relative w correction", w1, "lower shift", lower_shift)

# At a root lambda^2=2+O(t^2). For Re*Ro the relative
# t^2 coefficient is ((lambda-1/2)^2+(lambda+1/2)^2)/2.
radius_product_2 = 2 + F(1,4)
cos_diff_2 = F(3**2-1,2)
cos_diff_4 = F(1-3**4,24)
D2_2 = cos_diff_2/2
D2_4 = (cos_diff_4+radius_product_2*cos_diff_2)/2
assert (D2_2,D2_4) == (2,F(17,6))
D_2 = D2_2/2
D_4 = (D2_4-D_2**2)/2
assert D_2 == 1 and -D_4 == lower_shift
print("D^2 coefficients", D2_2, D2_4, "attaining D coefficients", D_2, D_4)

# G >= 1 - 2*sigma - O(N^-3), with equality to this order in the witness.
constant_over_sqrt3 = (lower_shift-2-w1)/2
assert constant_over_sqrt3 == -F(11,8)
print("matched constant divided by sqrt(3):", constant_over_sqrt3)
