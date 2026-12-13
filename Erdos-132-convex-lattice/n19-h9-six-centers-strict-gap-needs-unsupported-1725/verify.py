"""Necessary incidence checks for full support at six centers."""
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
table=Counter();results=Counter();scores=Counter();full=0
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

  if describe(key)[0] not in {1,2} or len(active)<8:continue
  N={v:set(C)&S[v]for v in B}
  Z=set(B)-active;z=len(Z)
  chains=all(any(u in C for u in B if 0<(u-a)%9<(b-a)%9) for a,b in G for a,b in ((a,b),(b,a)))
  nc3=not any(S[i]&S[j] for i,j in G)
  assert all(len(S[i]&S[j])<=1 for i,j in combinations(B,2))
  score=max((sum(not any(set(e)<=set(a+b) for e in G-{a,b}) for a,b in combinations(t,2)) for t in combinations(G,3) if len(set().union(*t))==6),default=-1)
  M1={a for a in B if N[a] and len(S[a])==1 and S[a]==S[(a+1)%9]}
  excf=set()
  for f in active:
   if N[f] or len(S[f])!=1:continue
   P=next(iter(S[f]))
   for R in N[P]-{f}:
    if not all(any(0<(u-a)%9<(b-a)%9 for u in set(C)-N[P])for a,b in ((P,R),(R,P))):excf.add(f)
  code=','.join(str(i)+str(j)for i,j in key)
  F={i for i in active if not N[i]}
  assert F and not excf and nc3 and score>=2
  scores[score]+=1
  k=len(M1)+z
  assert k<=3
  table[code,k]+=1
  if k<3:continue
  assert len(F)==1 and chains
  pairs=[{i,(i+1)%9}for i in M1]
  if len(set().union(*pairs))<2*len(pairs):
   results['shared',z]+=1;continue
  if any(len(S[i])>=2 and (len(S[i])!=2 or S[i] not in pairs or not S[i]<=set(C))for i in active-F):
   results['pivot',z]+=1;continue
  assert z==1 and len(S[next(iter(F))])>=2
  results['inactive',z]+=1
print("center edges: k = 0,1,2,3")
for code in sorted({w for w,k in table}):
 print(code,*[table[code,k]for k in range(4)])
print("labels",sum(table.values()),"score",sorted(scores.items()))
print("equality by exclusion and z",sorted(results.items()))
assert (full,sum(table.values()),sum(results.values()))==(29216,2151,197)
