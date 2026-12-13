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


def edge(i,j):return tuple(sorted((i,j)))

def matching(g,r):
 return any(len(set().union(*L))==2*r for L in combinations(g,r))

def induced(g,r):
 return any(len(U:=set().union(*L))==2*r and sum(set(e)<=U for e in g)==r
            for L in combinations(g,r))

ct=Counter()
for G,A in graphs(set(),edges):
 N={i:{sum(e)-i for e in G if i in e} for i in H}
 for M in marks(G):
  assert all(not N[i]&N[j] for i,j in G)
  assert all(len(N[i]&N[j])<=1 for i,j in combinations(A,2))
  assert matching(G,3)
  T={j for i in A for j in sorted(N[i],key=lambda j:(j-i)%9)[1:-1]}
  pv={i for i in A if len(N[i])>=2}
  leaf={i:{j for j in N[i] if len(N[j])==1} for i in pv}
  cap=sum(max(0,len(L)-1) for L in leaf.values())
  assert cap<=2
  ct["cap",cap]+=1
  if cap==0:continue
  assert all(any(i in e for e in M) for i in set(H)-A)
  for P,L in leaf.items():
   if len(L)<2:continue
   for i in L:
    for R in N[P]-T-{i}:
     assert any(not diagonal(edge(i,R),e,G,1) for e in G)
  non={i for i in pv if len(N[i])!=2 or len(leaf[i])!=2}
  if len(non)<cap:
   assert induced(G,3)
   active={e for e in G|M if set(e)<=A}
   assert not any(all(len(set(e)&set(U))==1 for e in active)
                  for k in range(len(A)//2+1) for U in combinations(A,k))
   ct["equal gap candidates",cap]+=1
  for P,L in leaf.items():
   if len(L)!=3:continue
   assert len(A)==8
   V=A-L-{P}
   assert len(V)==4
   assert any(set(a+b)==V and
              sum(set(e)<=V for e in G)<=3 and len(N[P]&V)<=1
              for a,b in combinations(G,2))
   ct["triple",len(G)]+=1

for k,n in sorted(ct.items()):print(*k,n)
