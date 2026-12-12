import json,itertools,collections,sys
from functools import lru_cache
H=14
P=list(itertools.combinations(range(H),2))
def pair(a,b):return tuple(sorted((a,b)))
def diag(e,f):
 a,b,c,d=sorted(e+f);return {(a,c),(b,d)}
def run(G):
 G=set(map(tuple,G)); A=set(sum((list(e) for e in G),[]))
 N={a:{next(iter(set(e)-{a})) for e in G if a in e} for a in A}
 if len(A)!=8 or max(map(len,N.values()))>4:return
 Q={e for e in P if e not in G and all(not set(e).isdisjoint(f) or e in diag(e,f) or diag(e,f)<=G for f in G)}
 raw=set(Q)
 def occupied(p,l,r):
  if (p-l)%H<(r-l)%H:l,r=r,l
  return any(pair(p,(l+i)%H) not in G for i in range(1,(r-l)%H))
 for b,c in G:
  for a in N[b]-{c}:
   for f in N[c]-{b,a}:
    if occupied(b,a,c) and occupied(c,b,f): Q.discard(pair(a,f))
 def cap(Q):
  V=list(Q); adj=[sum(1<<j for j,f in enumerate(V) if j!=i and (not set(e).isdisjoint(f) or e in diag(e,f) or diag(e,f)&G)) for i,e in enumerate(V)]
  def go(mask,k):
   if k==0:return True
   while mask.bit_count()>=k:
    v=mask&-mask;mask^=v
    if go(mask&adj[v.bit_length()-1],k-1):return True
   return False
  return go((1<<len(V))-1,10)
 return max(map(len,N.values())),len(raw),len(Q),cap(Q),cap(raw) if len(Q)!=len(raw) else cap(Q)
rows=json.load(open(sys.argv[1])); C=collections.Counter();samples=[]
for i,G in enumerate(rows):
 z=run(G)
 if z:
  d,o,n,s,s0=z;C[d,s0,s]+=1
  if not s:samples.append(i)
print(sorted(C.items()));print(len(samples),samples)
