#!/usr/bin/env python3
"""Ordinary 11-vertex, 13-edge, girth-six subcubic leafless exterior check."""
from collections import deque
from itertools import combinations
kernels={
    "K4":list(combinations(range(4),2)),
    "double-double": [(0,1),(0,1),(2,3),(2,3),(0,2),(1,3)],
    "one-loop": [(0,0),(0,1),(1,2),(1,3),(2,3),(2,3)],
    "two-loop": [(0,0),(0,1),(1,2),(1,2),(2,3),(3,3)],
    "three-loop": [(0,1),(0,2),(0,3),(1,1),(2,2),(3,3)]
}

def actual(routes,lengths):
    g=[set() for _ in range(11)]; cursor=4
    for (a,b),s in zip(routes,lengths):
        last=a
        for j in range(s):
            dst=b if j==s-1 else cursor
            cursor+=int(j!=s-1)
            if last==dst or dst in g[last]: return None
            g[last].add(dst);g[dst].add(last);last=dst
    assert cursor==11 and sorted(map(len,g))==[2]*7+[3]*4
    for a in range(11):
        for b in g[a]:
            if b<a:continue
            seen={a}; Todo=[a]
            for _ in range(4):
                step=[]
                for v in Todo:
                    for w in g[v]-seen:
                        if (v,w)==(a,b):continue
                        seen.add(w);step.append(w)
                if b in seen:return None
                Todo=step
    return g

def good(g,omit):
    keep=set(range(11))-set(omit)
    # Verify forest by leaf peeling, separately verify perfect matching.
    rem=keep.copy()
    while rem:
        leaves={i for i in rem if len(g[i]&rem)<=1}
        if not leaves:return False
        rem-=leaves
    rem=keep.copy()
    while rem:
        v=next((i for i in rem if len(g[i]&rem)<=1),None)
        assert v is not None
        ns=g[v]&rem
        if not ns:return False
        rem.remove(v);rem.remove(next(iter(ns)))
    return True

for name,routes in kernels.items():
    passed=0
    for cuts in combinations(range(1,13),5):
        z=(0,*cuts,13)
        g=actual(routes,[b-a for a,b in zip(z,z[1:])])
        if g is None:continue
        passed+=1
        assert any(sum(v>=4 for v in omit)>=2 and good(g,omit) for omit in combinations(range(11),3)), (name,cuts)
    print(name,passed)
