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
  for n in range(8,len(possible)+1):
   for M in combinations(possible,n):
    if not all(compatible(e,f,G,1)for e,f in combinations(M,2)):continue
    marks={(C.index(i),C.index(j))for i,j in M if i in C and j in C}
    if len(marks)!=2:continue
    T={v:{C.index(i)for i in C if tuple(sorted((v,i)))in M} for v in V}
    for j in range(max(0,10-n),3):
     for absent in combinations(range(6),6-j):
      if any(not N[v] and len(T[v])>=2 and not any(T[v]=={g,(g+1)%6} for g in absent) for v in V):continue
      W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in absent)}
      if any(len(S[i]&set(C))<2 for v in set(V)-W for i in S[v]):continue
      if any(not N[v] and tuple(sorted((v,w)))in M for v in V for w in set(V)-W): continue
      Z={v for v in V if not S[v]}
      M0=[(i,k)for i,k in combinations(H,2)if (k-i)in(1,8)and S[i]==S[k]and len(S[i])==1]
      nn=len([v for v in Z if not any(v in e for e in M)])
      extra={v:next(g for g in absent if T[v]=={g,(g+1)%6})for v in V if not N[v] and len(T[v])==2}
      b=max(len(U)for r in range(len(extra)+1)for U in combinations(extra,r) if all((i,k)not in G and (i,k)not in M for i,k in combinations(U,2)))
      assert len(extra)==len(set(extra.values()))
      ct["input",j,n]+=1
      W0=set(range(6))-set(absent)
      if j+b>=4:ct['4']+=1;continue
      if j+n==10:
       assert len(M0)<=1
       assert not nn
       assert all(not S[i]&S[k] for i,k in G)
       assert all(len(S[i]&S[k])<2 for i,k in combinations(H,2))
       assert all(any(i<c<k for c in C) and any(c<i or c>k for c in C)for i,k in G)
       if M0:
        (i,k),=M0
        assert next(iter(S[i])) in C and not all(any((v-w)%9 in (1,8) for w in Z)for v in (i,k))
       if ({2,5}-set(absent)) or ({2,5} & set(extra.values())):ct['strict']+=1;continue
      def choices():
       for d in (0,1):
        c=lambda i:(2-i)%6 if d else i
        x=lambda i:(1-i)%6 if d else i
        mms=tuple(sorted(min(c(i),c(k))*10+max(c(i),c(k))for i,k in marks))
        for r in range(len(extra)+1):
         for U in combinations(extra,r):
          if any((i,k)in G or (i,k)in M for i,k in combinations(U,2)):continue
          ids={x(i) for i in W0|{extra[v] for v in U}}
          if set(mms)<={13,15,24,35} and ({3,4}<=ids or ({2,5}<=ids and mms in ((13,15),(13,35)))):
           for t in V:
            if not (C[1 if d else 0]<t<C[2 if d else 1] and {c(i)for i in N[t]}=={3}
              and {c(i)for i in T[t]}=={2,4}):continue
            if any(tuple(sorted((t,v)))in M or tuple(sorted((t,v)))in G for v in U):continue
            yield ('mirror',mms,tuple(sorted(ids)))
          if j+n==10 and mms in ((4,13),(4,35),(13,35))and len(ids)==3:
           assert j+n==10
           yield ('rank',mms,tuple(sorted(ids)))
      ch=list(choices())
      assert ch,(V,G,M,absent,extra)
      kind,pairs,ids=min(ch)
      if kind=='mirror':
       ct['mirror']+=1
      else:
       assert ids in ((0,1,3),(0,3,4))
       ct[pairs,ids]+=1
print('graphs',ct['graphs'])
print('input j,e,count',*sorted((k[1],k[2],v)for k,v in ct.items()if k[0]=='input'))
print('four strict mirror',ct['4'],ct['strict'],ct['mirror'])
for pairs in ((4,13),(4,35),(13,35)):
 print('rank',*pairs,'X013 X034',ct[pairs,(0,1,3)],ct[pairs,(0,3,4)])
