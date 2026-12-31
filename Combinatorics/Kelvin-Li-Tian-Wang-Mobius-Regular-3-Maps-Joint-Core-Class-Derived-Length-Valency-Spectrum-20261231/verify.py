#!/usr/bin/env python3
"""Supplement: exact homogeneous commutators in cube-killed word algebra."""
from collections import defaultdict

def mul(a,b):
    c=defaultdict(int)
    for u,x in a.items():
        for v,y in b.items():
            w=u+v
            if 'XXX' in w or 'YYY' in w or 'ZZZ' in w:
                continue
            c[w]=(c[w]+x*y)%3
    return {w:k for w,k in c.items() if k}

def comm(a,b):
    c=defaultdict(int,mul(a,b))
    for w,k in mul(b,a).items():
        c[w]=(c[w]-k)%3
    return {w:k for w,k in c.items() if k}

def key(w):
    return tuple({'X':2,'Y':1,'Z':0}[ch] for ch in w)

p=[{'X':1},{'Y':1},{'Z':1}]
for i in range(5):
    leaders=[max(a,key=key) for a in p]
    assert len(set(leaders))==3
    assert all(len(w)==2**i for w in leaders)
    if i>=2:
        assert all(w[0]=='X' and w[-1]=='Z' for w in leaders)
    print(i,2**i,','.join(str(len(a)) for a in p),','.join(leaders),','.join(str(a[w]) for a,w in zip(p,leaders)))
    if i<4:
        p=[comm(p[1],p[2]),comm(p[2],p[0]),comm(p[0],p[1])]
print('PASS through derived level four, degree sixteen')
