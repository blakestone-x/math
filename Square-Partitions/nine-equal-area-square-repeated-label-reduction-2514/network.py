#!/usr/bin/env python3
"""Finite disk enumeration, signed support tests and receiver bounds."""
from scalars import *
from itertools import permutations,combinations
from functools import lru_cache
from collections import defaultdict
from pathlib import Path
import json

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


def words(k):
 return sorted({min(w[i:]+w[:i]for w in (c,c[::-1])for i in range(k))for c in parts(k,4)},reverse=True)
def rim(k):
 return frozenset(tuple(sorted((i,(i+1)%k)))for i in range(k))
@lru_cache(None)
def maps(c,m):
 k=len(c)
 return [tuple((r+d*i)%k for i in range(k))+tail for r in range(k)for d in (-1,1)if all(c[i]==c[(r+d*i)%k] for i in range(k)) for tail in permutations(range(k,m))]

def evaluate(c,m,W):
    assert len(W)==m
    H,R,Z0=terms(c,W)
    E0=frozenset((i,j) for i,j in combinations(range(m),2)
       if all((x-u)**2+(y-v)**2<=D*D for x,y in H[i]for u,v in H[j]))
    return E0,H,R,Z0

def component(c,m,W):
    edges,H,R,Z0=evaluate(c,m,W)
    R.sort(reverse=True)
    scores=[]
    for t in (0,67):
        masses=[1000-9*t]+[1000]*(m-2)+[1000*(10-m)+9*t]
        scores.append(sum(isqrt(2*r*b//9000)for r,b in zip(R,masses))-Z0)
    assert all(a>=b for a,b in zip(scores,TABLE[m]))
    return edges,[m-1]*m,tuple(scores)

def alpha(c,i,d):
    beta=4 if i>=len(c) else 2 if c[i]==0 else 1
    return lo(PI*beta)/(d+1)
def single(c,start,lists):
    assert start in (10,32) and type(start)==int and lists
    s=F(start,10000)
    caps=[max(d for d in range(9)if alpha(c,i,d)>=6*hi(s))for i in range(9)]
    edges=frozenset(combinations(range(9),2))
    left=s;floor=F(100)
    for end,W in lists:
        assert type(end)==int
        right=F(end,10000)
        assert left<right<=Z
        grid=[left,right]+([B]if left<B<right else[])
        E0,H,R,Z0=evaluate(c,9,W)
        edges&=E0
        u=[lo(F(r,2*D*D))for r in R]
        U=hi(F(max(R),2*D*D))
        assert U<=1
        V=F(2,3)*sum(u)-F(Z0,D)
        steps=[(V-2*U*(F(1,3)-lo(A-x)),root_sum(x))for x in grid]
        for i,poly in enumerate(H):
            dd=max((x-x0)**2+(y-y0)**2 for x,y in poly for x0,y0 in poly)
            assert dd<=D*D
            delta=min(F(1),hi(F(dd,D*D)))
            for d in reversed(range(1,caps[i]+1)):
                a=alpha(c,i,d)
                C=max(a,2*u[i]+(1-delta)*a)
                value=min(v+C*w for v,w in steps)
                if value>T:
                    caps[i]=d;floor=min(floor,value)
                    break
            else:raise AssertionError('No positive degree for receiver')
        left=right
    assert left==Z
    return edges,caps,floor

def mask_builder(c,m):
    k=len(c)
    pool=sorted(graphs(k,m-k))
    allbits=(1<<len(pool))-1
    miss={e:allbits for e in combinations(range(m),2)}
    deg=[[0]*m for _ in range(m)]
    for n,G in enumerate(pool):
        count=[0]*m
        bit=1<<n
        for i,j in G:
            miss[i,j]^=bit;count[i]+=1;count[j]+=1
        for i,d in enumerate(count):deg[i][d]|=bit
    for d in range(1,m):
        for i in range(m):deg[i][d]|=deg[i][d-1]
    def cover(edges,caps):
        seen=0
        absent=miss.keys()-edges
        for p in maps(c,m):
            bits=allbits
            for i,j in absent:
                a,b=sorted((p[i],p[j]))
                bits&=miss[a,b]
            for i,d in enumerate(caps):bits&=deg[p[i]][d]
            seen|=bits
        return seen
    return allbits,cover
