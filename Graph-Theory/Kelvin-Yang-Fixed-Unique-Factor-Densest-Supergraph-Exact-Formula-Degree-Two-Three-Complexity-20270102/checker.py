from itertools import combinations, permutations
from math import comb
def check(n):
 E=list(combinations(range(n),2)); N=1<<len(E); deg=[]; count=0
 for F in range(N):
  d=[0]*n
  for i,(a,b) in enumerate(E):
   if F>>i&1:d[a]+=1;d[b]+=1
  deg.append(tuple(d))
 best=[0]*N
 for G in range(N):
  seen={}; S=G
  while True:
   d=deg[S]
   if d in seen:seen[d]=-1
   else:seen[d]=S
   if S==0:break
   S=(S-1)&G
  for F in seen.values():
   if F>=0:best[F]=max(best[F],G.bit_count()-F.bit_count());count+=1
 ordercount=0
 for F in range(N):
  adj=[0]*n
  for i,(a,b) in enumerate(E):
   if F>>i&1:adj[a]|=1<<b;adj[b]|=1<<a
  val=-1
  for z in range(n+1):
   for Q in combinations(range(n),z):
    q=sum(1<<x for x in Q)
    if any(adj[x]&q for x in Q):continue
    for P in permutations(Q):
     ordercount+=1
     score=comb(z,2)
     for u in range(n):
      if q>>u&1:continue
      score+=next((i for i,v in enumerate(P) if adj[u]>>v&1),z)
     val=max(val,score)
  assert val==best[F],(n,F,val,best[F])
 print(f'n={n}: {N} prescribed graphs, {count} unique factor-supergraph pairs, {ordercount} ordered independent choices PASS',flush=True)
for n in range(1,6):check(n)
