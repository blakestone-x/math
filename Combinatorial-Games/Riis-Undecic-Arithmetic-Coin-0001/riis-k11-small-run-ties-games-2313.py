"""Exact finite rank census for p=q^6.
Profile superset generation and Laurent residual method adapted from
S. Riis, appendices/arithmetic/cubic.py (public companion, 2026).
Theorems justifying rank skips are developed separately; this script tests finite pair signs and rank-induced tournament transitivity.
Python stdlib only. Do not infer infinite-order claims from this script.
"""
from functools import lru_cache
from math import isqrt
import sys, time
assert __debug__
k=11
LIMIT=80
START=12
BITS=192; D=1<<BITS; E=D*D
lo,hi=0,E
while hi-lo>1:
    v=(lo+hi)//2
    if v**k+v*E**(k-1)<E**k: lo=v
    else: hi=v
assert lo**k+lo*E**(k-1)<E**k<hi**k+hi*E**(k-1)
Pow={0:D}
for i in range(1,LIMIT+5):
    Pow[i]=D*E**i//hi**i
    Pow[-i]=D*lo**i//E**i
    assert Pow[i]==D*E**i//lo**i and Pow[-i]==D*hi**i//E**i
degree=9
red=(1,1,0,-1,-1,0,1,1,0)
basis=[(1,)+(0,)*(degree-1)]
for _ in range(LIMIT+5):
 x=basis[-1]
 basis.append(tuple(u+x[-1]*v for u,v in zip((0,)+x[:-1],red)))
def coord(p):
 return tuple(sum(basis[w][i] for w,j in p) for i in range(degree))
def contained(pair,block):
    t,h=pair;d,L=block
    return t-h<=d-L and k*h-t<=k*L-d
def generate(limit):
    out=[set() for _ in range(limit+1)]
    out[0].add(())
    for j in range(1,limit+1):
        out[j].add(tuple((i,i) for i in range(1,j+1)))
        if k*j<=limit:out[k*j].add(tuple((k*i,i) for i in range(1,j+1)))
    for ones in range(1,limit//k+1):
        for zeros in range(1,limit-k*ones+1):
            out[k*ones+zeros].add(((k*ones+zeros,ones+zeros),))
    for t in range(limit//2+1):
        for tail in out[t]:
            end=tail[-1] if tail else (0,0);h=end[1]
            if t:
                for ones in range((limit-2*t)//k+1):
                    for zeros in range(limit-2*t-k*ones+1):
                        w=2*t+k*ones+zeros;n=2*h+ones+zeros
                        if n<w<k*n:out[w].add(tail+((w,n),))
            for y,u in ((0,0),)+tail:
                for ones in range(1,(limit-y)//(2*k)+1):
                    for zeros in range(1,(limit-y)//2-k*ones+1):
                        d,L=k*ones+zeros,ones+zeros
                        if d<=t or not contained(end,(d,L)):continue
                        chain=tail+((y+d,u+L),)
                        for r in range(2,(limit-y)//d+1):
                            w=y+r*d;chain+=((w,u+r*L),)
                            if w>2*d:out[w].add(chain)
    return out
def scaled(out,s):
    if s>=k+1:
        z=s-k;yield tuple((i,i) for i in range(1,z+1)),False
    if s>=k+1 and (s-1)%k==0:
        z=(s-1)//k;yield tuple((k*i,i) for i in range(1,z+1)),False
    for p in out[s]:
        n=p[-1][1]
        if n<s<k*n:yield p,True

out=generate(LIMIT);loc={}
for w,rr in enumerate(out):
 for p in rr:
  if not p: continue
  loc.setdefault(coord(p),[]).append(p)
weird=[]
for group in loc.values():
 if len(group)<2:continue
 for i,p in enumerate(group):
  for q in group[i+1:]:
   wp,np=p[-1];wq,nq=q[-1]
   a=np<wp<11*np;b=nq<wq<11*nq
   if a and b and wp!=wq:weird.append(("mixed-cross",p,q))
   elif not (a and b):
    weird.append(("pure",p,q))
assert len(weird)==11
for kind,P,Q in weird:
 assert kind=="pure"
 if Q[-1][0]==Q[-1][1]:P,Q=Q,P
 z=P[-1][1]
 assert 11<=z<=21 and P==tuple((i,i) for i in range(1,z+1)) and Q==tuple((i,i) for i in range(1,z-10))+((z+10,z),)
print("PASS exact eleven run ties, no cross-weight mixed ties, through weight80")
