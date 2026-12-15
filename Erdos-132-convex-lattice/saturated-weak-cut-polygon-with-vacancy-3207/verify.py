#!/usr/bin/env python3
"""Exact scalar and original-roster implications for the saturated cut proof."""

from fractions import Fraction as F
from itertools import product

# sqrt(5)>11/5 proves (3-sqrt(5))/8<1/10.
assert F(11,5)**2 < 5 and (3-F(11,5))/8 == F(1,10)
def f(x):
    return x*(1-x*x)
assert f(F(1,2)) > F(9,160)
assert f(F(97,100)) > F(9,160)
assert F(97,50)**2 > 2 and (F(97,50)**2-2)**2 > 3
assert F(47,50)**2 < F(9,10) and 1+F(47,50) == F(97,50)

# Test all like-run locations: with one strictly intermediate original
# mate, at most one extreme is among the original terminal-spoke sites.
hidden_positions = 0
for R in range(8, 21):
    ends = {0, 1, R-2, R-1}
    for pivot in range(1,R-1):
        hidden_positions += 1
        assert len({pivot-1,pivot+1} & ends) <= 1

# The two terminal arm pairs remain distinct even when both cut lists
# are singleton. For two cuts the list ends are different.
for l in (1,2):
    start = {("W","Z1"),("R","G1")}
    end = {("N",f"Z{l}"),("S",f"G{l}")}
    assert not start & end

role_counts = {}
max_cap = {}
present = set()
for n in (25,26):
    s0 = n-22
    for h in range(3,8):
        for q in range(1,h):
            if h+q>8:
                continue
            for g,beta,u,b,i,j in product(
                range(q,6), range(1,h+1), range(7), range(7),
                range(5), range(5)
            ):
                if j > min(h-q,s0-i):
                    continue
                # Original unit richness even before the two-arm theorem.
                if j+2*q-g-beta-u-b-i < 1:
                    continue
                assert b <= 4
                # w>=2q after both terminal-arm tests.
                if j < g+beta+u+b+i+1:
                    continue
                assert i == 0
                assert q in (1,2) and g in (1,2)
                assert b < h-q  # at least one full vacancy
                if q==2:
                    assert (n,h,g,beta,u,b,j)==(26,6,2,1,0,0,4)
                    role,cap="q2-singletons",10+2+3*s0
                elif g==2:
                    assert (n,beta,u,b,j)==(26,1,0,0,4)
                    role,cap="q1-two-cuts",6+2+3*s0
                elif u==0:
                    assert beta+b <= 2
                    role,cap="q1-no-hidden",5+2*beta+2*b+3*s0
                else:
                    assert (n,beta,u,b,j)==(26,1,1,0,4)
                    role,cap="q1-one-hidden",5+6+2+1+3*s0
                assert cap <= n
                present.add(role)
                role_counts[role] = role_counts.get(role,0)+1
                max_cap[role] = max(max_cap.get(role,0),cap)
assert present == {"q2-singletons","q1-two-cuts","q1-no-hidden","q1-one-hidden"}
assert max_cap == {"q2-singletons":24,"q1-two-cuts":20,"q1-no-hidden":21,"q1-one-hidden":26}
print("strict rational angular checks passed")
print("possible original hidden pivots checked:", hidden_positions)
print("relaxed original role counts:", sorted(role_counts.items()))
print("maximum original d-pair bounds:", sorted(max_cap.items()))
