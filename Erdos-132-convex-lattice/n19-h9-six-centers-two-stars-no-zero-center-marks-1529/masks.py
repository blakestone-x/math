"""Necessary hull tests only. Python 3, assertions enabled."""
from itertools import combinations
from collections import Counter
H=range(9)
core={(0,2),(0,3),(1,4),(1,5)}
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
  possible=[e for e in combinations(H,2)]
  possible=[e for e in possible if e not in G and all(compatible(e,f,G,2)for f in G)]
  for n in range(5,len(possible)+1):
   for M in combinations(possible,n):
    if not all(compatible(e,f,G,1)for e,f in combinations(M,2)):continue
    marks={(C.index(i),C.index(j))for i,j in M if i in C and j in C}
    if marks:continue
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    for j in range(max(0,10-n),6):
     for absent in combinations(range(6),6-j):
      if any(not N[v] and len(T[v])>=2 and not any(T[v]=={g,(g+1)%6} for g in absent) for v in V):continue
      W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in absent)}
      if any(len(S[i]&set(C))<2 for v in set(V)-W for i in S[v]):continue
      if any(not N[v] and tuple(sorted((v,w)))in M for v in V for w in set(V)-W): continue
      extra={v:next(g for g in absent if T[v]=={g,(g+1)%6})for v in V if not N[v] and len(T[v])==2}
      b=max(len(U)for r in range(len(extra)+1)for U in combinations(extra,r) if all((i,k)not in G and (i,k)not in M for i,k in combinations(U,2)))
      assert len(extra)==len(set(extra.values()))
      occupied=set(range(6))-set(absent)
      if n+j>10:
       assert V==(1,2,6) and G==base|{(1,5),(2,7)}
       assert set(M)=={(1,4),(1,6),(1,7),(2,5),(2,6),(2,8)}
       assert occupied=={1,2,3,4,5}
       ct['extra spoke budget']+=1
       continue
      assert occupied&{2,4}
      assert all(S[u] or any(u in e for e in M)for u in H)
      assert all(not(S[u]&S[v])for u,v in G)
      assert all(len(S[u]&S[v])<=1 for u,v in combinations(H,2))
      assert all(any(u<i<v for i in C) and any(i<u or i>v for i in C)for u,v in G)
      M0={(v,(v+1)%9)for v in H if len(S[v])==1 and S[v]==S[(v+1)%9]}
      assert M0<={(C[2],C[3]),(C[4],C[5])}
      if M0:assert occupied>={2,4}
      if len(M0)==2:assert j+b>=5
      ct[len(M0)]+=1
for k in ('graphs',0,1,2,'extra spoke budget'):print(k,ct[k])
