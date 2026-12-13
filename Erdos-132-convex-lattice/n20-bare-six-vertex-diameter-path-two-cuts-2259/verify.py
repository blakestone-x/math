"""Exact supplementary checks. Run python3 -IB verify.py | cmp - replay.txt"""
from fractions import Fraction as F
from itertools import combinations

if not __debug__:
    raise RuntimeError("Assertions must be enabled.")


def cos_lower(t):
    assert 0 <= t <= 1
    return 1 - t**2 / 2 + t**4 / 24 - t**6 / 720


assert 5 + 9 * 21 > 20 * 19 // 2
assert 3 * 14 - 3 - 11 + 12 < 2 * 21
assert (F('1.18') + 3 * F('.18'))**2 < 3
assert 5 * F('.18') < 1
assert (F('1.154') + 3 * F('.175'))**2 < 3
assert F('1.154')**2 - 1 < F(1, 3)
assert F('1.732')**2 < 3
assert F(1, 3) < F('.175')**2 + F('1.732') * F('.175')

# If m >= 1/6, w > m forces D > d0.
d0, d1, s = F('1.145'), F('1.154'), F(1, 6)
assert (d0*d0 - 1 - s*s)**2 < 3*s*s
assert cos_lower(F('.73')) > (3 - d0*d0) / (2*d0)
assert 2*d1*F('.13') < d0*d0 - 1
assert d1*d1 - 1 + s*s < 2*d1*s*cos_lower(F('.35'))
assert 2*(F('.70') + F('.13') + F('.73')) + s > F(22, 7)
print("Pair count, short level and strict 1/6 margins: pass")

# All labeled minimum graphs on <=3 unsupported sites. Every
# nonsaturated site costs at least one contact and covers its edges.
cases = 0
for i in (1, 2, 3):
    b = 14 - i
    edges = tuple(combinations(range(i), 2))
    for mask in range(1 << len(edges)):
        active = [edge for j, edge in enumerate(edges) if mask >> j & 1]
        for cover in range(1 << i):
            if not all((cover >> x | cover >> y) & 1 for x, y in active):
                continue
            lost = bin(cover).count("1")
            assert len(active) - lost <= 1
            assert b - int(i == 3) + 3*i - lost + len(active) <= 20
            cases += 1
    # After m < 1/6, each of the two arcs must have >=7 edges.
    assert all(min(k, b-k) < 7 for k in range(1, b))
assert 6 + 12 + 3 == 21
print("Unsupported graph / cover combinations:", cases)
