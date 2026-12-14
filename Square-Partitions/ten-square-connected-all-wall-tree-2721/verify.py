#!/usr/bin/env python3
"""Verify all convex-body covers for ten cyclic wall runs. Standard library only."""
import argparse,base64,gzip,hashlib,json,sys
from functools import lru_cache
from itertools import combinations,product
from pathlib import Path
from math import isqrt
Nv=10
Scale=10**6
pairs=tuple(combinations(range(Nv),2))
basis={e:1<<k for k,e in enumerate(pairs)}
normals=((0,-1),(1,0),(0,1),(-1,0))

def dihedral(n):
    return tuple(tuple((m*i+t)%n for i in range(n)) for m,t in product((1,-1),range(n)))

def words_gen():
    for pos in combinations(range(Nv),4):
        w=tuple(int(i in pos) for i in range(Nv))
        if w==min(tuple(w[i] for i in p) for p in dihedral(Nv)):
            yield w
words=tuple(words_gen())
assert len(words)==16

@lru_cache(None)
def triang(i,j):
    if j==i+1:
        return (basis[i,j],)
    return tuple(basis[i,j]|a|b for k in range(i+1,j)
                    for a in triang(i,k) for b in triang(k,j))
all_masks=triang(0,Nv-1)
assert len(all_masks)==len(set(all_masks))==1430
assert all(x.bit_count()==17 for x in all_masks)

def canonical_masks(w):
    stabilizer=[p for p in dihedral(Nv) if tuple(w[i] for i in p)==w]
    maps=[tuple(basis[tuple(sorted((p[i],p[j])))] for i,j in pairs) for p in stabilizer]
    def to(g,pm):
        return sum(pm[k] for k in range(len(pairs)) if (g>>k)&1)
    return tuple(g for g in all_masks if g==min(to(g,pm) for pm in maps))

def walls(w):
    k=0; hit=[[] for _ in range(4)]
    for i,z in enumerate(w):
        for j in range(z+1):hit[(k+j)%4].append(i)
        k+=z
    assert k==4 and all(hit)
    return hit

def convex_hull(points):
    dots=sorted(set(map(tuple,points)))
    assert dots and all(len(t)==2 and all(type(z) is int for z in t) for t in dots)
    if len(dots)<=2:return dots
    def turn(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
    def scan(seq):
        out=[]
        for x in seq:
            while len(out)>=2 and turn(out[-2],out[-1],x)<=0:out.pop()
            out.append(x)
        return out[:-1]
    return scan(dots)+scan(reversed(dots))

def verify(n,encoded):
    compressed=base64.b64decode(encoded,validate=True)
    raw=gzip.decompress(compressed)
    data,pool=json.loads(raw)
    word=tuple(data); assert word==words[n]
    hs=walls(word); masks=canonical_masks(word); remaining=set(masks)
    worst=10**30
    for rec in pool:
        assert len(rec)==Nv
        bodies=tuple(convex_hull(r) for r in rec)
        assert all(bodies)
        areas=[sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(T,T[1:]+T[:1]))
                for T in bodies]
        assert all(s>=0 for s in areas)
        wall=sum(max(u*a+v*b for i in ids for a,b in bodies[i])
                 for (u,v),ids in zip(normals,hs))
        score=sum(isqrt(s//5) for s in areas)-wall
        assert score>=4230000
        worst=min(worst,score)
        compat=0
        for i,j in pairs:
            if max((a-c)**2+(b-d)**2 for (a,b) in bodies[i] for (c,d) in bodies[j])<=Scale**2:
                compat|=basis[i,j]
        remaining={g for g in remaining if (compat&g)!=g}
    assert not remaining
    return n,"".join(map(str,word)),len(masks),len(pool),worst,hashlib.sha256(raw).hexdigest(),hashlib.sha256(compressed).hexdigest(),hashlib.sha256((encoded+'\n').encode()).hexdigest()

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--stream",action="store_true")
    p.add_argument("--base",type=Path,default=Path(__file__).resolve().parent if '__file__' in globals() else Path.cwd())
    opt=p.parse_args()
    if opt.stream:
        acc=[]
        for line in sys.stdin:
            line=line.rstrip("\n")
            if line.startswith("CHECK "):
                n=int(line.split()[1])
                print("verified",*verify(n,"".join(acc)),flush=True)
                acc=[]
            elif line=="STOP":break
            else:acc.append(line)
    else:
        for n in range(len(words)):
            data=(opt.base/f"body-{n:02}.b64").read_text().strip()
            print("verified",*verify(n,data),flush=True)
