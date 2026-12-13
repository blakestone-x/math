"""At least eight diameter endpoints on a strict nonagon; six marks."""
from itertools import combinations
from collections import Counter


H=range(9)
edges=list(combinations(H,2))
D9=[tuple((k+s*i)%9 for i in H) for k in H for s in (1,-1)]

def perm(E,v):
    return tuple(sorted(tuple(sorted((v[i],v[j]))) for i,j in E))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def graphs(G,tail):
    A={i for e in G for i in e}
    if len(A)>=8 and tuple(sorted(G))==min(perm(G,v) for v in D9):
        yield G,A
    for k,e in enumerate(tail):
        after=[f for f in tail[k+1:] if diagonal(e,f,set(),1)]
        yield from graphs(G|{e},after)

def marks(G):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    auto=[v for v in D9 if perm(G,v)==tuple(sorted(G))]
    for n in [6]:
        for U in combinations(cand,n):
            if not all(diagonal(e,f,G,1) for e,f in combinations(U,2)):continue
            if U==min(perm(U,v) for v in auto):yield set(U)


def pair(i,j):return tuple(sorted((i,j)))

def rows():
 for G,A in graphs(set(),edges):
  N={i:{sum(e)-i for e in G if i in e} for i in H}
  T={j for i in A for j in sorted(N[i],key=lambda j:(j-i)%9)[1:-1]}
  B=sorted(A-T)
  if len(B)<5:continue
  assert any(len(set(u+v))==4 and sum(set(e)<=set(u+v)for e in G)==2 for u,v in combinations(G,2)) or (len(B)==5 and all(len(N[i]-T)==2 for i in B))
  for M in marks(G):
   for k in range(len(B)):
    D=(B+B)[k:k+len(B)]
    C=D[:5]
    J={pair(i,j)for i,j in zip(C,C[1:])}
    if all(set(e)&set(C) for e in G|M):continue
    X=set(H)-A
    if X:
     hits=tuple(sorted(sum(e)-i for i in X for e in M if i in e))
     if len(hits)>2 or len(hits)==2 and hits not in {pair(i,j) for i,j in zip(D[4:],D[5:]+D[:1])}:continue
    yield G,A,N,T,D,C,J,M

def ch(r):
 G,A,N,T,B,C,J,M=r
 # Geometric checks used at all stages.
 assert len(B)>=5
 assert not any(N[i]&N[j] for i,j in G)
 assert all(len(N[i]&N[j])<=1 for i,j in combinations(A,2))
 assert any(len(set(u+v))==4 and sum(set(e)<=set(u+v)for e in G)==2 for u,v in combinations(G,2))
 assert all(len(N[i]-T) in (1,2)for i in B)
 L={i:{j for j in N[i] if len(N[j])==1} for i in A}
 k=sum(max(0,len(q)-1)for q in L.values())
 if k==0:return 'zero'
 z=set(H)-A
 E={i for e in M if set(e)&z for i in e if i in A}
 def alt(i):
  if len(N[i])!=1:return set()
  P=next(iter(N[i]))
  vv={R for R in N[P]-T-{i} if all(diagonal(pair(i,R),f,G,1)for f in G)}
  def between(p,q):
   return any(0<(u-p)%9<(q-p)%9 for u in C if u not in N[P])
  return {R for R in vv if not (between(P,R) and between(R,P))}
 def support(i):return (N[i]-T)|alt(i)
 def extra(i):return z and (i-next(iter(z)))%9 in (1,8) and E<=support(i)
 missing={i for i in A if not support(i)&set(C)}
 forced=len(missing)-int(any(extra(i)for i in missing))
 if forced>=k:return 'miss'
 assert len(A)==8
 if k>=3:
  assert k==4 and len(B)==6
  W=J|({tuple(sorted(E))} if len(E)==2 else set())
  for h in range(6):
   for s in (-1,1):
    (P,Q,X,R,S,Y)=w=[B[(h+s*j)%6]for j in range(6)]
    U=set(combinations(sorted(B),2))
    if G&U!={pair(P,X),pair(P,R),pair(Q,S),pair(Q,Y)}:continue
    if M&U!={pair(P,Q),pair(P,S),pair(Q,R),pair(X,Y)}:continue
    if {pair(R,S),pair(S,Y)}<=W:
     if '--stars' in sys.argv:print(sorted(G),sorted(M),C,w)
     return 'stars'
  assert False
 assert not any(alt(i) for V in L.values()if len(V)>1 for i in V)
 assert E
 piv={i for i in A if len(N[i])>1}
 bad={i for i in piv if len(N[i])!=2 or len(L[i])!=2}
 if len(bad)<k:
  assert any(len(U:=set().union(*v))==6 and sum(set(e)<=U for e in G)==3 for v in combinations(G,3))
 for P,V in L.items():
  if len(V)<3:continue
  assert len(V)==3 and E
  R=A-V-{P}
  assert len(R)==4 and len(N[P]&R)<=1
  assert sum(set(e)<=R for e in G)<=3
  assert any(set(u+v)==R for u,v in combinations(G,2))
  return 'three leaves'
 return 'short groups'
import sys
L=list(rows())
print('six marks',len(L),sorted(Counter(map(ch,L)).items()))
