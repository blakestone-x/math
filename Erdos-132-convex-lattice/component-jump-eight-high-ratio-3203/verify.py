#!/usr/bin/env python3
"""Integer implications of the original ledger; not a geometry test."""
from itertools import product

counts = 0
pin_max = {}
minimum_allowance_max = {}
for h in range(4, 9):
    q = 8-h
    v = h-q
    pin_max[h] = minimum_allowance_max[h] = 0
    for outside, i, j, u, w, b, ell, bare in product(
        range(5), range(5), range(5), range(7), range(7),
        range(7), range(7), range(h)
    ):
        if i+j > outside or j > v:
            continue
        z = v-j
        rho = bare-(z+b+u+i+w+ell)
        if rho <= 0:
            continue
        assert z >= 2*h-12+i
        assert z+u+i+w <= h-2
        assert i <= min(h-2, (10-h)//2) <= 2
        budget = z+u+w//2+2*i
        assert budget <= h-2+i <= 7
        assert budget-7 <= 0
        assert budget-6-h-q <= -7
        pin_max[h] = max(pin_max[h], i)
        minimum_allowance_max[h] = max(minimum_allowance_max[h], budget)
        counts += 1
assert pin_max == {4:2, 5:2, 6:2, 7:1, 8:1}
assert minimum_allowance_max == {4:4, 5:5, 6:6, 7:6, 8:7}
assert all(n-(8+2*(h-1)+2*(8-h)) <= 4 for n in (25,26) for h in range(4,9))
print("original unit allocations:", counts)
print("pin maxima by component count:", sorted(pin_max.items()))
print("minimum allowances before subtraction:", sorted(minimum_allowance_max.items()))
print("strict-minimum allowance <= 0; equality allowance <= -7")
