#!/usr/bin/env python3
"""Exact finite checks supporting, but not replacing, the deterministic proof."""
from fractions import Fraction as F
from itertools import combinations_with_replacement, combinations
from math import comb

def H(paths, d):
    return sum(next(path[t] for t in range(len(path))
                    if sum(other[t] for k, other in enumerate(paths) if k != i) <= d)
               for i, path in enumerate(paths))

palette = [F(i,4) for i in range(5)]
paths = [(F(1), *reversed(vals), F(0))
         for vals in combinations_with_replacement(palette, 3)]
cases = 0
for d in [F(1,5), F(1,2), F(3,4), F(9,10)]:
    pair = {(i,j):1+d-H((paths[i],paths[j]),d)
            for i in range(len(paths)) for j in range(i,len(paths))}
    assert all(v >= 0 for v in pair.values())
    for k in (3,4):
        for inds in combinations_with_replacement(range(len(paths)),k):
            hs=H(tuple(paths[i] for i in inds),d)
            ds=1+d-hs
            assert ds >= 0
            pairdef=sum(pair[(inds[i],inds[j])] for i,j in combinations(range(k),2))
            assert ds/(1-d)+pairdef/((k-2)*d) >= 1
            cases += 1

# User audit example and perturbation derivative.
N=3;p=F(1,2);d=F(9,10)
w=[comb(N,k)*p**k*(1-p)**(N-k) for k in range(N+1)]
assert w[2] >= (1-d)/d * 3*w[3]
assert w[1]+(1+d)*w[2]+2*d*w[3] == F(21,16)
assert w[1]+(1+d)*(w[2]+w[3]) == F(53,40)
# Strictly improving perturbation whenever p>d, for a rational sample.
p=F(4,5);d=F(1,2);b=F(1,10)
w2=3*p*p*(1-p);w3=p**3
deriv=-2*w2*b*d+3*w3*(2*b*(1-d)-b*b)
assert deriv>0
print(f"Deterministic subset inequalities: {cases} exact cases passed.")
print("User example and strict perturbation derivative passed.")
