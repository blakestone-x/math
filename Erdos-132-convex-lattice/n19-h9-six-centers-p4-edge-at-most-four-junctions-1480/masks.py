"""Necessary hull tests only. Python 3, assertions enabled."""
from itertools import combinations
from collections import Counter
H=range(9)
core={(0,2),(0,3),(1,4),(2,5)}
def compatible(e,f,G,need):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 diag={(a,c),(b,d)}
 return e in diag or len(diag&G)>=need

def graphs(G,rest):
 yield G
 for t,e in enumerate(rest):
  yield from graphs(G|{e},[f for f in rest[t+1:]if compatible(e,f,set(),1)])
ct=Counter()
for V in combinations(range(1,9),3):
 C=[i for i in H if i not in V]
 base={(C[i],C[j])for i,j in core}
 candidates=[e for e in combinations(H,2) if set(e)&set(V) and all(compatible(e,f,set(),1)for f in base)]
 for G in graphs(base,candidates):
  ct['graphs']+=1
  N={v:{C.index(i)for i in C if tuple(sorted((v,i)))in G} for v in V}
  S={v:{u for u in H if tuple(sorted((v,u)))in G}for v in H}
  if any(set(sorted(S[i], key=lambda t:(t-i)%9)[1:-1])&set(C) for i in H):continue
  possible=[e for e in combinations(H,2)if set(e)&set(V)or e==(C[3],C[5])]
  possible=[e for e in possible if e not in G and all(compatible(e,f,G,2)for f in G)]
  for n in range(6,len(possible)+1):
   for M in combinations(possible,n):
    if not all(compatible(e,f,G,1)for e,f in combinations(M,2)):continue
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    for g in range(6):
     gap={g,(g+1)%6}
     if any(not N[v] and len(T[v])>=2 and T[v]!=gap for v in V):continue
     W={v for v in V if (v-C[g])%9<(C[(g+1)%6]-C[g])%9}
     if any(len(S[i]&set(C))<2 for v in set(V)-W for i in S[v]):continue
     if any(not S[i] and not S[j] and {i,j}&(set(V)-W)for i,j in M):continue
     ct[g]+=1
     assert (C[3],C[5])in M and g in (0,1)
     if g==0:assert any(N[v]=={3} and {2,4}<=T[v] for v in V)
     else:assert any(N[v]=={5} and {0,4}<=T[v] for v in V)
assert ct==Counter({'graphs':1856,0:12,1:12})
print("graphs",ct['graphs'],"sole mark gaps",ct[0],ct[1])
