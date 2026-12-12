"""Exact ten-core test on Amit–Claude g7-v3 data. Python 3 standard library."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import json

def load(name, digest):
    raw = Path(name+'.json').read_bytes().strip()+b'\n'
    assert sha256(raw).hexdigest() == digest
    return json.loads(raw)

P = load("L10","ae2ce2f61f579ad1b9f4ea3bb827a7bbd501d2bfcc6f9f46d68627588f4b921d")["patterns"]
S = load("solutions","3c5a979909108500d848d1a60d9e1c042e7900610e41a8e20760d3be13429f43")
assert len(P)==len(S)==228
V = range(10)
pairs = list(combinations(V,2))

def value(f,x):
    result = F(0)
    for c in reversed(f):
        result = result*x+c
    return result

@lru_cache(None)
def roots(f):
    # Degree-many disjoint sign changes account for every root.
    n = 1
    while n <= 2**16:
        cuts = [F(i,n) for i in range(128*n+1)]
        vals = [value(f,x) for x in cuts]
        brackets = [(a,b) for a,b,v,w in zip(cuts,cuts[1:],vals,vals[1:]) if v*w<0]
        if len(brackets)==len(f)-1:
            break
        n *= 2
    assert len(brackets)==len(f)-1
    result = []
    for a,b in brackets:
        for _ in range(140):
            m = (a+b)/2
            v = value(f,m)
            assert v
            if v*value(f,a)<0:
                b = m
            else:
                a = m
        result.append((a,b))
    return result

def plus(a,b):
    return (a[0]+b[0],a[1]+b[1])

def minus(a,b):
    return (a[0]-b[1],a[1]-b[0])

def times(a,b):
    cs = [x*y for x in a for y in b]
    return min(cs),max(cs)

def iv(c):
    return c,c

def bound(p,ab):
    r = iv(F(0))
    for c in reversed(p):
        r = plus(times(r,ab),iv(c))
    return r

def area_zero(x,y,z,f):
    # Test (x+y-z)^2 - 4xy modulo monic f.
    n = len(x)
    v = [a+b-c for a,b,c in zip(x,y,z)]
    r = [F(0)]*(2*n-1)
    for i in range(n):
        for j in range(n):
            r[i+j] += v[i]*v[j]-4*x[i]*y[j]
    for k in range(len(r)-1,n-1,-1):
        for j in range(n):
            r[k-n+j] -= r[k]*f[j]
    return not any(r[:n])

def classify(pattern,f,L,ab):
    d = [bound(p,ab) for p in L]
    assert all(a>0 for a,b in d)
    assert all(b<c or a>e for (a,b),(c,e) in combinations(d,2))
    c = {(a,b):k for (a,b),k in zip(pairs,pattern)}
    if any(area_zero(L[c[i,j]],L[c[i,k]],L[c[j,k]],f)
           for i,j,k in combinations(V,3)):
        return 'collinear'
    D = [[iv(F(0)) for _ in V] for _ in V]
    for (i,j),k in c.items():
        D[i][j] = D[j][i] = d[k]
    # Dot products against two independent directions: invertible planar map.
    B = [tuple(minus(plus(D[0][i],D[0][j]),D[i][j]) for j in (1,2)) for i in V]
    def orient(i,j,k):
        a,b = B[i]; u,v = B[j]; x,y = B[k]
        l,h = minus(times(minus(u,a),minus(y,b)),times(minus(v,b),minus(x,a)))
        assert h<0 or l>0
        return 1 if l>0 else -1
    if sum(len({orient(i,j,k) for k in V if k not in (i,j)})==1
           for i,j in pairs)!=10:
        return 'interior'
    top = max(range(len(d)),key=lambda k:d[k][0])
    edges = [ij for ij,k in c.items() if k==top]
    cover = next(m for m in range(1,11)
                 if any(all(a in A or b in A for a,b in edges) for A in combinations(V,m)))
    assert cover>=4
    return ('strict', len(d), cover)

counts = Counter()
for pattern,sols in zip(P,S):
    for row in sols:
        if row['f'] is None:
            F0 = (F(0),F(1))
            L = [(F(c),) for c in row['lengths']]
            boxes = [iv(F(0))]
        else:
            F0 = tuple(map(F,row['f']))
            L = [tuple(map(F,v)) for v in row['lengths']]
            boxes = roots(F0)
        assert len(pattern)==45 and set(pattern)==set(range(len(L)))
        assert F0[-1]==1 and all(len(p)==len(F0)-1 for p in L)
        for ab in boxes:
            counts[classify(pattern,F0,L,ab)] += 1
assert sum(counts.values())==282
print(len(P),'patterns;',sum(counts.values()),'root-labelled solutions')
for k,v in counts.items():print(k,v)
