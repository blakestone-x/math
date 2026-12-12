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
    if len(marks)!=2:continue
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    for absent in combinations(range(6),3):
     if any(not N[v] and len(T[v])>=2 and not any(T[v]=={g,(g+1)%6} for g in absent) for v in V):continue
     W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in absent)}
     if any(len(S[i]&set(C))<2 for v in set(V)-W for i in S[v]):continue
     if any(not N[v] and tuple(sorted((v,w)))in M for v in V for w in set(V)-W): continue
     Z={v for v in V if not S[v]}
     M0=[(i,k)for i,k in combinations(H,2)if (k-i)in(1,8)and S[i]==S[k]and len(S[i])==1]
     nn=len([v for v in Z if not any(v in e for e in M)])

     if any(not N[v] and len(T[v])==2 for v in V):
      ct['transfer']+=1
      continue
     if n==7 and not {2,5}<=set(absent):
      assert nn<=1 and len(M0)<=1
      assert all(not S[i]&S[k] for i,k in G)
      assert all(len(S[i]&S[k])<2 for i,k in combinations(H,2))
      assert all(any(i<c<k for c in C) and any(c<i or c>k for c in C)for i,k in G)
      if M0:
       (i,k),=M0
       assert next(iter(S[i])) in C
       assert not all(any((v-w)%9 in (1,8) for w in Z)for v in (i,k))
      ct['support',len(M0)]+=1
      continue
     opts=[]
     for d in (0,1):
      c=lambda i:(2-i)%6 if d else i
      mm=tuple(sorted(min(c(a),c(b))*10+max(c(a),c(b))for a,b in marks))
      if not set(mm)<={13,15,24,35}:continue
      obs={(1-i)%6 if d else i for i in range(6)if i not in absent}
      for v in V:
       if not C[1 if d else 0]<v<C[2 if d else 1]:continue
       if {c(i)for i in N[v]}!={3}:continue
       if {c(i)for i in T[v]}=={2,4}:
        if {3,4}<=obs:opts.append(('mirror',mm,24))
        if {2,5}<=obs and mm in ((13,15),(13,35)):opts.append(('mirror',mm,36))
       if {c(i)for i in T[v]}!={4} or 35 in mm or not {3,4}<=obs:continue
       for u in V:
        if not C[5 if d else 2]<u<(9 if d else C[3]):continue
        if {c(i)for i in N[u]}=={0} and {c(i)for i in T[u]}=={5} and tuple(sorted((u,v)))in M:
         opts.append(('bridge',mm,24))
     assert opts
     ct[min(opts)]+=1
print('diameter assignments',ct['graphs'])
print('transfer',ct['transfer'],'strict support',ct['support',0],ct['support',1])
for name in ('mirror','bridge'):
 for p in combinations((13,15,24,35),2):
  for mask in (24,36):
   if ct[name,p,mask]:print(name,*p,mask,ct[name,p,mask])
