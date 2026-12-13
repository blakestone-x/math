from itertools import combinations
from collections import Counter
def crosses(e,f):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 return e in {(a,c),(b,d)}
B=tuple(range(9))
def extensions(G,rest):
 yield G
 for t,e in enumerate(rest):
  yield from extensions(G|{e},[f for f in rest[t+1:]if crosses(e,f)])
def possible(e,f,G,need):
 if crosses(e,f):return True
 a,b,c,d=sorted(e+f)
 return len({(a,c),(b,d)}&G)>=need
def clique(rest,n,G):
 if n==0:
  yield set();return
 for j,e in enumerate(rest[:len(rest)-n+1]):
  tail=[f for f in rest[j+1:]if possible(e,f,G,1)]
  for Q in clique(tail,n-1,G):yield {e}|Q
def show(e):return ''.join(''.join(map(str,x)) for x in sorted(e))
def digits(s):return ''.join(map(str,sorted(s)))
Y={0,1,2,3,4,5}
def census(e):
 for cp in combinations(range(1,9),5):
  C=(0,)+cp
  V=tuple(i for i in B if i not in C)
  def edge(i,j):return tuple(sorted((C[i%6],C[j%6])))
  slots={v:max(i for i,c in enumerate(C)if c<v)for v in V}
  if (1) not in slots.values(): continue
  g={edge(i,j)for i,j in ((0,2),(0,3),(1,4))}
  for G in extensions(g,[e for e in combinations(B,2)if set(e)&set(V) and all(crosses(e,f)for f in g)]):
   S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
   active={u for u in B if S[u]}
   if len(active)<8:continue
   exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1]) for i in B))
   if not set(C)<=active-exc:continue
   assert all(slots[v]==1 for v in S[C[5]])
   vacant=set()
   for v in V:
    for x in S[v]&set(C):
     if x!=0 or slots[v]!=2:vacant.add(slots[v])
   assert (1) in vacant
   cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
   for M in clique(cand,e,G):
    cm=show({(C.index(a),C.index(b)) for a,b in M if a in C and b in C})
    N={u:{v for v in B if tuple(sorted((u,v)))in M}for u in B}
    if any(any(i in C and i in N[u] for i in sorted(N[u]|S[u],key=lambda x:(x-u)%9)[1:-1])for u in B):continue
    actual=[]
    for u in B:
     if S[u]&set(C):continue
     nset=N[u]&set(C)
     if len(nset)<2:continue
     actual.append(next((i for i in Y if {C[i],C[(i+1)%6]}==nset),-1))
    if len(actual)!=len(set(actual))or -1 in actual:continue
    vacant2=vacant|set(actual)
    for j in [10-e]:
     for J in combinations(Y-vacant2-{2},j):
      yield C,V,G,M,cm,S,J

for e in [6,7,8]:
 r=list(census(e))
 h=[]
 for C,V,G,M,cm,S,J in r:
  def mark(i,j):return (C[i],C[j])in M
  assert all((C[i],C[j])not in M for i,j in [(0,1),(2,3),(3,4),(2,4),(1,2)])
  if 0 in J and 3 in J and (mark(0,4)or mark(1,3)):continue
  h.append((C,V,G,M,cm,S,J))
 b=[x for x in h if 0 in x[-1] and 3 in x[-1]]
 print('e',e,'labels',len(r),'remaining',len(h),'both',len(b),sorted(Counter(x[4]for x in b).items()))
 if e==6:assert len(h)==17 and all(0 in x[-1] and 3 in x[-1] for x in h)
