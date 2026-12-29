#!/usr/bin/env python3
"""Finite sanity checks only; the mathematical proof does not depend on these."""
from itertools import product, combinations
from collections import Counter

def code(w, b, bad):
    pairs = list(combinations(range(b), 2))
    first = {}
    extras = []
    inv = [0]*len(pairs)
    ix = {p:i for i,p in enumerate(pairs)}
    counts = [0]*b
    for t,a in enumerate(w):
        if a in first:
            extras.append((t,a))
        else:
            first[a] = t
        for z in range(a+1,b):
            inv[ix[a,z]] ^= counts[z]&1
        counts[a] += 1
    good = tuple(inv[k] for k,p in enumerate(pairs) if not (bad>>k)&1)
    orientation = tuple(int(first.get(i,-1)<first.get(j,-1))
                        for k,(i,j) in enumerate(pairs) if (bad>>k)&1
                        and i in first and j in first)
    return (tuple(sorted(first)), tuple(extras), good, orientation)

def check_injective(b, n):
    e = b*(b-1)//2
    words = list(product(range(b), repeat=n))
    for bad in range(1<<e):
        seen = {}
        for w in words:
            c = code(w,b,bad)
            if c in seen and seen[c] != w:
                raise AssertionError((b,n,bad,seen[c],w))
            seen[c] = w
    return len(words)*(1<<e)

def balanced_counts(n,b):
    pairs = list(combinations(range(b),2))
    out = Counter()
    for w in product(range(b),repeat=n):
        r=Counter(w)
        if len(r)!=b or any(v<4 or v%2 for v in r.values()):
            continue
        c=code(w,b,0)
        if all(v==0 for v in c[2]):
            out[tuple(r[i] for i in range(b))]+=1
    return dict(sorted(out.items()))

total = 0
for b, limit in [(2,8),(3,7),(4,6)]:
    for n in range(1,limit+1):
        total += check_injective(b,n)
print("injective chunk codes:",total,"word/graph cases")
for n,b in [(8,2),(10,2),(12,3)]:
    print("balanced labeled counts",n,b,balanced_counts(n,b))
print("PASS: finite sanity checks (not an exhaustive proof of the theorem)")
