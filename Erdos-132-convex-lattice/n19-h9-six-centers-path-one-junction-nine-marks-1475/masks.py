"""Necessary hull tests only. Python 3, assertions enabled."""
from itertools import combinations
from collections import Counter
H=range(9)
core={(0,2),(0,3),(1,3),(1,4),(2,5)}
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
  possible=[e for e in combinations(H,2)if e not in G and all(compatible(e,f,G,2)for f in G)]
  for n in range(10,len(possible)+1):
   for M in combinations(possible,n):
    if not all(compatible(e,f,G,1)for e,f in combinations(M,2)):continue
    ct[n]+=1
    marks={(C.index(i),C.index(j)) for i,j in M if i in C and j in C}
    N={v:{C.index(i)for i in C if tuple(sorted((v,i)))in G} for v in V}
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    if (2,4)not in marks:
     def f(i):return (3-i)%6
     marks={tuple(sorted((f(i),f(j))))for i,j in marks}
     N={v:{f(i)for i in t}for v,t in N.items()}
     T={v:{f(i)for i in t}for v,t in T.items()}
    assert {(0,4),(1,2),(2,4),(3,5)}<=marks
    assert any(not N[v] and {4,5}<=T[v]for v in V)
    if (1,5)in marks:ct['full']+=1
    else:
     assert any(4 in N[v] and {3,5}<=T[v]for v in V)
     ct['extra']+=1
assert ct==Counter({'graphs':1000,10:10,'full':8,'extra':2})
print("graphs",ct['graphs'],"ten marks",ct[10],"full",ct['full'],"extra",ct['extra'])
