"""Exact regression checks, not a substitute for the proof."""
from fractions import Fraction as F
from itertools import combinations
from random import Random
rng=Random(20261231)
# Q^{2-r/3} bound after cubing and eliminating radicals.
count=0
for b in range(2,101):
    for j in range(1,b):
        p=F(j,b); q=1-p; Q=p**3+q**3
        assert (p**2+q**2)**2<=Q
        for r in (1,2,3):
            assert (p**(6-r)+q**(6-r))**3<=Q**(6-r)
            count+=1
print(f"PASS {count} exact squared conditional moment and nesting comparisons")
count=0
for k in range(1,101):
    for c in range(k+1):
        for h in range(k-c+1):
            s=2*c+h
            # 12*(c²/2+2ch/3+h²/6) <= 12*k*s/4.
            assert 6*c*c+8*c*h+2*h*h<=3*k*s
            count+=1
print(f"PASS {count} overlap-geometry triples")
count=0
for k in range(1,21):
    triples=[((i,j),(i,k+j),(k+i,k+j))
             for i in range(k) for j in range(i+1,k)]
    for _ in range(100):
        U=set(rng.sample(range(2*k),rng.randrange(2*k+1)))
        c=sum(i in U and k+i in U for i in range(k))
        h=len(U)-2*c
        R=sum(a in U and b in U for T in triples for a,b in T)
        assert R<=3*c*(c-1)//2+2*c*h+h*(h-1)//2
        assert 4*R<=3*k*len(U)
        count+=1
print(f"PASS {count} sampled literal crossing shared-edge sets")
