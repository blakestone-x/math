"""All seven junctions occupied: angular and diameter transfer tests."""
from collections import Counter
from itertools import combinations
import sys
def flank(C,E,G,M):
 for i,j in M:
  for u,v in ((i,j),(j,i)):
   a,b=C[u]
   if a==b:continue
   first=(v-u)%7<min((x+y-2*u)%7 for x,y in G if u in (x,y))
   assert first or (v-u)%7>max((x+y-2*u)%7 for x,y in G if u in (x,y))
   z=a if first else b
   for x,y in E:
    if z in (x,y) and x+y-z not in C[v]:return False
 return True
def outer(r):
    V=range(7)
    P=list(combinations(V,2))
    out=[]
    for m in range(4,8):
        for G in combinations(P,m):
            if any(not 1<=sum(i in p for p in G)<=2 for i in V):continue
            if any(not set(p)&set(q) and not crosses(p,q) for p,q in combinations(G,2)):continue
            choices=[p for p in P if p not in G and all(set(p)&set(q) or crosses(p,q) or all(d in G for d in diag(p,q)) for q in G)]
            for M in combinations(choices,r):
                if any(not set(p)&set(q) and not crosses(p,q) and not any(d in G for d in diag(p,q)) for p,q in combinations(M,2)):continue
                for i in V:
                    fan=[tuple(sorted((i,(i+s)%7))) for s in range(1,7)]
                    both=[p for p in fan if p in G+M]
                    if set(both[1:-1])&set(M):break
                else:out.append((G,M))
    return out

def crosses(p,q):
 i,j=p;k,l=q
 return i<k<j<l or k<i<l<j
def diag(p,q):
 i,j,k,l=sorted(p+q)
 return (i,k),(j,l)
def pq(i,j):return tuple(sorted((i,j)))
def allowed(C,G,M,n):
 for i,j in combinations(range(n),2):
  if not flank(C,[(i,j)],G,M):continue
  for side in (0,1):
   H={pair[side]:u for u,pair in enumerate(C) if pair[0]!=pair[1]}
   if i in H and j in H and j not in C[H[i]] and i not in C[H[j]] and pq(H[i],H[j]) not in G:break
  else:yield i,j

def cgraph(n=7):
    return [(i,(i+1)%n) for i in range(n)]

C=cgraph()
count=Counter()
for G,M in outer(5):
    E=list(allowed(C,G,M,7))
    assert len(set(sum(E,())))==2*len(E)
    count[len(E)]+=1
print('outer masks by number of available matching edges:',sorted(count.items()))
assert count=={0:14,1:35,2:42,3:70}

