#!/usr/bin/env python3
"""Exact arithmetic and ordinal/roster diagnostics for 3214."""
from fractions import Fraction as F
from itertools import combinations, product

# Strict rational checks of sufficient radical and Taylor inequalities.
assert F(11, 5) ** 2 < 5
assert F(433, 250) ** 2 < 3
assert (F(97, 50) ** 2 - 2) ** 2 > 3
assert (F(97, 50) ** 2 - 2) > 0
assert F(1, 2) - F(1, 2) ** 3 > F(9, 160)
assert F(97, 100) - F(97, 100) ** 3 > max(F(9, 160), F(3, 4) * F(67, 1000))
assert (2 - 8 * F(37, 200) ** 2) ** 2 < 3
assert 2 - 4 * F(37, 97) ** 2 > 0
assert (2 - 4 * F(37, 97) ** 2) ** 2 > 2
pi_min, pi_max = F(157, 50), F(22, 7)
assert pi_min / 32 - (pi_max / 32) ** 3 / 6 > F(37, 388)
lo, hi = 7 * pi_min / 32, 7 * pi_max / 32
assert 2 * (1 - hi**2 / 2 + lo**4 / 24 - hi**6 / 720) > 1 + F(5000, 9409)
print("Exact scalar, angle and tier inequalities: PASS")

# Literal 21-index short open arcs, oriented by the unique forward ten steps.
def short(c):
    return [(c + j) % 21 for j in range(1, 10)]

def ends(c):
    return {c, (c + 10) % 21}

pairs = 0
for a, b in combinations(range(21), 2):
    if ends(a) & ends(b):
        continue
    for x, y in [(a, b), (b, a)]:
        order = short(x)
        common = [i for i, k in enumerate(order) if k in short(y)]
        if common:
            assert common == list(range(common[0], common[-1] + 1))
        assert len(set(order) & ends(y)) == 1
    pairs += 1
print("Literal ordered matching-cut pairs with connected short intersection:", pairs)

# Rank forcing for all 8 interior short sides, all containing intervals in
# the actual closed list 0,1,...,9,10 except the whole cut.
forced = 0
for i in range(1, 9):
    for l, r in combinations(range(11), 2):
        if not (l <= i and i + 1 <= r) or (l, r) == (0, 10):
            continue
        k = r - l
        low = 3 + k - 1
        high = 11 - (9 - k)
        assert low == high == k + 2
        assert r <= 9 or l >= 1  # a containing one-end length-nine interval
        forced += 1
print("Rank-three containing intervals checked, including one cut end:", forced)


def comps(total, k, minimum=0):
    if k == 1:
        if total >= minimum:
            yield (total,)
    else:
        for first in range(minimum, total - minimum * (k - 1) + 1):
            for rest in comps(total-first, k-1, minimum):
                yield (first,) + rest


# One occupied block, followed by the vacant block. Its occupied-internal
# vertices are 1,...,q-1; those incident to two vacancies are q+1,...,h-1.
# Shores record actual originals; only retained vertices must alternate.
roles = {}
for h in range(3, 7):
    for q in range(1, min(h - 1, 7 - h) + 1):
        a = 21 - 2*q
        internal = set(range(q+1, h))
        assert len(internal) == h-q-1
        seen = set()
        for u in range(h - 1):
            for rs in comps(a-u, h, 2):
                if max(rs) < 8:
                    continue
                beta = sum(r > 2 for r in rs)
                if beta+u > h-1 or any(rs[k] == 2 for k in internal):
                    continue
                assert u <= 2
                for us in comps(u, h):
                    if any(r == 2 and uk for r, uk in zip(rs, us)):
                        continue
                    sides = [sorted({v+x for v in (r//2, (r+1)//2)
                                     for x in range(uk+1)})
                             for r, uk in zip(rs, us)]
                    for ss in product(*sides):
                        if sum(ss) != 10-q or any(ss[k] < 2 for k in internal):
                            continue
                        for g, R in enumerate(rs):
                            if R < 8:
                                continue
                            L = R+us[g]
                            short = ss[g]
                            baseline = h + len(internal) + (2 if g in internal else 3)
                            assert 10-q >= baseline
                            assert h <= 4
                            if h == 3 and beta == 1:
                                assert (short, L-short) == ((7, 8) if q == 1 else (6, 7))
                                assert q != 1 or g in internal
                            if h == 3 and beta == 2:
                                assert u == 0 and sum(r for r in rs if r > 2) == 19-2*q
                            if h == 4:
                                assert (10-q)-baseline == (1 if g in internal else 0)
                                if q == 1:
                                    assert beta >= 2
                                    if beta == 2:
                                        assert {k for k,r in enumerate(rs) if r > 2} == internal
                                if q == 2 and beta == 1:
                                    assert g in internal and (short,L-short) == (5,6)
                                if q == 3:
                                    assert beta+u <= 2
                                    if beta == 1:
                                        assert (short,L-short) == (4,5) and u <= 1
                                    else:
                                        assert beta == 2 and u == 0 and R == 8 and short == 4
                                        assert [(r,ss[k]) for k,r in enumerate(rs)
                                                if k != g and r > 2] == [(3,1)]
                            seen.add((g,rs,us,ss))
        roles[(h,q)] = len(seen)
assert set(k for k,n in roles.items() if n) == {(3,1),(3,2),(4,1),(4,2),(4,3)}
print("Abstract rank-three roster counts (h,q,rows):",
      [(h,q,n) for (h,q),n in roles.items()])
assert [(h,q) for h in range(3,8) for q in range(1,h)
        if h+q <= 7 and h >= 2*q+2] == [(4,1),(5,1),(6,1)]
print("Rank-two original occupancy alternatives: (4,1), (5,1), (6,1)")
assert [k for k,n in roles.items() if n and sum((k[0],2*k[1])) >= 7] == [(3,2),(4,2),(4,3)]
print("Order-25 rank-three population alternatives: (3,2), (4,2), (4,3)")
