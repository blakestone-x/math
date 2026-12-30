from itertools import combinations
from random import Random
from functools import lru_cache
rng=Random(202623)

def partitions(k,lo=1):
 if k==0:yield ();return
 for t in range(lo,k+1):
  for P in partitions(k-t,t):yield (t,)+P

def solve(G,cost,f,k,maximize):
 n=len(G);L={t:[]for t in range(1,k+1)}
 for z in range(1,min(k,n)+1):
  for C0 in combinations(range(n),z):
   C=set(C0);q=sum(cost[x]for x in C)
   if q>k:continue
   seen={C0[0]};stack=list(seen)
   while stack:
    u=stack.pop();new=(G[u]&C)-seen;seen|=new;stack+=list(new)
   if seen!=C:continue
   N=C|set().union(*(G[x]for x in C));L[q].append((frozenset(C),frozenset(N),f(frozenset(C))))
 def reverse(x):return x if maximize else -x
 for A in L.values():A.sort(key=lambda x:reverse(x[2]),reverse=True)
 @lru_cache(None)
 def best(M,blocked):
  if not M:return 0
  s=M[0];W=next((C for C in L[s] if not C[0]&blocked),None)
  if W is None:return None
  B=[(s,W)]+[(t,T)for t in set(M) for T in L[t] if not T[0]&blocked and T[0]&W[1]]
  ans=None
  for t,T in B:
   M2=list(M);M2.remove(t);b=best(tuple(M2),blocked|T[1])
   if b is None:continue
   v=b+T[2]
   if ans is None or reverse(v)>reverse(ans):ans=v
  return ans
 ans=None
 for P in partitions(k):
  v=best(P,frozenset())
  if v is not None and (ans is None or reverse(v)>reverse(ans)):ans=v
 return ans

count=0;sep=0
for n in range(1,10):
 for rep in range(30):
  G=[set() for _ in range(n)]
  for u,v in combinations(range(n),2):
   if rng.random()<.28:G[u].add(v);G[v].add(u)
  coefs={frozenset(C):rng.randint(-9,9) for j in range(1,n+1)for C in combinations(range(n),j)if all(v in G[u]for u,v in combinations(C,2))}
  @lru_cache(None)
  def f(S):return sum(a for C,a in coefs.items()if C<=S)
  for C,a in coefs.items():
   c=list(C);assert sum((-1)**(len(C)-j)*f(frozenset(U)) for j in range(len(C)+1)for U in combinations(c,j))==a
  for _ in range(3):
   A={v for v in range(n)if rng.randrange(2)};B={v for v in range(n)if rng.randrange(2)}
   if not any(G[u]&(B-A)for u in A-B):assert f(frozenset(A|B))==f(frozenset(A))+f(frozenset(B))-f(frozenset(A&B));sep+=1
  for cost in ([1]*n,[rng.randrange(1,4)for _ in range(n)]):
   for k in range(1,min(7,sum(cost))+1):
    vals=[f(frozenset(S))for j in range(n+1)for S in combinations(range(n),j)if sum(cost[v]for v in S)==k]
    for maxi in (True,False):
     want=(max(vals)if maxi else min(vals))if vals else None
     assert solve(G,cost,f,k,maxi)==want,(G,cost,k,maxi,want)
     count+=1
print(f'PASS {count} exact signed local-objective cost/cardinality max/min comparisons on 270 graphs, {sep} anticomplete separator checks, clique inversion on every generated coefficient.')
