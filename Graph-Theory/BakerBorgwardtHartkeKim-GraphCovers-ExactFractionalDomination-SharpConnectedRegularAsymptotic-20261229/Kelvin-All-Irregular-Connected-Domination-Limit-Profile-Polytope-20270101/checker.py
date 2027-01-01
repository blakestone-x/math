# Standard-library, exact integer diagnostic.  Fixture generation is optional;
# every supplied integer quota is verified before construction.
import json
from collections import deque
from pathlib import Path
TOTAL=0

def comps(V,E):
 adj={u:[] for u in V}
 for a,b in E:
  if a in adj and b in adj:adj[a].append(b);adj[b].append(a)
 out=[]; left=set(V)
 while left:
  s=min(left); c={s};q=[s];left.remove(s)
  for v in q:
   for w in adj[v]:
    if w in left:left.remove(w);c.add(w);q.append(w)
  out.append(c)
 return out

def pick_nonbridge(C,E):
 # A cycle edge is one outside a spanning forest (DFS/BFS tree).
 adj={v:[] for v in C}
 for a,b in E:
  if a in C and b in C:adj[a].append(b);adj[b].append(a)
 q=[min(C)];seen={q[0]};tree=set()
 for v in q:
  for w in adj[v]:
   if w not in seen:seen.add(w);q.append(w);tree.add(tuple(sorted((v,w))))
 assert seen==C
 for a in q:
  for b in adj[a]:
   e=tuple(sorted((a,b)))
   if e not in tree:return e
 raise AssertionError('acyclic selected component')

def template(n,E,K,z):
 m=len(E);a=z[:n];B=z[n:n+m];p=z[n+m:]
 neigh=[[] for _ in range(n)];bc={};pa={}
 for i,(u,v) in enumerate(E):
  neigh[u].append(v);neigh[v].append(u);bc[u,v]=bc[v,u]=B[i]
  pa[u,v],pa[v,u]=p[2*i:2*i+2]
  assert max(0,a[u]+a[v]-K)<=B[i]<=min(a[u],a[v])
  assert 0<=p[2*i] and 0<=p[2*i+1] and p[2*i]+p[2*i+1]<=B[i]
 parent={}; child={};slots={};outs={}
 for v in range(n):
  assert 0<=a[v]<=K
  assert sum(pa[v,u] for u in neigh[v])==a[v]
  assert sum(a[u]-bc[v,u] for u in neigh[v])>=K-a[v]
  o=0;d=0
  for u in neigh[v]:
   parent[v,u]=list(range(o,o+pa[v,u]));o+=pa[v,u]
  for u in neigh[v]:
   other=[i for i in range(a[v]) if i not in parent[v,u]]
   child[v,u]=other[:pa[u,v]]
   slots[v,u]=parent[v,u]+other[:bc[v,u]-pa[v,u]]
   cap=K-a[v];count=a[u]-bc[v,u]
   outs[v,u]=[a[v]+(d+j)%cap for j in range(count)] if cap else []
   d+=count
  assert set().union(*(set(outs[v,u]) for u in neigh[v]))==set(range(a[v],K))
 graph=set();parents={}
 for u,v in E:
  # selected-selected three cells
  A=parent[u,v];C=child[v,u];B=child[u,v];D=parent[v,u]
  S=sorted(set(slots[u,v])-set(A)-set(B));T=sorted(set(slots[v,u])-set(C)-set(D))
  assert len(A)==len(C) and len(B)==len(D) and len(S)==len(T)
  for l,r in zip(A,C):parents[u*K+l]=v*K+r
  for l,r in zip(B,D):parents[v*K+r]=u*K+l
  # mixed and outside-outside cells
  M=sorted(set(range(a[u]))-set(slots[u,v]));N=outs[v,u]
  O=outs[u,v];P=sorted(set(range(a[v]))-set(slots[v,u]))
  U=sorted(set(range(a[u],K))-set(O));V=sorted(set(range(a[v],K))-set(N))
  lhs=A+B+S+M+O+U;rhs=C+D+T+N+P+V
  assert sorted(lhs)==sorted(rhs)==list(range(K))
  graph.update((u*K+l,v*K+r) for l,r in zip(lhs,rhs))
 selected={v*K+i for v in range(n) for i in range(a[v])}
 assert set(parents)==selected
 assert all(parents.get(w)!=v for v,w in parents.items())
 check(n,E,K,graph,selected,a,z[n:n+m],False)
 return graph,selected

def check(n,E,k,G,D,a,b,connected):
 typ={e:i for i,e in enumerate(E)};occ=[set() for _ in E];oc2=[set() for _ in E];bc=[0]*len(E)
 covered=set(D)
 for u,v in G:
  assert 0<=u<v<n*k and (u//k,v//k) in typ
  t=typ[u//k,v//k]
  assert u not in occ[t] and v not in oc2[t]
  occ[t].add(u);oc2[t].add(v)
  if u in D:covered.add(v)
  if v in D:covered.add(u)
  if u in D and v in D:bc[t]+=1
 assert all(len(u)==len(v)==k for u,v in zip(occ,oc2))
 assert covered==set(range(n*k)) and bc==b
 assert [sum(v*k+i in D for i in range(k)) for v in range(n)]==a
 if connected:assert len(comps(D,G))==1

def merge(n,E,K,z,m,r):
 G,D=template(n,E,K,z);k=m*K+r;H=set();S=set()
 def lift(u,j):return u//K*k+j*K+u%K
 for j in range(m):
  H.update((lift(u,j),lift(v,j)) for u,v in G)
  S.update(lift(u,j) for u in D)
 for C in comps(D,G):
  u,v=pick_nonbridge(C,G)
  for j in range(m):H.remove((lift(u,j),lift(v,j)))
  for j in range(m):H.add((lift(u,j),lift(v,(j+1)%m)))
 # connected r-fold connector: a cycle permutation on a cotree edge
 base=set(range(n));cotree=pick_nonbridge(base,set(map(tuple,E)))
 def conn(v,j):return v*k+m*K+j
 for u,v in E:
  for j in range(r):H.add((conn(u,j),conn(v,(j+int((u,v)==cotree))%r)))
 S.update(conn(v,j) for v in range(n) for j in range(r))
 swaps=0
 while True:
  C=comps(S,H)
  if len(C)==1:break
  root=next(c for c in C if conn(0,0) in c)
  other=next(c for c in C if c!=root)
  u,v=pick_nonbridge(other,H)
  a,b=next((a,b) for a,b in sorted(H) if a in root and b in root and a//k==u//k and b//k==v//k)
  H.remove((u,v));H.remove((a,b));H.add((u,b));H.add((a,v));swaps+=1
 check(n,E,k,H,S,[m*v+r for v in z[:n]],[m*v+r for v in z[n:n+len(E)]],True)
 return swaps,n*k,len(H)

def run():
 f=json.loads(Path(__file__).with_name('fixtures.json').read_text())
 trials=swaps=vs=es=irreg=partial=0
 for n,E,K,z in f:
  E=list(map(tuple,E));deg=[sum(v in e for e in E) for v in range(n)]
  irreg+=len(set(deg))>1
  partial+=any(0<a<K for a in z[:n])
  for m,r in [(1,1),(2,2),(3,4)]:
   a,b,c=merge(n,E,K,z,m,r);trials+=1;swaps+=a;vs+=b;es+=c
 print(f'fixtures={len(f)} irregular={irreg} fractional_nonintegral_vertex_profiles={partial}')
 print(f'connected_cover_trials={trials} switching_merges={swaps} lifted_vertices={vs} lifted_edges={es}')
 print('PASS exact integer quotas, parent no-reciprocal, all cover matchings, domination, connectivity, and counts')
if __name__=='__main__':run()
