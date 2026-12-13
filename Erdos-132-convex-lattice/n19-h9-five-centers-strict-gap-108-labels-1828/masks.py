"""At least eight diameter endpoints on a strict nonagon; seven marks."""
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
    for n in [7]:
        for U in combinations(cand,n):
            if not all(diagonal(e,f,G,1) for e,f in combinations(U,2)):continue
            if U==min(perm(U,v) for v in auto):yield set(U)


def pair(i,j):return tuple(sorted((i,j)))

def rows():
 for G,A in graphs(set(),edges):
  if len(G)==4:continue
  N={i:{sum(e)-i for e in G if i in e} for i in H}
  T={j for i in A for j in sorted(N[i],key=lambda j:(j-i)%9)[1:-1]}
  B=sorted(A-T)
  if len(B)<5:continue
  for M in marks(G):
   forbid={j for i in A for j in sorted(N[i]|{sum(e)-i for e in M if i in e},key=lambda j:(j-i)%9)[1:-1]if pair(i,j) in M}
   flanks={pair(*(N[i]-T)) for i in B if len(N[i]-T)==2}
   for k in range(len(B)):
    D=(B+B)[k:k+len(B)]
    C=D[:5]
    if forbid&set(C):continue
    J={pair(i,j)for i,j in zip(C,C[1:])}
    if all(set(e)&set(C) for e in G|M):continue
    X=set(H)-A
    if X:
     hits=tuple(sorted(sum(e)-i for i in X for e in M if i in e))
     if not set(hits)<=set(B):continue
     if len(hits)>2 or len(hits)==2 and hits not in {pair(i,j) for i,j in zip(D[4:],D[5:]+D[:1])}:continue
    yield G,A,N,T,D,C,J,M,flanks

def row7():
 for G,A,N,T,D,C,J,M,F in rows():
  if len(M)!=7:continue
  L=set(H)-A
  f={i for i in A if N[i].isdisjoint(C)}
  d={i for i in A-f if len(N[i])==1}
  h={pair(i,(i+1)%9)for i in f if (i+1)%9 in f and len(N[i])==1 and N[i]==N[(i+1)%9]}
  a={pair(i,(i+1)%9)for i in d if (i+1)%9 in d and N[i]==N[(i+1)%9]}
  yield G,A,N,T,D,C,J,M,F,L,f,h,a
def s(E):return ''.join(str(i)+str(j)for i,j in sorted(E))

def seven():
 for G,A,N,T,D,C,J,M,F,L,f,h,a in row7():
  def alt(i):
   if len(N[i])!=1:return set()
   P=next(iter(N[i]))
   vv={R for R in N[P]-T-{i} if all(diagonal(pair(i,R),w,G,1)for w in G)}
   def between(p,q):
    return any(0<(u-p)%9<(q-p)%9 for u in C if u not in N[P])
   return {R for R in vv if not (between(P,R) and between(R,P))}
  S={i:(N[i]-T)|alt(i)for i in A}
  E={i for e in M if set(e)&L for i in e if i in A}
  z=next(iter(L),None)
  def extra(i):
   if not L or (i-z)%9 not in (1,8) or not E<=S[i]:return False
   q=next(iter(N[i]))
   if len(N[i])!=1 or q not in E:return True
   t=1 if (z-i)%9==1 else -1
   return not any(q in e and 0<((sum(e)-q-z)*t)%9<((q-z)*t)%9 for e in M)
  bad={i for i in f if S[i]&set(C)}
  score=max(sum(sum(set(e)<=set(u+v) for e in G)==2 for u,v in combinations(V,2)) for V in combinations(G,3) if len(set().union(*V))==6)
  yield G,A,N,T,D,C,J,M,F,L,f,h,a,bad,E,S,score,{i for i in A if extra(i)}

def p6(A,G,J):
 for S in combinations(sorted(A),6):
  if sum(set(e)<=set(S)for e in J)<3:continue
  for k in S:
   for t in (1,-1):
    U=sorted(S,key=lambda i:((i-k)*t)%9)
    if {pair(U[i],U[j])for i,j in [(0,2),(0,3),(1,3),(1,4),(2,5)]}=={e for e in G if set(e)<=set(U)}:return U
 return None

import sys
def letters(E):return ''.join(map(str,E))
def verdict(r,ledger):
 G,A,N,T,D,C,J,M,F,L,f,h,a,bad,E,S,score,Z=r
 V=J|({tuple(sorted(E))}if len(E)==2 else set())
 assert all(not N[i]&N[j]for i,j in G)
 assert all(len(N[i]&N[j])<=1 for i,j in combinations(A,2))
 w=p6(A,G,V)
 if w:
  ids=[i for i in range(6) if pair(w[i],w[(i+1)%6])in V]
  assert len(ids)>=3
  if '--p6'in sys.argv:print(s(G),s(M),letters(C),letters(w),letters(ids))
  return 'path'
 assert score>=2 and not bad
 v=bool(Z&f)
 delta=len(f)-len(h) if f else -1
 if len(a)+v<delta:return 'budget'
 assert len(A)==8 and len(a)<=2
 assert not Z&set().union(*a)
 assert all(S[i]==N[i]for e in a for i in e)
 miss={i for i in A-f if len(N[i])>=2 and
       (len(N[i])!=2 or any(len(N[j])!=1 for j in N[i])or tuple(sorted(N[i]))not in V)}
 big=len(a)+v>=delta+len(miss)
 share=len(set().union(*a))<2*len(a)
 pivots=set().union(*(N[i]for e in a for i in e))
 adjacent=any(set(e)<=pivots for e in G)
 small=v+int(share or adjacent)>=delta
 if not(big or small):return 'losses'
 lab='both' if big and small else 'big' if big else 'small'
 if ledger:print(s(G),s(M),letters(C),s(V),lab)
 return lab

if __name__=='__main__':
 c=Counter(verdict(r,'--ledger'in sys.argv) for r in seven())
 print('total',sum(c.values()),'stages',sorted(c.items()))
 print('remaining',c['big']+c['small']+c['both'])
 assert c==Counter(path=510,budget=1515,losses=116,big=59,small=19,both=30)
