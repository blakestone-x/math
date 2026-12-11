"""Exact rational ideal consequences, with no third-party modules.
All intermediate polynomials remain in the input ideal; a single nonzero
monomial contradicts strictly positive lengths. No completeness theorem
for the generated basis is needed when such a polynomial is reached.
"""
from fractions import Fraction as F
from itertools import combinations
import json,heapq
N=5;ZERO=(0,)*N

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
 return None

def var(i):
 t=[0]*5;t[i]=1;return {tuple(t):F(1)}
one={ZERO:F(1)}
r,s,c,t,z=map(var,range(5))
sq=lambda x:mul(x,x)
def lin(*terms):
 p={}
 for q,k in terms:p=add(p,q,F(k))
 return p
P=[
 lin((sq(z),1),(one,-3)),
 lin((sq(c),1),(sq(t),1),(one,-1)),
 lin((r,1),(s,1),(z,-1)),
 lin((sq(r),1),(sq(s),1),(mul(r,s),-1),(sq(t),-4)),
 lin((one,1),(sq(s),1),(mul(s,c),2),(sq(r),-3)),
 lin((one,1),(sq(r),1),(mul(r,c),1),(mul(z,mul(r,t)),-1),(sq(s),-3)),
]
ans=contradiction(P)
assert ans and ans[-1]==ZERO,ans
print('PASS six exact equations generate the nonzero constant',ans)
