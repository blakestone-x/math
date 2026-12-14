#!/usr/bin/env python3
"""Eight connected chambers, component comparisons and all disk completions."""
from itertools import combinations,combinations_with_replacement as cw,permutations,product
from math import isqrt
from functools import lru_cache
from pathlib import Path
from collections import defaultdict
from hashlib import sha256
import json
D=10**6
HERE=Path(__file__).resolve().parent
TREE='eight-equal-area-square-all-tree-topology-2447'
PIN='af0e1e696a61e4844d5eb4a55c52fc0a7de3e8ae5f26628ce7faa6ad45e5edee'
TABLE={2:(626600,510000),3:(1140000,1020000),4:(1560000,1485000),
       5:(2040000,1970000),6:(2470000,2397000),7:(2973000,2846000),8:(3598109,3448000)}
def diag(s):
 if len(s)==2:return [()]
 ans=[]
 for i in range(1,len(s)-1):
  for a in diag(s[:i+1]):
   for b in diag(s[i:]):
    ans.append(tuple(sorted(a+b+((s[0],s[i],s[-1]),))))
 return ans

def edges(F):
 return {e for t in F for e in combinations(t,2)}

@lru_cache(None)
def disc(k,h):
 if h==0:return set(diag(tuple(range(k))))
 n=k+h-1
 result=set()
 todo=[]
 for F in disc(k,h-1):
  for T in F:todo.append(tuple(sorted((set(F)-{T})|{e+(n,) for e in combinations(T,2)})))
 while todo:
  F=todo.pop()
  if F in result:continue
  result.add(F)
  E=edges(F)
  for T in F:
   if T[2]!=n:continue
   a,b,_=T
   for L in F:
    if L==T or a not in L or b not in L:continue
    c,=set(L)-{a,b}
    if (c,n) in E:continue
    todo.append(tuple(sorted((set(F)-{T,L})|{tuple(sorted((a,c,n))),tuple(sorted((b,c,n)))})))
 return result

def graphs(k,h):
 return {tuple(sorted(edges(T))) for T in disc(k,h)}

def parts(k,s):
 for v in cw(range(k),s):
  yield tuple(v.count(i) for i in range(k))


def hull(P):
    def half(p):
        s=[]
        for a,b in p:
            while len(s)>1:
                x,y=s[-2];u,v=s[-1]
                if (u-x)*(b-y)>(v-y)*(a-x):break
                s.pop()
            s.append((a,b))
        return s
    assert P and all(type(x)==type(y)==int for x,y in P)
    p=sorted(set(map(tuple,P)))
    if len(p)==1:return p
    return half(p)[:-1]+half(p[::-1])[:-1]
def terms(c,points):
    B=[hull(P)for P in points]
    R=[sum(x*v-y*u for (x,y),(u,v) in zip(P,P[1:]+P[:1])) for P in B]
    walls=[[] for _ in range(4)];start=0
    for i,a in enumerate(c):
        for j in range(start,start+a+1):
            walls[j%4].extend((-y,x,y,-x)[j%4]for x,y in B[i])
        start+=a
    return B,R,sum(max(w)for w in walls)

def rim(k):
    return frozenset(tuple(sorted((i,(i+1)%k)))for i in range(k))

def words(k):
    return sorted({min(v[i:]+v[:i] for v in (c,c[::-1])for i in range(k))for c in parts(k,4)})

@lru_cache(None)
def stabilizer(c,m):
    k=len(c)
    out=[]
    for s in (-1,1):
        for r in range(k):
            p=tuple((r+s*i)%k for i in range(k))
            if all(c[j]==c[i] for i,j in enumerate(p)):
                out.extend(p+t for t in permutations(range(k,m)))
    return out

def image(G,p):
    return tuple(sorted((min(p[i],p[j]),max(p[i],p[j])) for i,j in G))

def key(c,m,G):
    return min(image(G,p)for p in stabilizer(c,m))

def evaluate(c,m,points):
    assert len(points)==m
    B,R,w=terms(c,points)
    E=frozenset((i,j) for i,j in combinations(range(m),2)
        if all((x-u)**2+(y-v)**2<=D*D for (x,y),(u,v) in product(B[i],B[j])))
    assert rim(len(c))<=E
    R.sort(reverse=True)
    values=[sum(isqrt((2*r*a)//1000)for r,a in zip(R,[125-t]+[125]*(m-2)+[(9-m)*125+t]))-w for t in (0,42)]
    return E,values

def records():
    # Only the seven point-list files of the preceding tree packet enter the calculation.
    directory=HERE.parent/TREE
    if not directory.is_dir():directory=HERE.parent.parent/'freeze_2447'/TREE
    manifest=(HERE/'2447.sha256').read_bytes()
    assert sha256(manifest).hexdigest()==PIN
    hashes={p:h for h,p in (r.split() for r in manifest.decode().splitlines())}
    result=defaultdict(list)
    for i in range(7):
        p='polygons-%d.json'%i
        raw=(directory/p).read_bytes()
        assert sha256(raw).hexdigest()==hashes[p]
        for c,W in json.loads(raw):
            result[8,tuple(map(int,c))].append(W)
    for path in sorted(HERE.glob('groups-*.json')):
        for c,W in json.loads(path.read_text()):
            result[len(W),tuple(map(int,c))].append(W)
    return result

def specials():
    alt=tuple(map(int,'01010101'))
    word=tuple(map(int,'0101011'))
    examples=[]
    for c,H,V in [
        (alt,{(0,2),(0,4),(0,6),(2,4),(4,6)},[3581574,3532366]),
        (word,{(0,2)}|{(i,7)for i in (0,2,3,4,5,6)},[3592011,3522516]),
        (word,{(0,2),(2,4)}|{(i,7)for i in (0,2,4,5,6)},[3589991,3534111])]:
        examples.append((c,rim(len(c))|H,V))
    ans=set()
    for (c,H,V),W in zip(examples,json.loads((HERE/'exceptions.json').read_text())):
        E,s=evaluate(c,8,W)
        assert H<=E and s==V and min(s[0],s[1]+252000)>=3581574
        ans.add((c,key(c,8,H)))
    assert len(ans)==3
    return ans

def check():
    masks=records()
    targets=specials();found=set()
    for m in range(3,9):
        for h in range((3 if m==8 else min(2,m-3))+1):
            k=m-h
            complete=frozenset(combinations(range(m),2))
            full=(m<7 or (m==7 and h>0) or (m==8 and h==3))
            pool=None if full else graphs(k,h)
            count=0;exception=0;omitted=0;num=0;lo=[]
            for c in words(k):
                certs=masks.pop((m,c))
                E=[]
                for W in certs:
                    G,s=evaluate(c,m,W)
                    assert all(a>=b for a,b in zip(s,TABLE[m]))
                    num+=1;lo.append(s)
                    E.extend(frozenset(image(G,p)) for p in stabilizer(c,m))
                if full:
                    assert complete in E
                    count+=1
                    continue
                for G in sorted({key(c,m,g)for g in pool}):
                    S=frozenset(G)
                    count+=1
                    if m==8 and (c,G) in targets:
                        exception+=1;found.add((c,G))
                        # The rim is forced. Every proper subgraph containing it
                        # omits at least one of these other edges.
                        for e in S-rim(k):
                            assert any(S-{e}<=H for H in E),(c,G,e)
                            omitted+=1
                    else:
                        assert any(S<=H for H in E),(m,c,G)
            print('m,h',m,h,'K' if full else len(pool),'types',count,
                  'exceptions',exception,'omissions',omitted,'lists',num,'min',*map(min,zip(*lo)))
    assert not masks and found==targets

def scalars():
    # p>.6266, q(.042)>.510 using pi>3.14159
    assert 314159*125*10**4>626600**2
    assert 314159*83*10**4>510000**2
    # For t+H>=5, use (9p+3q)/2.
    assert min(12*626600,9*626600+3*510000+2*252000)>2*TABLE[8][0]
    # Off-wall shortcuts for (3,1),(3,2),(4,2).
    for j in range(2):
        assert 2*TABLE[2][j]>=TABLE[3][j]
        assert 3*TABLE[2][j]>=TABLE[4][j]
    for t in range(2,5):
        groups=[s for s in cw(range(2,8),t)if sum(s)==7+t]
        nom=min(sum(TABLE[m][0]for m in s)for s in groups)
        end=min(sum(TABLE[m][1]for m in s)for s in groups)
        assert min(nom,end+252000)>TABLE[8][0]
        print('components',t,'possibilities',len(groups),'minimums',nom,end)
    assert TABLE[8][1]+252000>TABLE[8][0]

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    scalars();check()
    print('PASS: graph floors, every dropped nonrim contact and both error endpoints.')
