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
  for n in range(7,len(possible)+1):
   for M in combinations(possible,n):
    if not all(compatible(e,f,G,1)for e,f in combinations(M,2)):continue
    marks={(C.index(i),C.index(j))for i,j in M if i in C and j in C}
    if len(marks)>1:continue
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    for j in range(max(0,10-n),4):
     for absent in combinations(range(6),6-j):
      if any(not N[v] and len(T[v])>=2 and not any(T[v]=={g,(g+1)%6} for g in absent) for v in V):continue
      W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in absent)}
      if any(len(S[i]&set(C))<2 for v in set(V)-W for i in S[v]):continue
      if any(not N[v] and tuple(sorted((v,w)))in M for v in V for w in set(V)-W): continue
      Z={v for v in V if not S[v]}
      M0=[(i,k)for i,k in combinations(H,2)if (k-i)in(1,8)and S[i]==S[k]and len(S[i])==1]
      nn=len([v for v in Z if not any(v in e for e in M)])
 
      assert not {2,5}<=set(absent)
      assert all(not S[i]&S[k] for i,k in G)
      assert all(len(S[i]&S[k])<2 for i,k in combinations(H,2))
      assert all(any(i<c<k for c in C) and any(c<i or c>k for c in C)for i,k in G)
      assert n<=8 and j>=2 and nn==0
      if n==10-j:
       assert len(M0)<=1
       if M0:
        (i,k),=M0
        assert next(iter(S[i])) in C
        assert not all(any((v-w)%9 in (1,8) for w in Z)for v in (i,k))
       ct[j,'support',len(M0)]+=1
       continue
      assert j==3 and n==8 and len(marks)==1 and not {2,5}&set(absent)
      def extra(g):
       return next((v for v in V if not N[v] and T[v]=={g,(g+1)%6}),None)
      mark,=marks
      if mark==(3,5):
       assert any(g not in absent or extra(g) is not None for g in (0,1))
       ct['35']+=1
      elif mark in ((1,3),(1,5)) and all(g not in absent or extra(g) is not None for g in (3,4)) and (3 not in absent or 4 not in absent):
       ct['13']+=1
      else:
       assert any(extra(g) is not None and extra(h) is not None and tuple(sorted((extra(g),extra(h))))not in (G|set(M)) for g,h in combinations(absent,2))
       ct['ordinary']+=1
assert ct==Counter({'graphs':1856,(3,'support',0):742,(3,'support',1):40,(2,'support',0):48,'ordinary':6,'13':4,'35':6})
print('graphs',ct['graphs'])
for k in range(4):print('full support forced',k,ct[k,'support',0],ct[k,'support',1])
print('three junctions, eight marks',ct['ordinary'],ct['13'],ct['35'])
