"""Matching with up to three center marks; Python 3, assertions on."""
from itertools import combinations
from collections import Counter
def crosses(e,f):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 return e in {(a,c),(b,d)}
B=tuple(range(9))
def extensions(G,rest):
 yield G
 for t,e in enumerate(rest):
  yield from extensions(G|{e},[f for f in rest[t+1:]if crosses(e,f)])

def possible(e,f,G,need):
 if crosses(e,f):return True
 a,b,c,d=sorted(e+f)
 return len({(a,c),(b,d)}&G)>=need
def clique(rest,n,G):
 if n==0:
  yield set();return
 for j,e in enumerate(rest[:len(rest)-n+1]):
  tail=[f for f in rest[j+1:]if possible(e,f,G,1)]
  for Q in clique(tail,n-1,G):yield {e}|Q
Vsets=[(0,u,v)for u,v in combinations(range(1,9),2)if u<=v-u<=9-v]

stats=Counter();counts=Counter();marks=Counter();limits=[0]*4
for G in extensions(set(),list(combinations(B,2))):
 S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
 active={u for u in B if S[u]}
 if len(active)<6:continue
 exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1]) for i in B))
 for V in Vsets:
  C=[i for i in B if i not in V]
  if not set(C)<=active-exc:continue
  g={(C.index(i),C.index(j))for i,j in G if i in C and j in C}
  if g!={(0,3),(1,4),(2,5)}:continue
  N={v:set(C)&S[v]for v in B}
  Z=set(B)-active;z=len(Z)
  cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
  for e in range(6,len(cand)+1):
   for M in clique(cand,e,G):
    k=sum(set(r)<=set(C)for r in M)
    if k>3 or (e>=9 and z<2):continue
    q=sum(sum(v in r and bool(set(r)&set(C)) for r in M)==2 for v in Z)
    assert e<=11 and e-q<=min(8,6+k)
    marks[k]+=1
    limits[k]=max(limits[k],e-q)
  if all(len(N[v])>=2 for v in V):
   sides={frozenset((C[t],C[(t+1)%6]))for t in range(6)}
   A={frozenset(N[v])for v in V}
   assert len(A)==3 and A<=sides
   counts[len(G)]+=1
  stats[len(cand)]+=1
print("diameter sets by candidates",sorted(stats.items()))
print("all pivots by diameter count",sorted(counts.items()))
print("mark assignments",sorted(marks.items()),"max e-q",limits)
