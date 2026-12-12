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
  for n in [9]:
   for M in combinations(possible,n):
    if not all(compatible(e,f,G,1)for e,f in combinations(M,2)):continue
    ct[n]+=1
    marks={(C.index(i),C.index(j)) for i,j in M if i in C and j in C}
    N={v:{C.index(i)for i in C if tuple(sorted((v,i)))in G} for v in V}
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    assert not all(N.values())
    assert marks<={(0,4),(1,2),(1,5),(2,4),(3,5)} and len(marks)>=3
    def enough(m):return (0,4)in m and bool(m&{(1,2),(2,4)})
    assert enough(marks)or enough({tuple(sorted(((3-i)%6,(3-j)%6)))for i,j in marks})
    if not enough(marks):continue
    ct['normalized']+=1
    A={v for v in V if 4 in N[v] and 3 in T[v]}
    B={v for v in V if 5 in N[v] and 0 in T[v]}
    small=not marks&{(1,5),(2,4)}
    def W(k):return {v for v in V if not N[v] and {k,k+1}<=T[v]}
    if not W(1):
     ct['X1']+=1
     assert not any(N[v]&{1,2}for v in V)
     if small and not(A or B):
      assert any(not N[v] and 1 in T[v] and tuple(sorted((w,v)))in M for w in W(4)for v in V)
    if not W(4):
     ct['X4']+=1
     assert {(0,4),(1,2),(3,5)}<=marks
     assert A or B or not any(N[v]&{4,5}for v in V)
     if small:assert W(1)or any(5 in T[v]for v in A)
assert ct==Counter({'graphs':1000,9:225,'normalized':212,'X1':114,'X4':91})
print("graphs",ct['graphs'],"marks",ct[9],"normalized",ct['normalized'],"X1",ct['X1'],"X4",ct['X4'])
