#!/usr/bin/env python3
"""All 16 hexagonal-wheel wall-word orbits; 15 explicit polygon exclusions."""
from math import isqrt
from itertools import product
from pathlib import Path
import json

D=10**6
GOAL=(0,1,1,0,1,1)
NEXT=[1,2,3,4,5,0]
PREV=[5,0,1,2,3,4]
def hull(P):
    assert P and all(len(p)==2 and all(type(x)==int for x in p) for p in P)
    P=sorted(set(map(tuple,P)))
    if len(P)<3:return P
    def side(points):
        res=[]
        for x,y in points:
            while len(res)>=2:
                a,b=res[-2];c,d=res[-1]
                if (c-a)*(y-b)>(d-b)*(x-a):break
                res.pop()
            res.append((x,y))
        return res[:-1]
    return side(P)+side(P[::-1])

def bound(c,body,b,i=-1,s=0):
    # c[j] corners in the jth consecutive wall interval.
    G=[(PREV[j],j) for j in range(6)]+[(j,6) for j in range(6)]
    K=[hull(P) for P in body]
    assert len(K)==7
    for e,(p,q) in enumerate(G):
        cap=b+(D*s if e==i else 0)
        assert cap>=0
        for x,y in K[p]:
            for u,v in K[q]:
                assert (x-u)**2+(y-v)**2<=cap*cap
    walls=[[] for _ in range(4)]
    start=0
    for j,h in enumerate(c):
        for k in range(start,start+h+1):
            walls[k%4].extend((-y,x,y,-x)[k%4] for x,y in K[j])
        start+=h
    result=-sum(max(w) for w in walls)
    for P in K:
        r=sum(x*v-y*u for (x,y),(u,v) in zip(P,P[1:]+P[:1]))
        assert r>=0
        result+=isqrt((2*r)//7)
    return result

def wall_patterns(verbose=False):
    def canonical(c):
        return min(r[j:]+r[:j] for r in (c,c[::-1]) for j in range(6))
    words={canonical(c) for c in product(range(5),repeat=6) if sum(c)==4}
    assert len(words)==16
    words.remove(GOAL)
    data=json.loads(Path(__file__).with_name("walls.json").read_text())
    scores=[]
    for key,body in data:
        c=tuple(map(int,key))
        words.remove(c)
        scores.append(bound(c,body,D))
        if verbose:print(key,scores[-1])
    assert not words and min(scores)==3280917 and min(scores)>3280800

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Enable assertions")
    wall_patterns(True)
    print("PASS: 16 wall-word orbits, only 011011 survives; scores in millionths.")
