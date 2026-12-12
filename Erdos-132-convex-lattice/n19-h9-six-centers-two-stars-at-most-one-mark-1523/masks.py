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
    if len(marks)!=2:continue
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    for j in range(max(0,10-n),6):
     for absent in combinations(range(6),6-j):
      if any(not N[v] and len(T[v])>=2 and not any(T[v]=={g,(g+1)%6} for g in absent) for v in V):continue
      extra={v:next(g for g in absent if T[v]=={g,(g+1)%6})for v in V if not N[v] and len(T[v])==2}
      b=max(len(U)for r in range(len(extra)+1)for U in combinations(extra,r) if all((i,k)not in G and (i,k)not in M for i,k in combinations(U,2)))
      assert len(extra)==len(set(extra.values()))
      if (0,4) in marks and (1,3) not in marks:
       marks2={(min((1-i)%6,(1-k)%6),max((1-i)%6,(1-k)%6))for i,k in marks}
      else:marks2=marks
      centers=tuple(sorted(10*i+k for i,k in marks2))
      mode=[(1,13),(1,25),(4,13),(13,25)].index(centers)
      assert n+2*j<=18 and j+b>=2
      if mode!=3:continue
      if j+b==2:
       assert n+2*j<=14
       c=lambda i:(1-i)%6 if (0,4) in marks else i
       found=False
       for k in (0,1):
        A,B=({3},{2,4}) if not k else ({3,4},{2,5})
        if any(v<C[1] and {c(i)for i in N[v]}==A and {c(i)for i in T[v]}==B for v in V):
          found=True
          ct['Y',k]+=1
          break
       assert found
      ct[mode,min(j+b,3)]+=1
print('graphs',ct['graphs'])
print('mode 3 rows',ct[3,2],ct[3,3])
print('Y alternatives',ct['Y',0],ct['Y',1])
