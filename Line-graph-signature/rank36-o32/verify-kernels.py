"""Literal independent adjacency, isotype, and forest audit of the connected cubic-10 kernels."""
from itertools import combinations
from pathlib import Path

def connected(A,omit=None):
 todo=[0]; seen={0}
 for p in todo:
  for q in A[p]:
   if q in seen or omit=={p,q}:continue
   seen.add(q);todo.append(q)
 return len(seen)==10

def iso(A,B):
 def code(N,u):
  # Rooted triangle count and diameter layers serve only as safe invariants.
  todo=[u];dist={u:0}
  for a in todo:
   for b in N[a]:
    if b not in dist:dist[b]=dist[a]+1;todo.append(b)
  return (sum(v in N[w] for v,w in combinations(N[u],2)),tuple(sorted(dist.values())))
 cA={u:code(A,u) for u in range(10)}
 cB={v:code(B,v) for v in range(10)}
 def ext(M, rem):
  if not rem:return True
  u=min(rem,key=lambda x:sum(x not in A[y] for y in M))
  for v in range(10):
   if cA[u]!=cB[v] or v in M.values():continue
   if any((a in A[u])!=(b in B[v]) for a,b in M.items()):continue
   if ext(M|{u:v},rem-{u}):return True
  return False
 return ext({},set(range(10)))

def check_forest(E,F):
 p=list(range(10))
 def r(u):
  while p[u]!=u:u=p[u]
  return u
 for x,y in E:
  if x in F or y in F:continue
  x,y=r(x),r(y)
  assert x!=y
  p[x]=y

def leaf_forest(A,F):
 S=set(range(10))-set(F)
 while S:
  low=[u for u in S if len(A[u]&S)<=1]
  if not low:return False
  S.remove(min(low))
 return True

As=[]; bridged=0; ok=0
for i,L in enumerate(Path('k10-seeds.txt').read_text().splitlines()):
 tag,k,*pieces=L.split()
 assert tag=='seed' and int(k)==i
 E=[tuple(map(int,e.split('-'))) for e in pieces]
 assert len(E)==len(set(E))==15 and all(0<=x<y<10 for x,y in E)
 A=[set() for _ in range(10)]
 for x,y in E:A[x].add(y);A[y].add(x)
 assert min(map(len,A))==max(map(len,A))==3 and connected(A)
 assert not any(iso(A,B) for B in As)
 As.append(A)
 C=[(x,y) for x,y in E if not connected(A,{x,y})]
 if C:
  bridged+=1
  print(i,"bridge",*C)
 else:
  W=next(S for S in combinations(range(10),3) if leaf_forest(A,S))
  check_forest(E,W)
  ok+=1
  print(i,"feedback",*W)
assert (len(As),bridged,ok)==(19,1,18)
print("counts",len(As),bridged,ok)
