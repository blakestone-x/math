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
  possible=[e for e in combinations(H,2)]
  possible=[e for e in possible if e not in G and all(compatible(e,f,G,2)for f in G)]
  for n in range(5,len(possible)+1):
   for M in combinations(possible,n):
    if not all(compatible(e,f,G,1)for e,f in combinations(M,2)):continue
    marks={(C.index(i),C.index(j))for i,j in M if i in C and j in C}
    if len(marks)!=3:continue
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    for j in range(max(0,10-n),6):
     for absent in combinations(range(6),6-j):
      if any(not N[v] and len(T[v])>=2 and not any(T[v]=={g,(g+1)%6} for g in absent) for v in V):continue
      extra={v:next(g for g in absent if T[v]=={g,(g+1)%6})for v in V if not N[v] and len(T[v])==2}
      if j>=2:b=0
      else:b=max(len(U)for r in range(len(extra)+1)for U in combinations(extra,r) if all((i,k)not in G and (i,k)not in M for i,k in combinations(U,2)))
      assert len(extra)==len(set(extra.values()))
      assert marks<={(0,1),(0,4),(1,3),(2,5)}
      assert n<=10
      if j+b<2:
       assert j==1 and n==9 and marks=={(0,4),(1,3),(2,5)}
       assert any(C[0]<v<C[1]and N[v]=={3,4}and T[v]=={2,5}for v in V)
       ct["sparse"]+=1
      ct[j]+=1
print('graphs',ct['graphs'])
print('by occupied count 0..5',*(ct[j]for j in range(6)))
print('sparse',ct['sparse'])
