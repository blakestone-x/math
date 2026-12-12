#!/usr/bin/env python3
"""Local t=0 obstruction audit. Only six abstract OO vertices and optional blocking OU neighbors.
No cubic seed or marking is built or searched. The cycle test is necessary, not assumed sufficient."""
from itertools import combinations, permutations
from collections import Counter
import resource,time
resource.setrlimit(resource.RLIMIT_CPU,(6,6))
resource.setrlimit(resource.RLIMIT_AS,(160*1024*1024,160*1024*1024))
t=time.monotonic()
E=list(combinations(range(6),2))
T=list(combinations(range(6),3))
P=list(permutations(range(6)))
def label(A,p):
 return sum(1<<j for j,(x,y) in enumerate(E) if A[p[x]]>>p[y]&1)
def local_graph(rows, triples):
 g=[set() for _ in range(6+len(triples))]
 for x,y in rows:
  g[x].add(y);g[y].add(x)
 for y,t in enumerate(triples,6):
  for x in t:g[x].add(y);g[y].add(x)
 return [sorted(z) for z in g]
def count_splits(adj):
 n=len(adj); cycles=[]
 for s in range(n):
  def dfs(P):
   u=P[-1]
   for w in adj[u]:
    if w==s and 4<=len(P) and P[1]<u:
     C=[(x,(1<<adj[x].index(P[k-1]))|(1<<adj[x].index(P[(k+1)%len(P)]))) for k,x in enumerate(P)]
     cycles.append(C)
    elif len(P)<6 and w>s and w not in P:dfs(P+[w])
  dfs([s])
 options=[]
 for g in adj:
  d=len(g)
  # Interchange the two literal endpoints locally; cycle split flags do not depend on their names.
  options.append([x for x in range(0,1<<d,2) if max(x.bit_count(), d-x.bit_count())<=2])
 split=[0]*n; visited=0
 def pass_prefix(k):
  for cy in cycles:
   D=O=len(cy)
   for v,m in cy:
    maybe=v>=k or (split[v]&m) not in [0,m]
    if maybe:
     D+=1
     O+=int(v<6)
   if D<7 or O<6:return False
  return True
 def dfs(k):
  nonlocal visited
  visited+=1
  assert visited<200000 and time.monotonic()-t<6,'local cap'
  if k==n:return 1
  count=0
  for mask in options[k]:
   split[k]=mask
   if pass_prefix(k+1):count+=dfs(k+1)
  return count
 return dfs(0)
def run():
 output=[]
 for z in range(1<<15):
  rows=[(x,y) for i,(x,y) in enumerate(E) if z>>i&1]
  A=[0]*6
  for x,y in rows:A[x]|=1<<y;A[y]|=1<<x
  if any(A[x]&A[y] for x,y in rows):continue
  triples=[(x,y,w) for x,y,w in T if not ((A[x]>>y&1) or (A[x]>>w&1) or (A[y]>>w&1))]
  hits=Counter(x for q in triples for x in q)
  if any(a.bit_count()+hits[i]>4 for i,a in enumerate(A)):continue
  if any(label(A,p)<z for p in P):continue
  n=count_splits(local_graph(rows,triples))
  output.append((z,len(rows),len(triples),n))
  print(z,len(rows),len(triples),n)
 assert [v[0] for v in output]==[692,693,700,920,922,954,956,1880,1884,2012,4060]
 assert [(z,n) for z,e,c,n in output if n]==[(920,88)]
 # The only locally feasible all-blocked graph is four-cycle 0,4,1,5 plus isolated edge 2,3.
 assert [edge for i,edge in enumerate(E) if 920>>i&1]==[(0,4),(0,5),(1,4),(1,5),(2,3)]
run()
