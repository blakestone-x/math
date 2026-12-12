from itertools import combinations,combinations_with_replacement
from collections import Counter
from functools import lru_cache
from incidence import crosses,O,fmt
import sys
def classified(n):
    E=list(combinations(range(n),2))
    inds=[set(T) for T in combinations(range(n),n-3)]
    hist=Counter()
    def visit(G,rest,L):
        def works(T):
            return sum(sum(i in e and len(T&set(e))==1 for e in G)<=2 for i in range(n) if i not in T)>=2
        status=0 if not L else 1 if any(works(T) for T in L) else 2
        hist[status]+=1
        if status!=1:yield G,status
        for i,p in enumerate(rest):
            yield from visit(G+[p],[q for q in rest[i+1:] if set(p)&set(q) or crosses(p,q)],
                        [T for T in L if not set(p)<=T])
    out=list(visit([],E,inds))
    print(n,'graph counts [no independent set, qualified, failed qualification]:',hist[0],hist[1],hist[2])
    assert (hist[0],hist[1],hist[2]) == ((89,8119,0) if n==8 else (1252,27856,108))
    return out
OS=[(set(G),set(sum(M,())), {i:set(v if u==i else u for u,v in G if i in (u,v)) for i in range(7)}) for G,M in O]
@lru_cache(None)
def possible(req,goods):
 req=set(req)
 allowed=[]
 for q,(G,M,N) in enumerate(OS):
  if not req<=G:continue
  if any(i in M for i,j in goods): continue
  if any(not N[i]<=set(j) for i,j in goods):continue
  allowed.append(q)
 return allowed
def canon(E):
 V=sorted(set(sum(E,())));n=len(V)
 return min(tuple(sorted(tuple(sorted(((V.index(u)-s)*f%n for u in p))) for p in E)) for f in (1,-1) for s in range(n))
def sequences(n):
 for t in range(3):
  for doubles in combinations(range(7),5+t):
   if n==8 and 0 in doubles and 6 in doubles:continue
   for skip in combinations_with_replacement(range(n-t),t):
    z=0; a=[]; slots=0; interior=set()
    for i in range(7):
     start=z
     if i or n==9:
      z+=1+skip.count(slots);slots+=1
      interior.update(range(start+1,z))
     a.append((start,z))
     if i not in doubles:
      z+=1+skip.count(slots);slots+=1
    assert z==n and slots==n-t
    C=tuple((u%n,v%n) for u,v in a)
    assert len(set(sum(C,())))==n-t
    yield t,C,{i%n for i in interior}
def rows(n):
 Gs=classified(n)
 result=Counter()
 K=Counter()
 for t,C,interior in sequences(n):
  # H_0 starts at 0; when n=8 it is the sole singleton center.
  for E,status in Gs:
   V=set(sum(E,()))
   if interior&V:continue
   N=[{b if a==i else a for a,b in E if i in (a,b)} for i in range(n)]
   goods=tuple((i,tuple(j for j,v in enumerate(C) if c in v)) for i,(u,w) in enumerate(C) if u!=w for c in N[u]&N[w])
   if len(goods)>=5:continue
   req=set()
   for side in [0,1]:
    H={pair[side]:i for i,pair in enumerate(C) if pair[0]!=pair[1]}
    for u,v in E:
     if u in H and v in H and v not in C[H[u]] and u not in C[H[v]]:
      req.add(tuple(sorted((H[u],H[v]))))
   sols=possible(tuple(sorted(req)),goods)
   if sols:
    assert status==0 and len(V)>=8 and t<=1
    if '--strict-rows' in sys.argv:
     for row in sols:
      G,M=O[row]
      print(n,t,fmt(C),'|',fmt(E),'|',fmt(G),'|',fmt(M))
    result[t,len(V)]+=len(sols)
    K[canon(E)]+=len(sols)
 print('strict: nonsmooth labels, contact patterns, total rows:',n,len(list(sequences(n))),sum(result.values()))
 print('strict: (unsupported,active):',sorted(result.items()))
 print('strict: active graph types (compressed labels):',len(K))
 for E,count in sorted(K.items(),key=lambda t:(len(set(sum(t[0],()))),len(t[0]),t[0])):
  print(fmt(E),':',count)
 assert len(K)==(5 if n==8 else 11)
 assert sum(result.values())==(6359 if n==8 else 108864)
rows(8)
rows(9)
