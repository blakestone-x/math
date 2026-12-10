from itertools import combinations,permutations
from functools import lru_cache
from collections import Counter
import sys
def solve(E):
 E=tuple(sorted(E));forbid={((i,j)) for i,j in combinations(range(9),2) if set(E[i])&set(E[j])}
 def pms(S):
  if not S:yield ();return
  a=S[0]
  for j in S[1:]:
   if (a,j) in forbid:continue
   for pm in pms([x for x in S[1:] if x!=j]): yield ((a,j),)+pm
 V=[];P=[]
 for v in range(6):
  tr=tuple(i for i,e in enumerate(E) if v in e);V.append(tr);P.append(list(pms([i for i in range(9) if i not in tr])))
 G=[];S=set(E)
 for p in permutations(range(6)):
  a=[tuple(sorted((p[i],p[j]))) for i,j in E]
  if set(a)==S:G.append((p,tuple(E.index(e) for e in a)))
 def image(q,g):
  p,r=g;A=[None]*6
  for i,v in enumerate(q): A[p[i]]=tuple(sorted(tuple(sorted((r[a],r[b]))) for a,b in v))
  return tuple(A)
 sol=[]
 def dfs(d,ms,C):
  if d==6:sol.append(tuple(C));return
  for pm in P[d]:
   if not any(a in ms for a in pm):dfs(d+1,ms|set(pm),C+[pm])
 dfs(0,set(),[]);can=set(min(image(z,g) for g in G) for z in sol);print('graph',E,'group',len(G),'raw',len(sol),'orbits',len(can),file=sys.stderr)
 for z in sorted(can):
  a=[]
  for i in range(6):
   w=[0]*9
   for v,c in enumerate(z[i],1):
    for x in c:w[x]=v
   a.append(''.join(map(str,w)))
  print(*a)
  aut=[p for p,r in G if image(z,(p,r))==z]
  orders=sorted({min(tuple(g[i] for i in seq) for g in aut) for seq in permutations(range(6))})
  assert len(aut)==36 and len(orders)==20
  with open('h6orders.txt','w') as f:
   for seq in orders:print(*(a[i] for i in seq),file=f)
solve([(i,j) for i in range(3) for j in range(3,6)])
solve([(0,1),(0,2),(1,2),(3,4),(3,5),(4,5),(0,3),(1,4),(2,5)])
