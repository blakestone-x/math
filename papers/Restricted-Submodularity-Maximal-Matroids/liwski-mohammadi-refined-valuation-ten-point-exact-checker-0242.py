#!/usr/bin/env python3
"""Exact finite corroboration of the ten-point refined-valuation counterexample."""
from itertools import combinations
from collections import Counter
labels = ["a","b","c","d","u1","v1","u2","v2","u3","v3"]
bit = {x:1<<i for i,x in enumerate(labels)}
def mask(*xs): return sum(bit[x] for x in xs)
lines=[];X=[]
for i,(x,y) in enumerate([("a","d"),("a","c"),("c","d")],1):
    u,v=f"u{i}",f"v{i}"
    lines.append(mask("b",x,y,u,v))
    X.extend([mask(x,y,u),mask(x,y,v),mask("b",u,v)])
assert len(set(X))==9
FULL=(1<<10)-1
def close(seed):
    while True:
        m=seed
        for x in X:
            d=x&~seed
            if d and not d&(d-1):
                m|=d
        if m==seed:return m
        seed=m
f=[11]*(FULL+1)
for s in range(FULL+1):
    C=close(s);size=s.bit_count()
    A=C
    while True:
        f[A]=min(f[A],size)
        if not A:break
        A=(A-1)&C
for A,v in enumerate(f):
    expected=A.bit_count() if A.bit_count()<=2 else (
        2 if any(not A&~L for L in lines) else 3)
    assert v==expected
    for i in range(10):
        B=A|(1<<i)
        assert v<=f[B]<=v+1
count=0
for A in range(FULL+1):
    for B in range(FULL+1):
        I=A&B
        if any(not I&~x for x in X):
            assert f[A|B]<=f[A]+f[B]-min(I.bit_count(),2)
            count+=1
assert f[FULL]==3
L,M=lines[:2]
assert f[L]+f[M]==4 and f[L|M]+f[L&M]==5
print("PASS: 1,024 seed closures, exact values, all incremental inequalities,",
      count,"eligible restricted submodular pairs.")
print("Valuation histogram:",dict(sorted(Counter(f).items())))
print("Explicit submodularity violation: 4 < 5.")
