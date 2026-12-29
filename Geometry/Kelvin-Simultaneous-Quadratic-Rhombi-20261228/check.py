from itertools import combinations
from collections import defaultdict
from random import Random
from hashlib import sha256
rng=Random(20261228)
def q(g,v):
 a,b,c=g; x,y=v; return a*x*x+2*b*x*y+c*y*y
def sub(u,v):return (u[0]-v[0],u[1]-v[1])
def add(u,v):return (u[0]+v[0],u[1]+v[1])
forms=[(1,0,1),(2,1,3),(3,-2,4),(1,0,4),(4,0,1)]
forms += [(a,b,c) for a,b,c in ((rng.randrange(1,8),rng.randrange(-4,5),rng.randrange(1,8)) for _ in range(40)) if a*c>b*b]
forms=list(dict.fromkeys(forms)); P=list((x,y) for x in range(-3,4) for y in range(-3,4)); S=set(P)
pair_sets=defaultdict(set); union=defaultdict(set); edges=set()
for T in combinations(P,3):
 completions=defaultdict(set)
 for x in T:
  u,v=[y for y in T if y!=x]
  w=sub(add(u,v),x)
  if w not in S or w in T or (u[0]-x[0])*(v[1]-x[1])==(u[1]-x[1])*(v[0]-x[0]): continue
  for i,g in enumerate(forms):
   if q(g,sub(u,x))==q(g,sub(v,x)):
    completions[w].add(i); edges.add(tuple(sorted((*T,w))))
 assert len(completions)<=3
 for v,w in combinations(sorted(completions),2):
  union[v,w].add(T)
  for i in completions[v]:
   for j in completions[w]: pair_sets[v,w,i,j].add(T)
assert all(len(ts)<=4 for ts in pair_sets.values())
assert all(len(ts)<=4*len(forms)**2 for ts in union.values())
print('grid',len(P),'forms',len(forms),'triples',len(list(combinations(P,3))),'union_edges',len(edges),'completion_pair_metric_keys',len(pair_sets),'max_fixed_pair_forms',max(map(len,pair_sets.values()),default=0),'max_union_gamma',max(map(len,union.values()),default=0))
print('edge_digest',sha256(repr(sorted(edges)).encode()).hexdigest())
