"""Exact rational ideal consequences, with no third-party modules.
All intermediate polynomials remain in the input ideal; a single nonzero
monomial contradicts strictly positive lengths. No completeness theorem
for the generated basis is needed when such a polynomial is reached.
"""
from fractions import Fraction as F
from itertools import combinations
import json,heapq
N=8;ZERO=(0,)*N

def key(m):return (sum(m),tuple(-v for v in m[::-1]))
def lead(p):return max(p,key=key)
def add(p,q,c=F(1),shift=ZERO):
 p=p.copy()
 for m,v in q.items():
  t=tuple(a+b for a,b in zip(m,shift));p[t]=p.get(t,0)+c*v
  if not p[t]:del p[t]
 return p

def mul(p,q):
 r={}
 for m,c in p.items():r=add(r,q,c,m)
 return r

def normal(p,G):
 r={}
 while p:
  m=lead(p);v=p[m]
  for g in G:
   t=lead(g)
   if all(a>=b for a,b in zip(m,t)):
    p=add(p,g,-v/g[t],tuple(a-b for a,b in zip(m,t)));break
  else:r[m]=p.pop(m)
 return r

def contradiction(inputs):
 G=[];queue=[];steps=0
 def push(p):
  m=lead(p);p={t:v/p[m] for t,v in p.items()};j=len(G)
  for i,g in enumerate(G):
   t=lead(g)
   # relatively prime leading monomials have zero S remainder
   if not any(a and b for a,b in zip(m,t)):continue
   l=tuple(max(a,b) for a,b in zip(m,t));heapq.heappush(queue,(key(l),i,j,l))
  G.append(p)
 for p in inputs:
  r=normal(p.copy(),G)
  if r:
   if len(r)==1:return len(G),steps,lead(r)
   push(r)
 while queue:
  _,i,j,l=heapq.heappop(queue);g,h=G[i],G[j];a,b=lead(g),lead(h)
  p=add({},g,F(1),tuple(x-y for x,y in zip(l,a)))
  p=add(p,h,F(-1),tuple(x-y for x,y in zip(l,b)))
  r=normal(p,G);steps+=1
  if r:
   if len(r)==1:return len(G),steps,lead(r)
   push(r)
 raise AssertionError('No positive-length contradiction derived')

def equations(w):
 E=list(combinations(range(11),2));idx={e:i for i,e in enumerate(E)}
 def rank(a,b):return w[idx[tuple(sorted((a,b)))]]
 def var(k):
  if k==8:return {ZERO:F(1)}
  t=[0]*N;t[k-1 if k<8 else 7]=1;return {tuple(t):F(1)}
 def dist(a,b):return var(rank(a,b))
 out=[]
 for a,b,c,d in combinations(range(11),4):
  if rank(a,c)==rank(b,d) and (rank(a,b)==rank(c,d) or rank(a,d)==rank(b,c)):
   p=mul(dist(a,c),dist(b,d));p=add(p,mul(dist(a,b),dist(c,d)),-1);p=add(p,mul(dist(a,d),dist(b,c)),-1);out.append(p)
 return out
if __name__=='__main__':
 import sys
 paths=sys.argv[1:] or ['ptolemy-words.json']
 for path in paths:
  rows=json.load(open(path));words=sorted({tuple(w) for r in rows for w in r['words']})
  for i,w in enumerate(words):print(path,'word',i,'equations',len(equations(w)),'receipt',contradiction(equations(w)),flush=True)
