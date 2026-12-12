"""Nine-hull crossing census with all six centers isolated."""
from itertools import combinations
from collections import Counter
H=tuple(range(6))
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
Vsets=[(0,u,v)for u,v in combinations(range(1,9),2)if u<=v-u<=9-v]
ct=Counter()
for G in extensions(set(),list(combinations(B,2))):

 S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
 active={u for u in B if S[u]}
 if len(active)<6:continue
 exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1])for i in B))
 for V in Vsets:
  C=[i for i in B if i not in V]
  if not set(C)<=active-exc:continue
  if any(i in C and j in C for i,j in G):continue
  ct['base']+=1
  assert all(len(set(C)&S[v])==2 for v in V)
  cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
  for n in range(5,len(cand)+1):
   for j in range(max(0,10-n),6):
    for M in clique(cand,n,G):
     for absent in combinations(H,6-j):
      W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in absent)}
      if set(V)!=W:continue
      assert V==(0,1,2)
      assert G=={(0,3),(0,4),(1,5),(1,6),(2,7),(2,8)}
      assert M<={(0,2),(0,5),(1,4),(1,7),(2,6),(3,8)}
      assert 5 in absent
      ct[n,j]+=1
assert ct==Counter({(5,5):6,(6,4):5,(6,5):1,"base":2})
print("graphs",ct["base"])
for e,j in ((5,5),(6,4),(6,5)):print("marks",e,"occupied",j,"rows",ct[e,j])
