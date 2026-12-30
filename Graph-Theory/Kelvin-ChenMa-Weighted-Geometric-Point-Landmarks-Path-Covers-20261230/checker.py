# Exact integer diagnostics for positive integer edge lengths.
from itertools import combinations
import random
rng=random.Random(20261230)
def components(V,E):
 C=[]
 for v in V:
  if any(v in c for c in C):continue
  c={v}
  while True:
   r=c|{b for a,b in E if a in c}|{a for a,b in E if b in c}
   if r==c:break
   c=r
  C.append(c)
 return C
def instances():
 for n in range(2,6):
  V=range(n);E=list(combinations(V,2))
  for m in range(1<<len(E)):
   es=[e for i,e in enumerate(E) if m>>i&1]
   if len(components(V,es))==1:yield n,es
 for n in range(6,10):
  for _ in range(100):
   es={tuple(sorted((a,rng.randrange(a)))) for a in range(1,n)}
   es|={e for e in combinations(range(n),2) if rng.randrange(3)==0}
   yield n,sorted(es)
cases=old=pairchecks=moved=0
for n,edges in instances():
 V=range(n)
 for trial in range(12):
  es=edges.copy();rng.shuffle(es)
  F=[];deg=[0]*n
  for a,b in es:
   if deg[a]<2 and deg[b]<2 and not any({a,b}<=c for c in components(V,F)) and rng.randrange(4):
    F.append((a,b));deg[a]+=1;deg[b]+=1
  X=set(edges)-set(F);M0=set().union(*map(set,X)) if X else set()
  CX=components(M0,X)
  z=min(a for a in V if deg[a]<2)
  W={e:(1 if trial<3 else rng.randrange(1,8)) for e in edges}
  def length(a,b):return W[tuple(sorted((a,b)))]
  D=[[0 if a==b else 10000 for b in V] for a in V]
  for a,b in edges:D[a][b]=D[b][a]=length(a,b)
  for k in V:
   for a in V:
    for b in V:D[a][b]=min(D[a][b],D[a][k]+D[k][b])
  A={z}|(M0-{min(C,key=lambda a:(D[z][a],a)) for C in CX})
  assert len(A)==len(M0)-len(CX)+1
  M=set()
  def fn(p):return [b if a==p else a for a,b in F if p in (a,b)]
  for x,y in combinations(V,2):
   if any(D[a][x]!=D[a][y] for a in A):continue
   old+=1
   p=max((a for a in A if D[z][a]+D[a][x]==D[z][x]),key=lambda a:D[z][a])
   assert p!=z and deg[p]==2
   M.add(p)
   for t in (x,y):
    v=p
    while v!=t:
     nxt=[b for b in V if tuple(sorted((v,b))) in W and length(v,b)+D[b][t]==D[v][t]]
     assert len(nxt)==1 and nxt[0] in fn(v)
     v=nxt[0]
  S={}
  for p in A:
   if p in M:
    q=min(fn(p));l=length(p,q)
    S[p]=[min(4*D[p][x]+1,4*(l+D[q][x])-1) for x in V]
   else:S[p]=[4*D[p][x] for x in V]
  for x,y in combinations(V,2):
   pairchecks+=1
   assert any(S[p][x]!=S[p][y] for p in A)
  moved+=len(M);cases+=1
print('cases',cases,'old unresolved',old,'moved landmarks',moved,'pair checks',pairchecks)
