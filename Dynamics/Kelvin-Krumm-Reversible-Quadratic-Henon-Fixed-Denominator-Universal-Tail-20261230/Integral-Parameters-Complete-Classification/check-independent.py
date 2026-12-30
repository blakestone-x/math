#!/usr/bin/env python3
from itertools import product
from collections import Counter
from math import isqrt
N=set(product(range(-6,7),repeat=2))
def cyc(s,d,T):
    w=[]
    for _ in range(len(N)):
        w.append(s)
        x,y=s
        s=(y,y*y-T-d*x)
        if s not in N:return None
        if s==w[0]:return min(tuple(w[i:]+w[:i]) for i in range(len(w)))
    return None
C=Counter(); profiles={}
for d in (-1,1):
    for T in range(-1,49):
        cycles={c for s in N if (c:=cyc(s,d,T)) is not None}
        C['cycles']+=len(cycles)
        C['points']+=sum(map(len,cycles))
        C['states']+=len(N)
        profiles[d,T]=sum(map(len,cycles))
        assert all(len(c)<=4 for c in cycles)
assert C=={'cycles':61,'points':131,'states':16900}
assert max(n for (d,T),n in profiles.items() if d==-1)==4
assert max(n for (d,T),n in profiles.items() if d==1)==7
assert [T for (d,T),n in profiles.items() if d==1 and n==7]==[1]
print('PASS',dict(C), 'maxima -1:4,+1:7; unique seven at T=1')
