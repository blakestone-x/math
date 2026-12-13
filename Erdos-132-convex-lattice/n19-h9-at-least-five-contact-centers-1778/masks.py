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
ct=Counter()
for G,A in graphs(set(),edges):
 N={i:{sum(e)-i for e in G if i in e} for i in H}
 T={j for i in A for j in sorted(N[i],key=lambda j:(j-i)%9)[1:-1]}
 B=sorted(A-T)
 for M in marks(G):
  ct['initial',len(M)]+=1
  assert len(B)>=5
  g={e for e in G if set(e)<=set(B)}
  if not any(len(set(a+b))==4 and sum(set(e)<=set(a+b) for e in g)==2 for a,b in combinations(g,2)):
   assert len(B)==5 and all(len(N[i]-T)==2 for i in B)
  if len(M)==6:continue
  flanks={pair(*(N[i]-T)) for i in B if len(N[i]-T)==2}
  for p in range(len(B)):
   C=(B+B)[p:p+4]
   J={pair(i,j) for i,j in zip(C,C[1:])}
   if flanks&J-M:continue
   ct["chain",len(A)]+=1
   if any(all(set(e)&(set(C)|{v}) for e in G|M) for v in set(H)-set(C)):continue
   ct["cover passes",len(A)]+=1
   X=sorted(A)
   i=X.index(C[0])
   w=(X+X)[i:i+8]
   assert len(X)==8 and w[:4]==C
   assert all(pair(w[j],w[j+4]) in G for j in range(4))
   ct["extra diameter pairs",len(G)-4]+=1
print(sorted(ct.items()))
