from random import Random
from itertools import combinations
rng=Random(8042026)
def rooted(G,v,t):
 # Finite diagnostic enumerates connected sets by frontier expansion for small inputs.
 L={frozenset({v})}
 for j in range(1,t):
  L={C|{x} for C in L for x in set().union(*(G[u] for u in C))-C}
 return L
cnt=0
for n in range(2,10):
 for rep in range(30):
  G=[set()for _ in range(n)]
  for u,v in combinations(range(n),2):
   if rng.random()<.28:G[u].add(v);G[v].add(u)
  cost=[rng.randrange(1,4)for _ in G];k=6
  cache={t:set()for t in range(1,k+1)}
  for v in range(n):
   for j in range(1,min(k,n)+1):
    for C in rooted(G,v,j):
     t=sum(cost[x]for x in C)
     if t<=k:cache[t].add(C)
  for s,B in cache.items():
   for W in B:
    N=W|set().union(*(G[v]for v in W))
    for t in range(s,k+1):
     local={T for v in N for j in range(1,min(n,t)+1)for T in rooted(G,v,j)if sum(cost[x]for x in T)==t}
     globalC={T for T in cache[t]if T&N};assert local==globalC
     D=max(map(len,G))
     if D:assert len(local)<=2*s*(D+1)*(4*D)**(t-1)
     cnt+=1
print('PASS',cnt,'local conflict enumeration versus cached full-list scans, cost and branching bound.')
