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
def census(kind,e):
 for cp in combinations(range(1,9),5):
  C=(0,)+cp
  V=tuple(i for i in B if i not in C)
  def edge(i,j):return tuple(sorted((C[i%6],C[j%6])))

  g={edge(i,j)for i,j in G0[kind]}
  for G in extensions(g,[e for e in combinations(B,2)if set(e)&set(V) and all(crosses(e,f)for f in g)]):
   S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
   active={u for u in B if S[u]}
   if len(active)<8:continue
   if not set(C)<=active:continue


   cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
   for L in clique(cand,e,G):
    N={u:{v for v in B if tuple(sorted((u,v))) in L} for u in B}
    yield C,S,N,G,L
G0=[((0,1),(0,2),(1,5)),((0,2),(0,3),(1,3))]
def side(i,j):
 return (i-j)%9 in (1,8)
def check(data):
 C,S,N,G,L=data
 A={i for i in B if S[i]}
 F={i for i in A if not S[i]&set(C)}
 def sides(T):
  return [(i,j)for i,j in combinations(sorted(T),2) if side(i,j) and len(S[i])==1 and S[i]==S[j]]
 M=sides(A-F)
 assert len(M)<=1
 if len(A)==9 or len(sides(F))<len(F)-1:return 0
 if len(F)==2 and len(L)==6:return 1
 z=next(iter(set(B)-A))
 def valid(i):
  if not side(i,z):return False
  P=next(iter(S[i]))
  if not N[z]<={P}|S[P]:return False
  if P in N[z]:
   s=1 if (i+1)%9==z else -1
   for j in N[P]-{z}:
    if 0<(s*(j-z))%9<(s*(P-z))%9:return False
  return True
 assert not any(valid(i) for i in F)
 assert not any(valid(i) for pair in M for i in pair)
 return 2
for kind in [0,1]:
 for e in [6,7]:
  z=Counter(map(check,census(kind,e)))
  print('graph',kind,'marks',e,'total',sum(z.values()),'not chain',z[0],'two leaves at six',z[1],'no inactive contact',z[2])
