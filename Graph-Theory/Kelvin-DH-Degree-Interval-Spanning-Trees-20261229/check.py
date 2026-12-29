from itertools import combinations,product
from collections import Counter
from functools import lru_cache
import random
from fractions import Fraction as F
rng=random.Random(1287362)
graphs=assignments=trees=0
for n in range(2,8):
 for trial in range(20):
  edges={(0,1)}; factors=[];hist=[]
  for u in range(2,n):
   v=rng.randrange(u); typ=rng.randrange(3)
   R={a if b==v else b for a,b in edges if v in (a,b)}
   hist.append((typ,u,v,R))
   if typ==0:
    edges.add(tuple(sorted((u,v))))
    factors.append((v,))
   else:
    edges|={tuple(sorted((u,w))) for w in R}
    if typ==1:edges.add((v,u))
    factors=[tuple((*s,u)) if v in s else s for s in factors]
    factors.append(tuple(R|({u,v} if typ==1 else set())))
  def valid(E):
   if len(E)!=n-1 or not set(E)<=edges:return False
   seen={0}
   while True:
    new=seen|{b for a,b in E if a in seen}|{a for a,b in E if b in seen}
    if new==seen:return len(new)==n
    seen=new
  def lift(hist,chosen):
   if not hist:return {(0,1)}
   typ,u,v,R=hist[-1];w=chosen[-1]
   E=lift(hist[:-1],tuple(v if z==u else z for z in chosen[:-1]))
   if typ==0:return E|{tuple(sorted((u,v)))}
   ev=chosen.count(u)
   incident=sorted(e for e in E if v in e)
   if w in (u,v):protect=None;new=tuple(sorted((u,v)))
   else:
    component={w}
    while True:
     nextc=component|{b for a,b in E if a in component and b!=v}|{a for a,b in E if b in component and a!=v}
     if nextc==component:break
     component=nextc
    p=[e for e in incident if set(e)&component];assert len(p)==1
    protect=p[0];new=tuple(sorted((u,w)))
   move=[e for e in incident if e!=protect][:ev];assert len(move)==ev
   return (E-set(move))|{tuple(sorted((u,e[0] if e[1]==v else e[1]))) for e in move}|{new}
  counts=Counter()
  for A in product(*factors):
   E=lift(hist,A);assert valid(E)
   deg=tuple(sum(i in e for e in E)-1 for i in range(n));assert deg==tuple(A.count(i) for i in range(n))
   assignments+=1;counts[deg]+=1
  oracle=Counter()
  for E in combinations(edges,n-1):
   if valid(E):
    oracle[tuple(sum(i in e for e in E)-1 for i in range(n))]+=1;trees+=1
  assert counts==oracle;graphs+=1
print("DH graphs",graphs,"assignments/lifts",assignments,"direct trees",trees)
# Independent arbitrary supports and rational convex costs, exact matching via subset recurrence.
feasible=states=enum=0
for z in range(500):
 n=rng.randrange(2,7); m=rng.randrange(n+1)
 S=[tuple(i for i in range(n) if rng.randrange(2)) for j in range(m)]
 L=[];U=[];par=[];costs=[]
 for i in range(n):
  l=rng.randrange(3);step=1+rng.randrange(2);u=l+step*rng.randrange(3)
  ds=sorted(F(rng.randrange(-8,9),rng.randrange(1,5)) for k in range((u-l)//step))
  g={l:F(rng.randrange(-4,5))}; c=g[l]
  for k,d in enumerate(ds,1):c+=d;g[l+k*step]=c
  L.append(l);U.append(u);par.append(step);costs.append(g)
 best=None
 for A in product(*S):
  enum+=1;e=tuple(A.count(i) for i in range(n))
  if all(x in g for x,g in zip(e,costs)):
   c=sum(g[x] for x,g in zip(e,costs))
   best=c if best is None else min(best,c)
 # cap huge matching instance for exact enumeration but empty mandatory/support quickly terminates
 ports=[];pool=[];groups=[];edges={}
 for i in range(n):
  optional=[]
  for j in range(U[i]):
   p=m+len(ports);ports.append((i,j))
   c=F(0)
   if j>=L[i]:
    optional.append(p)
    k=(j-L[i])//par[i]+1
    c=(costs[i][L[i]+k*par[i]]-costs[i][L[i]+(k-1)*par[i]])/par[i]
   for k,s in enumerate(S):
    if i in s:edges[(k,p)]=c
  if par[i]==2:groups.append(optional)
  else:pool+=optional
 N=m+len(ports)
 if (len(ports)-m)%2:pool.append(N);N+=1
 for g in groups+[pool]:
  for a,b in combinations(sorted(g),2):edges[a,b]=F(0)
 adj=[[] for i in range(N)]
 for (a,b),c in edges.items():adj[a].append((b,c));adj[b].append((a,c))
 @lru_cache(None)
 def dp(mask):
  if not mask:return F(0)
  avail=[i for i in range(N) if mask>>i&1]
  a=min(avail,key=lambda i:sum(mask>>j&1 for j,c in adj[i]))
  vals=[]
  for b,c in adj[a]:
   if mask>>b&1:
    d=dp(mask^(1<<a)^(1<<b))
    if d is not None:vals.append(c+d)
  return min(vals) if vals else None
 # avoid pathological giant all optional clique expansion by using a simple necessary check first
 if sum(L)>m or sum(U)<m or any(not s for s in S):
  ans=None
 else:
  ans=dp((1<<N)-1);states+=dp.cache_info().currsize
  if ans is not None:ans+=sum(g[l] for g,l in zip(costs,L))
 assert ans==best,(z,ans,best)
 feasible+=ans is not None
print("arbitrary rational instances",500,"feasible",feasible,"assignments",enum,"matching states",states)
