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
ct=Counter(); rows=[]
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
  for n in range(8,len(possible)+1):
   for M in combinations(possible,n):
    if not all(compatible(e,f,G,1)for e,f in combinations(M,2)):continue
    marks={(C.index(i),C.index(j))for i,j in M if i in C and j in C}
    if len(marks)<4:continue
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    for j in range(max(0,10-n),3):
     for absent in combinations(range(6),6-j):
      if any(not N[v] and len(T[v])>=2 and not any(T[v]=={g,(g+1)%6} for g in absent) for v in V):continue
      W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in absent)}
      if any(len(S[i]&set(C))<2 for v in set(V)-W for i in S[v]):continue
      if any(not N[v] and tuple(sorted((v,w)))in M for v in V for w in set(V)-W): continue
      extra={v:next(g for g in absent if T[v]=={g,(g+1)%6})for v in V if not N[v] and len(T[v])==2}
      assert len(extra)==len(set(extra.values()))
      assert marks<={(0,4),(1,3),(1,5),(2,4),(3,5)}
      ct['all',j,n,len(marks)]+=1
      b=max(len(U)for r in range(len(extra)+1)for U in combinations(extra,r) if all((i,k)not in G and (i,k)not in M for i,k in combinations(U,2)))
      if j+b>=3:ct[3]+=1;continue
      if j+b==2:ct[2]+=1;continue
      assert j+b==1
      d=(0,4)not in marks
      c=lambda i:(2-i)%6 if d else i
      x=lambda i:(1-i)%6 if d else i
      mm=tuple(sorted(min(c(i),c(k))*10+max(c(i),c(k))for i,k in marks))
      assert mm==(4,13,15,35)
      act={(tuple(sorted(c(i)for i in N[v])),tuple(sorted(c(i)for i in T[v])),x(max(i for i in range(6) if C[i]<v)))for v in V if N[v]}
      if ((5,),(0,4),1)in act:ct['equilateral']+=1
      else:
       assert ((3,4),(2,),0)in act
       ct['apex']+=1
print('graphs',ct['graphs'])
for j in range(3):
 for n in range(8,12):
  f=ct['all',j,n,4];g=ct['all',j,n,5]
  if f+g:print('j,e',j,n,'four five',f,g)
print('three or more',ct[3],'two',ct[2],'one equilateral apex',ct['equilateral'],ct['apex'])
