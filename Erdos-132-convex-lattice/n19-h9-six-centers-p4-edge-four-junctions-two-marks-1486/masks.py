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
  possible=[e for e in combinations(H,2)]
  possible=[e for e in possible if e not in G and all(compatible(e,f,G,2)for f in G)]
  for n in range(6,len(possible)+1):
   for M in combinations(possible,n):
    if not all(compatible(e,f,G,1)for e,f in combinations(M,2)):continue
    marks={(C.index(i),C.index(j))for i,j in M if i in C and j in C}
    if len(marks)>1:continue
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    for absent in combinations(range(6),2):
     if any(not N[v] and len(T[v])>=2 and not any(T[v]=={g,(g+1)%6} for g in absent) for v in V):continue
     W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in absent)}
     if any(len(S[i]&set(C))<2 for v in set(V)-W for i in S[v]):continue
     if any(not N[v] and tuple(sorted((v,w)))in M for v in V for w in set(V)-W): continue
     Z={v for v in V if not S[v]}
     M0=[(i,j)for i,j in combinations(H,2)if (j-i)in(1,8)and S[i]==S[j]and len(S[i])==1]
     nn=len([v for v in Z if not any(v in e for e in M)])
     assert absent!=(2,5)
     assert all(not S[i]&S[j] for i,j in G)
     assert all(len(S[i]&S[j])<2 for i,j in combinations(H,2))
     assert all(any(i<c<j for c in C) and any(c<i or c>j for c in C)for i,j in G)
     assert n<=7
     if n==6:
      assert nn<=1 and len(M0)<=1
      if M0:
       (i,j),=M0;p=next(iter(S[i]))
       assert p in C and not all(any((v-w)%9 in (1,8) for w in Z) for v in (i,j))
      ct[6,len(M0)]+=1
      continue
     assert len(marks)==1
     e,=marks
     if e==(3,5):
      if absent==(0,1):
       assert any((N[v]=={3} and {2,4}<=T[v])or(N[v]=={5} and {0,4}<=T[v])for v in V)
       ct['mirror']+=1
      else:
       assert absent in ((0,3),(0,4),(1,3),(1,4))
       ct['chart35']+=1
     elif any(not N[v] and len(T[v])==2 for v in V):
      ct['extra']+=1
     else:
      assert absent==(0,1) and e in ((1,3),(1,5))
      ct['chart13']+=1
assert ct==Counter({(6,0):1974,'graphs':1856,(6,1):288,'extra':102,'chart35':42,'chart13':4,'mirror':4})
print("graphs",ct['graphs'],"six marks",ct[6,0],ct[6,1])
print("seven marks",ct['extra'],ct['chart35'],ct['chart13'],ct['mirror'])
