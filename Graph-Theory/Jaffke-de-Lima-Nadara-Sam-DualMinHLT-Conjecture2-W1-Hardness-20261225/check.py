from functools import lru_cache
from itertools import combinations
def bits(m):return [i for i in range(m.bit_length()) if m>>i&1]
def minimum_height(adj):
 n=len(adj)
 @lru_cache(None)
 def f(S,r):
  B=S^(1<<r);h=1
  while B:
   frontier=B&-B;C=frontier
   while frontier:
    X=0
    for u in bits(frontier):X|=adj[u]
    frontier=X&B&~C;C|=frontier
   B^=C
   children=bits(C&adj[r])
   # For every connected input state, root adjacent to each component
   assert children
   h=max(h,1+min(f(C,v) for v in children))
  return h
 return min(f((1<<n)-1,r) for r in range(n))
def bb(l,r,H):
 for k in range(min(l,r),0,-1):
  if any(all(H>>(i*r+j)&1 for i in A for j in B) for A in combinations(range(l),k) for B in combinations(range(r),k)):return k
 return 0
def graph(l,r,H):
 n=l+r+2;adj=[0]*n
 for i in range(n):
  for j in range(i+1,n):
   yes=(j>=l+r or j<l or i>=l) or not (H>>(i*r+(j-l))&1)
   if yes:adj[i]|=1<<j;adj[j]|=1<<i
 return adj
c=0
for l in range(4):
 for r in range(4):
  for H in range(1<<(l*r)):
   adj=graph(l,r,H);a=l+r+2-minimum_height(adj);b=bb(l,r,H)
   assert a==b,(l,r,H,a,b)
   c+=1
print("exact DFS subtree DP vs exhaustive balanced biclique",c,"bipartite graphs all sides <=3 PASS")
