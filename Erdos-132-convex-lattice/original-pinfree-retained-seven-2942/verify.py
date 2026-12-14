"""Exact scalar and retained-index guards for the analytic theorem."""
from fractions import Fraction as Q


def cosine_lower(x):
    assert 0 < x < 1
    return 1 - x**2 / 2 + x**4 / 24 - x**6 / 720


D = Q(597, 500)
tau = Q(2029, 5000)
psi = Q(289, 500)
root24_lo = Q(2449, 500)
root3_lo = Q(433, 250)
width = Q(219, 1000)
assert cosine_lower(tau) > (D + 1) / (2 * D)
assert cosine_lower(psi) > 1 / D
assert root24_lo**2 < 24
assert root24_lo * tau + 2 * psi > Q(22, 7)
assert root3_lo**2 < 3
assert width**2 + root3_lo * width > D**2 - 1
assert (D + width)**2 < 3
assert 3 * width < 1
print("positive-turn scale: D < 597/500, w < 219/1000, D + w < sqrt(3)")

# Both z1 and z2 are in (0, w/2), so the rationalization denominator
# is greater than 2(1-(w/2)^2). The two independent gap margins follow.
assert 2 * (1 - (width / 2) ** 2) > 1
assert D - 1 < Q(1, 5)
assert (Q(4, 5) ** 2) / 4 > Q(2, 3) * (D - 1)
assert 2 - D - Q(4, 5) > Q(2, 3) * Q(1, 5) ** 4
print("two-step gap: exact rationalization and both span margins pass")

for i, remote in [(1, (5, 6)), (2, (5, 6)), (4, (0, 1)), (5, (0, 1))]:
    assert remote[1] == remote[0] + 1
    assert all(abs(a - j) >= 2 for a in remote for j in (i - 1, i, i + 1))
    print("noncentral pivot", i, "uses retained edge", *remote)

# The original no-cut pin-free u=2 ledger gives 22 <= 6+12+(b+2).
assert 22 - (6 + 12 + 2) == 2
print("original order 21, two omissions: at least two distinct selectors")
