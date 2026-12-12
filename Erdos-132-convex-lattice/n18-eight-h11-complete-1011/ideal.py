"""Exact rational ideal consequences, with no third-party modules.
All intermediate polynomials remain in the input ideal; a single nonzero
monomial contradicts strictly positive lengths. No completeness theorem
for the generated basis is needed when such a polynomial is reached.
"""
from fractions import Fraction as F
from itertools import combinations
import json,heapq
N=4;ZERO=(0,)*N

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
 t=[0]*4;t[i]=1;return {tuple(t):F(1)}
one={ZERO:F(1)}
c,b,s,e=map(var,range(4))
sq=lambda x:mul(x,x)
def lin(*terms):
 p={}
 for q,k in terms:p=add(p,q,F(k))
 return p
P=[
 lin((sq(b),F(-2,3)),(sq(c),-2),(mul(c,e),2),(sq(e),1)),
 lin((sq(b),F(-4,3)),(sq(e),1),(mul(e,s),-1),(sq(s),1)),
 lin((mul(b,e),-1),(mul(c,e),-1),(mul(c,s),2),(sq(e),1),(sq(s),-1)),
 lin((mul(b,c),2),(mul(b,e),1),(sq(c),-2),(mul(c,e),-1),(sq(e),1)),
 lin((mul(b,c),2),(mul(b,s),-1),(sq(c),2),(mul(c,s),-1),(sq(s),-1)),
 lin((sq(b),F(1,3)),(sq(c),1),(one,-1)),
 lin((sq(e),1),(mul(e,s),2),(sq(s),-2)),
]
# Verify the geometric rank premises and reconstruct all equal-rank polynomials.
def rot(P):
 x,y=P
 return lin((x,F(-1,2)),(y,F(-1,2))),lin((x,F(3,2)),(y,F(-1,2)))
V=[(c,scale_b) for scale_b in (lin((b,-1)),)] + [(s,{}),(c,b)]
V=V+[rot(q)for q in V]+[rot(rot(q))for q in V]
T=[2,1,0,9,8,7,5,4,3]
H=dict(zip(T,V));H[6]=(lin((e,-1)),{});H[10]=rot(rot(H[6]))
E=list(combinations(range(11),2));I={pair:i for i,pair in enumerate(E)}
words=json.load(open('h11-final-two.json'));assert len(words)==2
def rep(p):
 if not p:return ()
 m=lead(p)
 return tuple(sorted((k,v/p[m])for k,v in p.items()))
for w in words:
 def rank(i,j):return w[I[tuple(sorted((i,j)))]]
 assert all(rank(T[i],T[j])==rank(T[(i+3)%9],T[(j+3)%9])==rank(T[(2-i)%9],T[(2-j)%9])for i,j in combinations(range(9),2))
 assert rank(T[0],T[3])==rank(T[2],T[5])
 assert rank(6,T[0])==rank(6,T[2])
 assert all(rank(6,T[i])==rank(10,T[(i+6)%9])for i in range(9))
 def dist(i,j):
  x,y=H[i];u,v=H[j];return lin((sq(add(x,u,F(-1))),1),(sq(add(y,v,F(-1))),F(1,3)))
 G={};qs=[]
 for i,j in E:
  L=dist(i,j);k=rank(i,j)
  if k in G:qs.append(add(L,G[k],F(-1)))
  else:G[k]=L
 qs.append(P[5]) # unit circle normalization
 assert {rep(q)for q in qs if q}=={rep(q)for q in P}
ans=contradiction(P)
assert ans and ans[-1]==ZERO,ans
print('PASS exact rational ideal generates constant 1',ans)
