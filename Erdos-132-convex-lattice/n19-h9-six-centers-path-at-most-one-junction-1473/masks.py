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
  for n in range(8,len(possible)+1):
   for M in combinations(possible,n):
    if not all(compatible(e,f,G,1)for e,f in combinations(M,2)):continue
    ct[n]+=1
    marks={(C.index(i),C.index(j)) for i,j in M if i in C and j in C}
    N={v:{C.index(i)for i in C if tuple(sorted((v,i)))in G} for v in V}
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    assert marks and marks<={(0,4),(1,2),(1,5),(2,4),(3,5)}
    assert not all(N.values())
    if any(not N[v] and ({1,2}<=T[v] or {4,5}<=T[v])for v in V):continue
    ct['retained']+=1
    assert marks&{(0,4),(3,5)} and len(marks)>=2
assert ct==Counter({'graphs':1000,8:1813,9:225,10:10,'retained':766})
print("graphs",ct['graphs'],"marks",ct[8],ct[9],ct[10],"retained",ct['retained'])
