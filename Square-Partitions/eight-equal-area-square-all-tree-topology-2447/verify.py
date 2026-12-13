#!/usr/bin/env python3
"""Coverage of eight-tip tree types of arbitrary branch valence by compatible polygon lists."""
from math import isqrt
from itertools import combinations,product
from pathlib import Path
import json

D=10**6
ALT=(0,1)*4
COX=((0,2),(0,4),(0,6),(2,4),(4,6))
PAIRS=list(combinations(range(8),2))
RIM={(i,j) for i,j in PAIRS if j-i in (1,7)}

def dissections():
    def cross(p,q):
        a,b=p;c,d=q
        return a<c<b<d or c<a<d<b
    return [t for k in range(6) for t in combinations([p for p in PAIRS if p not in RIM],k)
            if not any(cross(p,q) for p,q in combinations(t,2))]

def words():
    raw=[c for c in product(range(5),repeat=8) if sum(c)==4]
    assert len(raw)==330
    def canon(c):
        return min(d[i:]+d[:i] for d in (c,c[::-1]) for i in range(8))
    return sorted(set(map(canon,raw)))

def key(c,t):
    values=[]
    for s in (-1,1):
        for r in range(8):
            m=[(i*s+r)%8 for i in range(8)]
            if all(c[m[i]]==c[i] for i in range(8)):
                values.append(tuple(sorted(tuple(sorted((m[i],m[j]))) for i,j in t)))
    return min(values)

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

def compatible(c,body):
    K=[hull(P) for P in body]
    assert len(K)==8
    possible={(i,j) for i,j in PAIRS if all((x-u)**2+(y-v)**2<=D*D
              for x,y in K[i] for u,v in K[j])}
    assert RIM<=possible
    walls=[[] for _ in range(4)];s=0
    for i,h in enumerate(c):
        for k in range(s,s+h+1):
            walls[k%4].extend((-y,x,y,-x)[k%4] for x,y in K[i])
        s+=h
    score=-sum(max(w) for w in walls)
    for P in K:
        area2=sum(x*v-y*u for (x,y),(u,v) in zip(P,P[1:]+P[:1]))
        assert area2>=0
        score+=isqrt(area2//4)
    return score,possible

def main():
    if not __debug__:raise RuntimeError('Enable assertions')
    C=words();T=dissections()
    assert len(C)==29 and len(T)==903 and sum(len(t)==5 for t in T)==132
    keys={(c,t):key(c,t) for c in C for t in T}
    types={(c,k) for (c,t),k in keys.items()}
    assert len(types)==18917 and sum(len(k)==5 for c,k in types)==2785
    target=(ALT,key(ALT,COX))
    assert target in types
    data=[]
    for i in range(7):
        block=json.loads(Path(__file__).with_name("polygons-%d.json"%i).read_text())
        assert len(block)==25
        data.extend(block)
    excluded=set();scores=[]
    for word,body in data:
        c=tuple(map(int,word));assert c in C
        score,G=compatible(c,body)
        assert score>=3598109
        scores.append(score)
        covered={(c,keys[c,t]) for t in T if set(t)<=G}
        assert covered
        excluded.update(covered)
    assert types-excluded=={target}
    alt=sum(c==ALT and len(k)==5 for c,k in types)
    print("330 wall words, 29 word orbits, 132 triangulations, 2785 triangulation types.")
    print("Alternating word:",alt,"triangulation types. Excluded:",alt-1)
    print("All 903 noncrossing subsets, including incomplete:",len(types),"joint types.")
    print("Body lists",len(scores),"minimum score in millionths",min(scores))
    print("PASS:",len(excluded),"exclusions; only alternating Cox incidence survives.")

if __name__=='__main__':main()
