#!/usr/bin/env python3
"""All wall words, all disk triangulations where required, and all nonrim deletions."""
from itertools import permutations,combinations,combinations_with_replacement as cw
from functools import lru_cache
from collections import defaultdict
from pathlib import Path
from math import isqrt
from fractions import Fraction as F
import json
HERE=Path(__file__).resolve().parent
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

@lru_cache(None)
def graphs(k,h):
 assert k>=3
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

D=10**6
T={2:(590800,472650),3:(1120000,990000),4:(1550000,1440000),5:(1970000,1890000),6:(2360000,2290000),7:(2790000,2716500),8:(3310500,3200000),9:(3901100,3661100)}
def target(c,m,W):
 assert len(W)==m
 B,R,cost=terms(c,W);R.sort(reverse=True)
 E=frozenset((i,j)for i,j in combinations(range(m),2)if all((x-u)**2+(y-v)**2<=D*D for x,y in B[i]for u,v in B[j]))
 def score(d):
    w=[1000-9*d]+[1000]*(m-2)+[1000*(10-m)+9*d]
    return sum(isqrt(2*r*t//9000)for r,t in zip(R,w))-cost
 return E,(score(0),score(40)),B

def words(k):
 return sorted({min(w[i:]+w[:i]for w in (c,c[::-1])for i in range(k))for c in parts(k,4)},reverse=True)
def rim(k):
 return frozenset(tuple(sorted((i,(i+1)%k)))for i in range(k))
def image(G,p):
 return tuple(sorted((min(p[i],p[j]),max(p[i],p[j]))for i,j in G))
@lru_cache(None)
def maps(c,m):
 k=len(c)
 return [tuple((r+d*i)%k for i in range(k))+tail for r in range(k)for d in (-1,1)if all(c[i]==c[(r+d*i)%k] for i in range(k)) for tail in permutations(range(k,m))]
FORKS=[(1,3),(1,5),(1,3,5)]
def pattern(J):
 return tuple(sorted(rim(8)|{(i,8)for i in range(8)if i not in J}|
                     {tuple(sorted(((j-1)%8,(j+1)%8)))for j in J}))
def exceptional(c,m):
 if m!=9 or c!=(0,1)*4:return set()
 return {image(pattern(J),p)for J in FORKS for p in maps(c,m)}
def graphpool(c,m):
 k=len(c)
 ex=exceptional(c,m)
 reg=set(graphs(k,m-k))
 assert ex<=reg
 deletions={tuple(e for e in g if e!=edge)for g in ex for edge in g if edge not in rim(k)}
 return sorted((reg-ex)|deletions)

def masks(c,m,pool):
 A=(1<<len(pool))-1
 masks={e:A for e in combinations(range(m),2)}
 for i,g in enumerate(pool):
    for e in g:masks[e]^=1<<i
 def cover(E):
    unseen=A
    for p in maps(c,m):
        Z=A
        for i,j in masks.keys()-E:
            a,b=sorted((p[i],p[j]))
            Z&=masks[a,b]
        unseen&=~Z
    return A^unseen
 return A,cover


def scalar():
    pi=F(314159,100000)
    p,q=T[2]
    assert F(p,D)**2<pi/9 and F(q,D)**2<pi*(F(1,9)-F(1,25))
    assert 11*p+3*q>2*T[9][0]
    for m in range(3,6):
        for h in range(m-2,min(m-1,3)+1):
            assert (m+h)*p>=2*T[m][0]
            assert (m+h-2)*p+2*q>=2*T[m][1]
    for t in range(2,6):
        patterns=[row for row in cw(range(2,9),t)if sum(row)==8+t]
        bounds=[min(sum(T[m][i]for m in row)for row in patterns)for i in (0,1)]
        print('components, group-count lists, floors',t,len(patterns),*bounds)
        assert all(a>b for a,b in zip(bounds,T[9]))

def run():
    scalar()
    records=defaultdict(list)
    for p in sorted(HERE.glob('bodies-*.json')):
        for m,w,P in json.loads(p.read_text()):
            c=tuple(map(int,w))
            E,S,_=target(c,m,P)
            assert all(a>=b for a,b in zip(S,T[m]))
            records[m,c].append(E)
    print('m h words lists words-needing-disks labeled-disks checked-nonexceptional tests-deleting-one-edge')
    for m in range(3,10):
        for h in range(min(m-3,4 if m==9 else 3)+1):
            k=m-h
            loads=used=regular=deleted=0
            for c in words(k):
                tests=records.pop((m,c))
                assert tests
                loads+=len(tests)
                if any(len(E)==m*(m-1)//2 for E in tests):continue
                used+=1
                pool=graphpool(c,m)
                A,cover=masks(c,m,pool)
                for E in tests:A&=~cover(E)
                assert A==0
                ex=exceptional(c,m)
                regular+=len(graphs(k,h))-len(ex)
                deleted+=sum(len(set(G)-rim(k))for G in ex)
                if ex:assert len(ex)==10 and all(len(G)==16 for G in ex)
            print(m,h,len(words(k)),loads,used,len(graphs(k,h))if used else 0,regular,deleted)
            if m==9 and h==1:assert deleted==80
    assert not records
    witnesses=json.loads((HERE/'exceptional.json').read_text())
    assert len(witnesses)==3
    for J,W in zip(FORKS,witnesses):
        E,S,_=target((0,1)*4,9,W)
        assert set(pattern(J))<=E
        print('special',J,*S)
        assert S[0]>=3883298 and S[1]+64000>=3883298
    print('PASS: connected faces; no assumption on interface connectedness.')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    run()

