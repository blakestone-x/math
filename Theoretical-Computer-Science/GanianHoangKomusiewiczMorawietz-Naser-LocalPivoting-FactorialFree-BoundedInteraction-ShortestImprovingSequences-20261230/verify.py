from collections import deque
from itertools import product
from random import Random
rng=Random(2100)
def solve(G,w,q,x0):
 n=len(G); D=max(map(len,G),default=0)
 def obj(x): return sum(c*(x[u]!=x[v]) for u,v,c in w)
 def moves(x,S=range(n)):
  base=obj(x)
  for v in S:
   for b in range(q):
    if b==x[v]: continue
    y=x[:v]+(b,)+x[v+1:]
    if obj(y)>base: yield v,y
 def bfs(S,d):
  Q=deque([(x0,0)]); seen={x0}
  while Q:
   x,j=Q.popleft()
   if not any(moves(x)):return j
   if j==d:continue
   for _,y in moves(x,S):
    if y not in seen:seen.add(y);Q.append((y,j+1))
  return None
 exact=bfs(range(n),q**n)
 I={v for v,_ in moves(x0)}
 def supports(d):
  def rec(S,E):
   F=(I | set().union(*(G[v] for v in S)))-S-E
   if not F or len(S)==d:yield S;return
   v=min(F)
   yield from rec(S|{v},E)
   yield from rec(S,E|{v})
  if len(I)<=(D+1)*d:yield from rec(set(),set())
 for d in range(exact+1):
  found=None; count=0
  for S in supports(d):
   count+=1
   f=bfs(S,d)
   if f is not None:found=f;break
  if found is not None:
   assert found==d==exact,(n,D,q,w,x0,d,found,exact)
   return exact
 raise AssertionError('missed optimum')
tests=0
for n in range(1,9):
 for _ in range(60):
  q=2 if n>=7 else rng.choice([2,3])
  G=[set() for i in range(n)]; w=[]
  for u in range(n):
   for v in range(u+1,n):
    if rng.random()<.27:
     G[u].add(v);G[v].add(u);w.append((u,v,rng.randint(-3,5)))
  x0=tuple(rng.randrange(q) for i in range(n))
  solve(G,w,q,x0);tests+=1
print('PASS random finite-domain weighted pair potential instances:',tests)
