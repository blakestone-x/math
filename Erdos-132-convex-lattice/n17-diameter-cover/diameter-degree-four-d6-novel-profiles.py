#!/usr/bin/env python3
# Exact integer-directed intervals, no floating point or external dependencies.
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter
D=[(1,0,0),(0,1,0),(0,0,1),(1,1,0),(0,1,1),(1,1,1)]
N=['x','y','z','x+y','y+z','x+y+z']
samples=[(2,4,5),(1,2,4),(4,2,5),(2,1,4),(1,4,2)]
def plus(*vs):return tuple(sum(x) for x in zip(*vs))
def neg(v):return tuple(-x for x in v)
def diff(a,b):return plus(a,neg(b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def cl(pol,q):
 out=[]
 for j,p in enumerate(pol):
  r=pol[(j+1)%len(pol)];a,b=dot(p,q),dot(r,q)
  if a>=0:out.append(p)
  if a*b<0:out.append(tuple((x*b-y*a)/(b-a) for x,y in zip(p,r)))
 return out
def poly(ineq):
 C=[(Q(1),Q(0),Q(0)),(Q(0),Q(1),Q(0)),(Q(0),Q(0),Q(1))]
 for q in ineq:
  if q==(0,0,0):return []
  C=cl(C,q)
  if not C:return []
 if len(C)<3:return []
 p=C[0]
 if not any((q[0]-p[0])*(r[1]-p[1])!=(q[1]-p[1])*(r[0]-p[0]) for q,r in combinations(C[1:],2)):return []
 return C
def endpoint(ids,side):
 if side==0:x,y,z=D[:3]
 else:z,y,x=D[:3]
 a,b,c=(D[j] for j in ids)
 return [diff(x,diff(b,a)),diff(y,diff(c,b)),diff(plus(c,z),D[-1])]

from itertools import product
from math import gcd
from functools import lru_cache
O=[x+(0,) for x in D];U=(0,0,0,1)
def scale(a,k):return tuple(x*k for x in a)
def tags(order,c):
 n=4-c
 for a in combinations(order,n):yield a
 for a in combinations(order,n-1):
  for i in range(n):yield a[:i]+(-1,)+a[i:]
def bounds(sig,side,c):
 gap=O[:3] if side==0 else O[:3][::-1]
 x=[O[j] if j>=0 else U for j in sig]
 K=[]
 for i,(a,b) in enumerate(zip(x,x[1:])):
  d=diff(b,a)
  K.append(d)
  K.append(diff(gap[i],d))
 if c:
  T=plus(x[-1],gap[-1]);K.extend((diff(T,O[-1]),diff(T,U)))
 return tuple(K)
def norm(v):
 g=0
 for i in v:g=gcd(g,i)
 return tuple(x//g for x in v) if g else v
def proj(C):
 lo,hi,E=[],[],[]
 for t in C:
  if t[-1]>0:lo.append(t)
  elif t[-1]<0:hi.append(t)
  else:E.append(t[:3])
 for l in lo:
  for h in hi:
   E.append(plus(scale(h,l[-1]),scale(l,-h[-1]))[:3])
 return tuple(sorted(set(map(norm,E))))
@lru_cache(None)
def haspoly(E):return bool(poly(E))
bounded=[U,(44,44,44,-21)]
def main():
 total=Counter()
 for j,s in enumerate(samples):
  order=sorted(range(6),key=lambda k:dot(s,D[k]))
  imp=[diff(O[v],O[u]) for u,v in zip(order,order[1:])]
  B=imp+bounded
  for a,b in product(range(2),repeat=2):
   pa=[(x,bounds(x,0,a)) for x in tags(order,a)]
   qb=[(x,bounds(x,1,b)) for x in tags(order,b)]
   pa=[(x,C) for x,C in pa if haspoly(proj(list(C)+B))]
   qb=[(x,C) for x,C in qb if haspoly(proj(list(C)+B))]
   cnt=Counter()
   for x,C in pa:
    for y,H in qb:
     E=proj(list(C)+list(H)+B)
     if not haspoly(E):continue
     hit=int(-1 in x)+int(-1 in y)
     cnt[hit]+=1
   print(j,(a,b),len(pa),len(qb),sorted(cnt.items()),flush=True)
   total.update(cnt)
 assert total=={0:158,1:2558,2:3212}
 print('total by revealing endpoints',sorted(total.items()),flush=True)
if __name__=='__main__':main()
