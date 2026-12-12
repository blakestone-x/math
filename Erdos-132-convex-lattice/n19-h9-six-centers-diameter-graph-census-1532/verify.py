"""Six-vertex crossing census, not a realization test."""
from itertools import combinations
from collections import Counter
H=tuple(range(6))
allpairs=list(combinations(H,2))
def crosses(e,f):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 return e in {(a,c),(b,d)}
def canon(G):
 return min(tuple(sorted(tuple(sorted(((k+eps*i)%6,(k+eps*j)%6)))for i,j in G))for k in H for eps in (-1,1))
def describe(G):
 N={i:{v for v in H if tuple(sorted((i,v)))in G}for i in H}
 seen=set();parts=[]
 for i in H:
  if i in seen:continue
  Q={i}
  while True:
   R=Q.union(*(N[t]for t in Q))
   if Q==R:break
   Q=R
  seen|=Q
  parts.append(('C' if all(len(N[i])==2 for i in Q) else 'P')+str(len(Q)))
 return sum(not x for x in N.values()),'+'.join(sorted(parts))
count=Counter()
for m in range(7):
 for edges in combinations(allpairs,m):
  G=set(edges)
  if any(sum(i in e for e in G)>2 for i in H):continue
  if not all(crosses(e,f)for e,f in combinations(edges,2)):continue
  count[canon(G)]+=1

B=tuple(range(9))
def extensions(G,rest):
 yield G
 for t,e in enumerate(rest):
  yield from extensions(G|{e},[f for f in rest[t+1:]if crosses(e,f)])

Vsets=[(0,u,v)for u,v in combinations(range(1,9),2)if u<=v-u<=9-v]
ext=Counter();full=0
for G in extensions(set(),list(combinations(B,2))):
 full+=1
 S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
 active={u for u in B if S[u]}
 if len(active)<6:continue
 exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1])for i in B))
 for V in Vsets:
  C=[i for i in B if i not in V]
  if not set(C)<=active-exc:continue
  g={(C.index(i),C.index(j))for i,j in G if i in C and j in C}
  key=canon(g)
  assert key in count
  ext[key]+=1
def code(G):return ','.join(str(i)+str(j)for i,j in G) or '-'
print('crossing six: labeled',sum(count.values()),'dihedral',len(count))
print('crossing nine:',full,'noncenter placements',len(Vsets))
print('fan extensions:',sum(ext.values()),'induced types',len(ext))
print('isolates components edges labeled-six fan-extensions')
for G in sorted(count,key=lambda x:(describe(x),x)):
 print(*describe(G),code(G),count[G],ext[G])
for i in range(7):
 print('isolates',i,'types',sum(describe(G)[0]==i for G in ext))
assert (sum(count.values()),len(count),full,sum(ext.values()),len(ext))==(256,34,29216,4845,19)
assert {code(G) for G in ext if describe(G)[0]==0}=={
 '03,14,25','02,03,14,25','02,03,14,15','02,03,13,14,25'}
