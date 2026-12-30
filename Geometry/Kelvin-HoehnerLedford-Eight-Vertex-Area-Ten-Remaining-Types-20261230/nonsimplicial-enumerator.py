from itertools import combinations,permutations,product
from collections import defaultdict
import json
G=json.loads("[[\"0000111001011011011110111111\",[[0,5,6],[0,5,7],[0,6,7],[1,4,6],[1,4,7],[1,6,7],[2,4,5],[2,4,7],[2,5,7],[3,4,5],[3,4,6],[3,5,6]],[3,3,3,3,6,6,6,6]],[\"0000111001101100111011111111\",[[0,5,6],[0,5,7],[0,6,7],[1,4,5],[1,4,7],[1,5,7],[2,3,6],[2,3,7],[2,6,7],[3,4,6],[3,4,7],[4,5,6]],[3,3,3,4,5,5,6,7]],[\"0001011001101101100111111111\",[[0,4,6],[0,4,7],[0,6,7],[1,4,5],[1,4,7],[1,5,7],[2,3,5],[2,3,6],[2,5,6],[3,5,7],[3,6,7],[4,5,6]],[3,3,3,4,5,6,6,6]],[\"0000111001011101111011011111\",[[0,5,6],[0,5,7],[0,6,7],[1,4,6],[1,4,7],[1,6,7],[2,3,6],[2,3,7],[2,5,6],[2,5,7],[3,4,6],[3,4,7]],[3,3,4,4,4,4,7,7]],[\"0001011010101011110111011111\",[[0,4,6],[0,4,7],[0,6,7],[1,3,5],[1,3,7],[1,5,7],[2,4,6],[2,4,7],[2,5,6],[2,5,7],[3,5,6],[3,6,7]],[3,3,4,4,4,5,6,7]],[\"0010011100101011011011111111\",[[0,3,6],[0,3,7],[0,6,7],[1,2,5],[1,2,7],[1,5,7],[2,4,5],[2,4,7],[3,4,6],[3,4,7],[4,5,6],[5,6,7]],[3,3,4,4,5,5,5,7]],[\"0000111001011111011110011111\",[[0,5,6],[0,5,7],[0,6,7],[1,4,6],[1,4,7],[1,6,7],[2,3,4],[2,3,5],[2,4,7],[2,5,7],[3,4,6],[3,5,6]],[3,3,4,4,5,5,6,6]],[\"0010101101010010110111111111\",[[0,3,5],[0,3,7],[0,5,7],[1,2,4],[1,2,6],[1,4,6],[2,4,7],[2,6,7],[3,5,6],[3,6,7],[4,5,6],[4,5,7]],[3,3,4,4,5,5,6,6]],[\"0000111011001111101011101111\",[[0,5,6],[0,5,7],[0,6,7],[1,3,4],[1,3,7],[1,4,7],[2,3,4],[2,3,6],[2,4,5],[2,5,6],[3,6,7],[4,5,7]],[3,3,4,5,5,5,5,6]],[\"0000111111000110111101110111\",[[0,5,6],[0,5,7],[0,6,7],[1,2,3],[1,2,4],[1,3,4],[2,3,7],[2,4,6],[2,6,7],[3,4,5],[3,5,7],[4,5,6]],[3,3,5,5,5,5,5,5]],[\"0001011110011101010110111111\",[[0,4,6],[0,4,7],[0,6,7],[1,2,3],[1,2,7],[1,3,6],[1,6,7],[2,3,5],[2,5,7],[3,5,6],[4,5,6],[4,5,7]],[3,4,4,4,4,5,6,6]],[\"0000111011011111011001110111\",[[0,5,6],[0,5,7],[0,6,7],[1,3,4],[1,3,7],[1,4,6],[1,6,7],[2,3,4],[2,3,7],[2,4,5],[2,5,7],[4,5,6]],[3,4,4,4,5,5,5,6]],[\"0001111010111110110011011110\",[[0,4,6],[0,4,7],[0,5,6],[0,5,7],[1,3,6],[1,3,7],[1,5,6],[1,5,7],[2,3,6],[2,3,7],[2,4,6],[2,4,7]],[4,4,4,4,4,4,6,6]],[\"0010111101011011011110110011\",[[0,3,5],[0,3,6],[0,5,7],[0,6,7],[1,2,4],[1,2,7],[1,4,6],[1,6,7],[2,4,5],[2,5,7],[3,4,5],[3,4,6]],[4,4,4,4,5,5,5,5]]]")
def Eof(F):return {tuple(sorted(e)) for f in F for e in combinations(f,2)}
def canon(E):
 deg=[sum(v in e for e in E) for v in range(8)];groups=[[i for i in range(8) if deg[i]==d] for d in sorted(set(deg))]
 best=None
 for v in product(*[permutations(g) for g in groups]):
  u=sum((tuple(x) for x in v),());key=''.join('1' if tuple(sorted((u[i],u[j]))) in E else '0' for i in range(8) for j in range(i+1,8))
  if best is None or key<best:best=key
 return best
surv={G[i][0] for i in [10,11,13]}
def merge(F,A):
 par=list(range(len(F)))
 def root(i):
  while par[i]!=i:i=par[i]
  return i
 for e in A:
  ij=[i for i,f in enumerate(F) if all(v in f for v in e)]
  if len(ij)!=2:return None
  a,b=map(root,ij)
  if a==b:return None
  par[a]=b
 comps=defaultdict(list)
 for i in range(len(F)):comps[root(i)].append(F[i])
 polys=[]
 for Q in comps.values():
  ec=defaultdict(int)
  for f in Q:
   for e in combinations(f,2):ec[tuple(sorted(e))]+=1
  if any(c==2 and e not in A for e,c in ec.items()):return None
  bd=[e for e,c in ec.items() if c==1];adj=defaultdict(list)
  for a,b in bd:adj[a].append(b);adj[b].append(a)
  if any(len(v)!=2 for v in adj.values()):return None
  start=min(adj);cyc=[start];cur=min(adj[start]);prev=start
  while cur!=start:
   if cur in cyc:return None
   cyc.append(cur);prev,cur=cur,next(x for x in adj[cur] if x!=prev)
  if len(cyc)!=len(adj) or len(cyc)!=len(Q)+2:return None
  polys.append(tuple(cyc))
 # distinct actual faces cannot share more than two vertices; two common vertices must be edge
 for a,b in combinations(polys,2):
  c=set(a)&set(b)
  if len(c)>2:return None
  if len(c)==2:
   e=tuple(sorted(c))
   if e not in Eof([tuple(a[i] for i in [j,(j+1)%len(a)]) for j in range(len(a))]):return None
 return polys
def triang(p):
 if len(p)==3:return [(tuple(sorted(p)),)]
 out=[]
 for i in range(1,len(p)-1):
  L=p[:i+1];R=p[i:]
  t1=[()] if len(L)==2 else triang(L)
  t2=[()] if len(R)==2 else triang(R)
  for a,b in product(t1,t2):out.append(a+b+(tuple(sorted((p[0],p[i],p[-1]))),))
 return out
stats=defaultdict(int);left={}
for idx in [10,11,13]:
 F=G[idx][1];E=Eof(F)
 for n in [1,2,3]:
  for a in combinations(sorted(E),n):
   stats['subsets']+=1;A=set(a);polys=merge(F,A)
   if polys is None:stats['invalid']+=1;continue
   alltypes=set();bad=False
   for ts in product(*[triang(p) for p in polys]):
    ff=sum(ts,())
    EE=Eof(ff)
    if len(ff)!=12 or len(set(ff))!=12 or len(EE)!=18:bad=True;break
    k=canon(EE);alltypes.add(k)
    if k not in surv:bad=True;break
   if bad:stats['excluded']+=1;continue
   key=canon(E-A)
   stats['surviving_subsets']+=1
   if key not in left:left[key]=[idx,a,polys,sorted(alltypes),sorted([len(p) for p in polys]),sorted(sum(v in e for e in E-A) for v in range(8))]
print('STATS',dict(stats),'DISTINCT',len(left),flush=True)
for k,v in left.items():print('LEFT',k,v,flush=True)
print('JSON',json.dumps(left),flush=True)
