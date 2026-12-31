"""Exact rational replay of the positive inverse-square counterexample."""
from fractions import Fraction as F

Th, Tc, deltaS = F(1), F(1, 2), F(7)
a_h, b_h, a_c, b_c = F(1, 5), F(2, 5), F(4, 5), F(1, 10)
assert all(v > 0 for v in (a_h, b_h, a_c, b_c))
T = F(2)
A = (Th - Tc) * deltaS
Lh, Lc = a_h + b_h, a_c + b_c
W = A - Lh - Lc
power = W / T
assert power == 1
assert a_h + 2*b_h == power == a_c + 2*b_c
eta = W / (Th*deltaS - Lh)
assert eta == F(5, 16)
Hh, Hc = (2*a_h + 6*b_h)/T, (2*a_c + 6*b_c)/T
assert (Hh, Hc) == (F(7, 5), F(11, 10))
gh, gc = 1-eta, F(1)
retained_sq = (gh+gc)**2 / ((Hh+Hc)*(gh**2/Hh+gc**2/Hc))
assert retained_sq == F(112266, 122875)
r_sq = Tc/Th
eta_C = 1-r_sq
source_bound_sq = 16*r_sq/(16*r_sq+eta_C**2)
assert source_bound_sq == F(32, 33)
assert retained_sq < source_bound_sq
print(f'Peak power: {power}; efficiency: {eta}; Hessian: {Hh}, {Hc}')
print(f'Retained limit squared: {retained_sq}')
print(f'Inverse-time bound squared: {source_bound_sq}')
print('STRICT COUNTEREXAMPLE: PASS')
