"""Local ledger diagnostics for the high-deficit matching proof.

No geometry is inferred from a surviving flag. The mathematical implications
fed into each ledger are proved in the text, not by enumerating flags.
"""
from fractions import Fraction as F
from itertools import product

# §3 full-jump difference test: expanded H^2 - B^2, a^2 - C^2
# on a rational grid including xy=delta and s=y.
signed = 0
for X, Y, S, T in product(range(1, 15), repeat=4):
    x, y, s, delta = (F(v, 16) for v in (X, Y, S, T))
    if not x*y <= delta <= x*s:
        continue
    H2 = 1 - (x-y)**2/4
    A2 = 1 - (x+s)**2/4
    B2 = 1-delta-y*y/4
    C2 = 1-delta-s*s/4
    first, second = H2-B2, A2-C2
    assert first-second == x*(s+y)/2 > 0
    assert first-2*second == x*s-delta+x*y/2+x*x/4 > 0
    assert B2 >= C2
    signed += 1

# Empty vacancies: units of 1/2.  In the selected-junction case assign
# t true active-mark flags to the ends, or one marked junction.
empty = 0
for b, m in product(range(3), repeat=2):
    for left, right in product(product((0, 1), range(3)), repeat=2):
        if left[0]+right[0] != m:
            continue
        if b == 2 and any(slot and mark for slot, mark in (left, right)):
            continue
        z = sum(mark == 2 for slot, mark in (left, right)) if b == 1 and m == 2 else 0
        assert 2*b+left[1]+right[1] <= 8-2*m+z
        empty += 1
    for u, jm in product(range(3), (0, 1)):
        if u and jm:
            continue
        z = m+max(0, u+m-2)+(m if b == 2 and jm else 0)
        assert 2*b+2+u+2*jm <= 8-2*m+z
        empty += 1

# §§5–6 single retained ends without displaced junction.
# Leg 2 means unit, 1 at d, 0 strictly below d.
# Slot weight 1 means ordinary, 0 H/H, -1 unused.
ends = 0
for legs, slot, mark, owed in product(product(range(3), repeat=2),
                                        product((-1, 0, 1), repeat=2),
                                        (0, 1), (0, 1)):
    if max(legs) != 2 or mark+owed > 1:
        continue
    if any(t == 0 and a < 2 for a, t in zip(legs, slot)):
        continue
    if mark+owed > slot.count(-1):
        continue
    z = sum(t == 1 and a >= 1 for a, t in zip(legs, slot))
    assert sum(slot)+mark-z <= legs.count(0)-owed
    ends += 1

groups = 0
for right_retained, paired, displaced_back, mark in product((0, 1), repeat=4):
    if paired and displaced_back:
        continue
    if not right_retained:
        if paired or displaced_back or mark:
            continue
        weights = [1, -1]
    else:
        if (paired or displaced_back) and mark:
            continue
        weights = [1, 0 if paired else -1,
                   0 if paired else (1 if displaced_back else -1), -1]
    assert sum(weights)+2*mark <= 0
    groups += 1

# §7 algebra: sqrt(3)>173/100 gives strict trigonometric guards
# via cos^2(pi/12)=(2+sqrt(3))/4, sin^2(pi/12)=(2-sqrt(3))/4.
root = F(173, 100)
assert root**2 < 3
assert (2+root)/4 > F('.96')**2
assert (2-root)/4 < F('.26')**2
assert 1/root < F('.6')
for w in (F('.32'), F(1)):
    assert w*(F('1.92')-w) > F(1, 2)
assert F('1.92')-F('.32') == F('1.6')
assert F('.96')*F('.6')-F('.26')*F('.8') == F('.368') > F('.32')/2
# Convex function: endpoints suffice; also sample the algebra on a grid.
for i in range(1001):
    r = F(i, 2000)
    den = F('1.6')-F('.6')*(1-2*r)
    assert den == 1+F('1.2')*r > 0
    assert r+F('1.6')/den <= F('1.6')

print('full-jump signed differences', signed)
print('empty vacancy ledgers', empty)
print('ordinary retained ends', ends, 'paired ledgers', groups)
print('full collision margins exact; 1001 ratio samples')
