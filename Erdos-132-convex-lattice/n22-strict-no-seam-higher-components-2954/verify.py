#!/usr/bin/env python3
"""Rational guards and original supported-path index ledgers for 2954."""
from fractions import Fraction as F
from itertools import combinations, permutations

assert 3 + 10 * 23 > 22 * 21 // 2
assert F(16, 75) > F(21, 100)
assert 7770**2 < 279**2 * 903
assert F(3, 15**2) < F(3, 25)**2
assert F(11, 10)**2 * 15**2 / 3 > F(19, 2)**2
assert (F(11, 10) + F(3, 25))**2 < 2
assert 13 * F(3, 25) + F(22, 7) * F(11, 10) < 4 * F(7, 5)
tau0 = F(8, 25)
assert 1 - tau0**2 / 2 + tau0**4 / 24 < F(21, 22)
assert F(7, 5)**2 < 2 and F(17, 10)**2 < 3
assert F(7, 5) * (1 - tau0**2 / 3) > F(4, 3)
assert 409 * F(3, 25) < 32 * F(17, 10)
print("22-site palette, angle, scale and perimeter guards: exact")

def eligible(B):
    return {(l, t) for l, t in combinations(range(B), 2) if t-l >= 8}

ends = {B: set().union(*map(set, eligible(B))) for B in (11, 12)}
assert ends[11] == {0, 1, 2, 8, 9, 10}
assert ends[12] == {0, 1, 2, 3, 8, 9, 10, 11}
assert max(abs(l-L) + abs(t-T)
           for l, t in eligible(11) for L, T in eligible(11)) <= 4
p5s = []
for seq in permutations(sorted(ends[11]), 5):
    if not all(tuple(sorted(e)) in eligible(11) for e in zip(seq, seq[1:])):
        continue
    if seq[0] > 2:
        seq = tuple(10-i for i in seq)
    p5s.append(seq)
    assert set(seq[::2]) == {0, 1, 2}
    assert set(seq[1::2]) == {9, 10}
    assert seq.index(2) in (0, 4)
    assert abs(seq[0]-seq[4]) + abs(seq[1]-seq[3]) <= 3
assert p5s
print("11-site eligible five-path assignments (before symmetry):", len(p5s))

assert not any({tuple(sorted((s,0))), tuple(sorted((s,11)))} <= eligible(12)
               for s in range(1, 11))
seats = ends[12] - {0, 11}
assert 3 in seats and not any(3 in e and set(e) <= seats for e in eligible(12))
perfect = []
for perm in permutations(range(8, 12)):
    if all((k, t) in eligible(12) for k, t in enumerate(perm)):
        assert sum(t-k for k, t in enumerate(perm)) == 32
        assert perm == (8, 9, 10, 11)
        perfect.append(perm)
assert len(perfect) == 1
print("12-site endpoint obstructions and ordinal perfect matching: exact")

for i, u in ((0,0), (1,0), (2,0), (0,1), (1,1)):
    B = 13-i
    j = 2+u+i
    matched = B-j
    assert u + matched + B-1 + 3*i == 23
    assert matched == {(0,0):11, (1,0):9, (2,0):7, (0,1):10, (1,1):8}[i,u]
print("equality roster: five exact original pin/hidden profiles")
