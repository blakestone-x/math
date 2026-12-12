"""Three isolated centers and a P3: strict-gap census. Run with assertions enabled."""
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

ct=Counter();stats=Counter()
def both(u,v,items):
 a,b=sorted((u,v))
 return any(a<i<b for i in items) and any(i<a or b<i for i in items)

def matching(G):
 for Q in combinations(G,3):
  points=set().union(*Q)
  if len(points)==6 and sum(set(e)<=points for e in G)==3:
   return True
 return False

for G in extensions(set(),list(combinations(B,2))):
 S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
 active={u for u in B if S[u]}
 if len(active)<6:continue
 exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1]) for i in B))
 for V in Vsets:
  C=[i for i in B if i not in V]
  if not set(C)<=active-exc:continue
  g={(C.index(i),C.index(j))for i,j in G if i in C and j in C}
  if len(g)!=2 or len(set().union(*g))!=3:continue
  h=tuple(sorted(min(v-u,6-v+u) for u,v in g))
  N={v:set(C)&S[v]for v in B}
  F={i for i in C if not N[i]}
  Z=set(B)-active
  assert len(F)==3 and len(Z)<=1 and matching(G)
  assert not any(S[u]&S[v]for u,v in G)
  assert all(len(S[u]&S[v])<=1 for u,v in combinations(B,2))
  for u,v in combinations(F,2):
   if len(S[u])==len(S[v])==1 and tuple(sorted(S[u]|S[v])) in G:
    a,b=S[u]|S[v]
    assert not Z and both(a,b,C)
  M0={(v,(v+1)%9)for v in B if len(S[v])==1 and S[v]==S[(v+1)%9]}
  E={i for i in F if len(S[i])==1 and any(not both(P,R,set(C)-N[P])
                                             for P in S[i] for R in N[P]-{i})}
  k=len(M0)+len(E)+len(Z)
  assert k<=3 and not E and h in {(1,2),(2,3)}
  ct[h,k]+=1

  cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
  for n in range(6,len(cand)+1):
   for M in clique(cand,n,G):
    T={v:{i for i in C if tuple(sorted((v,i)))in M}for v in B}
    if any(not N[v] and len(T[v])>2 for v in B):continue
    for j in range(max(0,10-n),6):
     for absent in combinations(H,6-j):
      if any(not N[v] and len(T[v])==2 and not any(T[v]=={C[g],C[(g+1)%6]} for g in absent)for v in B):continue
      W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in absent)}
      if any(len(N[i])<2 for v in set(V)-W for i in S[v]):continue
      if any(not N[v] and tuple(sorted((v,w)))in M for v in B for w in set(V)-W):continue
      strict=any(len(N[v])==2 and tuple(sorted(N[v])) not in M and
        any(N[v]=={C[t],C[(t+1)%6]} for t in set(H)-set(absent)) for v in B)
      b=n+j-10
      if strict and b==0:stats[h,'full']+=1
      elif strict and b==1 and k<=2:stats[h,'one']+=1
      elif strict and b==1:
       def allows(f,z):
        if (f-z)%9 not in (1,8):return False
        return not any(tuple(sorted((z,R))) in M
          for P in S[f] for R in set(B)-{f,z,P}-S[f]-S[P])
       if Z and not any(allows(f,z)for f in F for z in Z):stats[h,'inactive']+=1
       else:stats[h,'tight']+=1
      elif strict:stats[h,'two']+=1
      else:stats[h,'other']+=1

for h in ((1,2),(2,3)):
 print('steps',h,'graphs by k',*[ct[h,i]for i in range(4)])
 print('  discarded',*[stats[h,key] for key in ('full','one','inactive')])
 print('  retained',*[stats[h,key] for key in ('tight','two','other')])
assert sum(ct.values())==198 and sum(stats.values())==14701
assert sum(v for (h,key),v in stats.items() if key in ('tight','two','other'))==911
