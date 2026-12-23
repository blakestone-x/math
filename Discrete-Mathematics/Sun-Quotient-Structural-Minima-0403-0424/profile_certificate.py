#!/usr/bin/env python3
"""Exact profile obstruction for H x C2, H = S4 equal-sign S3.

Enumerates all integer 4-by-4 nonvertical-triple profiles for each layer.
Only stdlib; no search heuristic, finite solver, numerical tolerance or
assumption on z-coordinates of exceptional holes. See companion manuscript.
"""
from itertools import permutations
from collections import defaultdict

P = list(permutations(range(4)))
def parity(p):
    return sum(p[i] > p[j] for i in range(4) for j in range(i+1,4)) % 2

EVEN = [p for p in P if parity(p)==0]
ODD = [p for p in P if parity(p)==1]
TRANSLATIONS = [tuple(i ^ h for i in range(4)) for h in range(4)]

def profiles(perms, holes):
    target = [(0,3) if holes.get(p,0)==0 else (3-holes[p],)
              for p in perms]
    incidence = [[i for i,p in enumerate(perms) if p[a]==b]
                 for a in range(4) for b in range(4)]
    remain = [4]*12
    sums = [0]*12
    v = [0]*16
    out = []
    def dfs(j):
        if j==16:
            assert all(sums[i] in target[i] for i in range(12))
            out.append(tuple(v))
            return
        hit = incidence[j]
        for i in hit:
            remain[i] -= 1
        for x in range(4):
            if all(any(sums[i]+x <= t <= sums[i]+x+3*remain[i]
                       for t in target[i]) for i in hit):
                v[j] = x
                for i in hit:
                    sums[i] += x
                dfs(j+1)
                for i in hit:
                    sums[i] -= x
        for i in hit:
            remain[i] += 1
    dfs(0)
    assert len(set(out)) == len(out)
    return out

def mask(v):
    return sum((x % 2) << j for j,x in enumerate(v))

def combine(hole_profiles, even, odd):
    # Interchanging the two ordinary odd layers preserves every test.
    odd_pairs = defaultdict(list)
    for i,o in enumerate(odd):
        for z in odd[i:]:
            total = tuple(x+y for x,y in zip(o,z))
            maximum = tuple(max(x,y) for x,y in zip(o,z))
            odd_pairs[mask(total)].append((total, maximum))
    parity_candidates = survivors = 0
    for h in hole_profiles:
        for e in even:
            total = tuple(x+y for x,y in zip(h,e))
            maximum = tuple(max(x,y) for x,y in zip(h,e))
            even_mask = mask(total)
            # Odd total masks must be all zero or a single cell, determined
            # by whether the exceptional triple is vertical or nonvertical.
            for bit in (-1,*range(16)):
                extra = 0 if bit == -1 else 1 << bit
                for a,b in odd_pairs.get(even_mask ^ extra, ()):
                    parity_candidates += 1
                    if all(2*max(v,w) <= x+y+(i==bit)
                           for i,(v,w,x,y) in
                           enumerate(zip(maximum,b,total,a))):
                        survivors += 1
    return parity_candidates, survivors

if __name__ == "__main__":
    even = profiles(EVEN,{})
    odd = profiles(ODD,{})
    print("ordinary profiles",len(even),len(odd))
    assert (len(even),len(odd)) == (249,249)
    patterns = [
        ("111", {TRANSLATIONS[0]:1,TRANSLATIONS[1]:1,TRANSLATIONS[2]:1},
         (12,19968,0)),
        ("21", {TRANSLATIONS[0]:2,TRANSLATIONS[1]:1},(8,8640,0)),
    ]
    for name,holes,expected in patterns:
        ps = profiles(EVEN,holes)
        counts = (len(ps),*combine(ps,even,odd))
        print("hole pattern",name,"profiles/parity/survivors",*counts)
        assert counts == expected
    print("PASS: both exhaustive exceptional-hole profiles excluded")

