#!/usr/bin/env python3
"""Finite original-role diagnostics, not a geometric verification."""
from itertools import combinations, product
from math import comb

# On the four original jumps in cyclic order, break the adjacency
# at the only long component (component zero).
max_nu_less_double = 0
for chosen in product((0, 1), repeat=4):
    consecutive = sum(chosen[j]*chosen[j+1] for j in range(3))
    max_nu_less_double = max(max_nu_less_double, sum(chosen)-consecutive)
assert max_nu_less_double == 2

# At a bare edge, the two possible cut-exit pairs respectively
# require these two reciprocal arm pairs. Missing a predicate
# cannot yield a case with two exits but fewer than four full arms.
reciprocal = 0
for x_A, x_B, y_A, y_B in product((0, 1), repeat=4):
    first = x_A and y_B
    second = x_B and y_A
    if first and second:
        reciprocal += 1
        assert (x_A,x_B,y_A,y_B) == (1,1,1,1)
assert reciprocal == 1

# Failure labels: (jump, component, one of its two active ends).
# Long component zero is incident only at the first and last jumps.
failure_slots = [(j,h,s) for j in range(4) for h in (j,(j+1)%4) for s in range(2)]
supports = 0
for w in range(3):
    for failures in combinations(failure_slots,w):
        supports += 1
        long_count = sum(h == 0 for j,h,s in failures)
        bare_match = sum(
            {s for j,h,s in failures if h == bare} == {0,1}
            for bare in (1,2,3)
        )
        cross_match = int(w==2 and failures[0][0]==failures[1][0]
                          and failures[0][1]!=failures[1][1])
        assert long_count + bare_match + cross_match <= w

# Unit richness bounds all loss counts. Maximize the complete estimate.
max_d = {}
for n in (25,26):
    F = n-22
    for b,w,i in product(range(3),repeat=3):
        if b+w+i > 2:
            continue
        assert not i or w < 2
        bound = (13+w+2*b)+2*F+w+comb(i,2)
        assert bound <= 17+2*F <= n
        max_d[n] = max(max_d.get(n,0),bound)
assert max_d == {25:23,26:25}
print("maximum exceptional jumps minus double-exception actual bare adjacencies:", max_nu_less_double)
print("reciprocal patterns with both candidate arm pairs available:", reciprocal)
print("failed-arm patterns checked:", supports)
print("order and largest original third-rank count:", sorted(max_d.items()))
