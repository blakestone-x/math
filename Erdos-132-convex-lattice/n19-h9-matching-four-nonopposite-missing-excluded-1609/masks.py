"""Matching with two nonopposite step-two marks missing; Python 3, assertions on."""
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

stats=Counter();counts=Counter()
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
  if sum(set(e)<=set(C) for e in cand)<4:continue
  for n in range(4,len(cand)+1):
   for M in clique(cand,n,G):
    if sum(set(e)<=set(C)for e in M)!=4:continue
    q=sum(sum(v in e and bool(set(e)&set(C)) for e in M)==2 for v in Z)
    D=[i for i in range(6) if tuple(sorted((C[i],C[(i+2)%6]))) not in M]
    assert len(D)==2 
    x=min(D[1]-D[0],6-D[1]+D[0])
    if x==3: continue
    if n>=9 and z<2:
     counts[n,z]+=1
     continue
    assert n<=8+q
    stats[x,n]+=1
print("outside by (marks, inactive)", sorted(counts.items()))
print("tested by missing step and marks",sorted(stats.items()))
