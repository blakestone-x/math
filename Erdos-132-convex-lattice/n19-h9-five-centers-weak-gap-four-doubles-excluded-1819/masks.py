"""At least eight diameter endpoints on a strict nonagon; six or seven marks."""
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
    for n in [6,7]:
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
    if any(e in flanks-M for e in J):continue
    if X and len(hits)==2:J.add(hits)
    yield G,A,C,J,M

def s(E):
 return ''.join(str(i)+str(j) for i,j in sorted(E))
def letters(L):
 return ''.join(map(str,L))
def induced(g):
 for T in combinations(g,3):
  S=set().union(*T)
  if len(S)==6 and sum(set(e)<=S for e in g)==3:yield set(T)

def check(g,m,j):
 good=list(induced(g))
 assert any(len(R & V)==2 and len(set().union(*(R^V)))==3 for R,V in combinations(good,2))
 for i in range(8):
  for t in (1,-1):
   L=[(i+t*k)%8 for k in range(8)]
   for sig in range(2):
    for ai,ak,af,aq,ao in combinations(range(1,8),5):
     b,p,k,f,q,o=[L[x]for x in [0,ai,ak,af,aq,ao]]
     if sig:b,p,k,f,q,o=p,b,k,q,f,o
     if {pair(b,f),pair(p,q),pair(k,o)} not in good:continue
     if pair(b,q)not in m:continue
     if any(pair(x,y) not in j or pair(x,y) in m for x,y in [(b,p),(f,q),(p if not sig else b,k)]):continue
     z=pair(k,f if not sig else q)
     w=pair(p,f)in m
     if z in j and z not in m and not(sig and w):
      yield ('front' if sig else 'full' if w else 'half',letters([b,p,k,f,q,o]))
     if w and not sig and {pair(o,p),pair(k,q)}&m and not ({pair(k,b),pair(k,f),pair(o,b),pair(o,f),pair(o,q)}&m):
      yield ('extra',letters([b,p,k,f,q,o]))

import sys
cnt=Counter()
for G,A,C,J,M in rows():
 L=sorted(A,key=lambda j:(j-C[0])%9)
 assert len(A)==8 and C==L[:5]
 def restrict(E):return {pair(L.index(i),L.index(j))for i,j in E if set((i,j))<=A}
 g,m,j=map(restrict,(G,M,J))
 tests=list(check(g,m,j))
 assert tests
 name,word=min(tests,key=lambda x:(['full','half','front','extra'].index(x[0]),x[1]))
 cnt[name]+=1
 if '--ledger'in sys.argv: print(s(G),s(M),letters(C),letters(L),s(g),s(m),s(j),name,word)
print(cnt)
assert sum(cnt.values())==192
