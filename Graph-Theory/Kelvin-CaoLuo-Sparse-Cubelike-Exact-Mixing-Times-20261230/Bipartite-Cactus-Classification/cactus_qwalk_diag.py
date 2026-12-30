from itertools import combinations, permutations
import random
def connected(a):
 seen={0}; stack=[0]
 while stack:
  for v in a[stack.pop()]-seen: seen.add(v);stack.append(v)
 return len(seen)==len(a)
def bip(a):
 c={0:0};stack=[0]
 while stack:
  u=stack.pop()
  for v in a[u]:
   if v in c:
    if c[v]==c[u]:return False
   else:c[v]=1-c[u];stack.append(v)
 return True
def cactus(a):
 # Every edge belongs to <=1 cycle, i.e. its deletion leaves <=1 simple path between endpoints.
 for u in range(len(a)):
  for v in a[u]:
   if u>v:continue
   found=0
   def dfs(x,seen):
    nonlocal found
    if x==v:found+=1;return
    for y in a[x]-seen:
     if (x==u and y==v) or found>=2:continue
     dfs(y,seen|{y})
   dfs(u,{u})
   if found>=2:return False
 return True
def reduced(a):
 return [len(s) for s in a]
def cert(a, exhaustive=False):
 n=len(a);d=reduced(a)
 if len({x%2 for x in d})>1:return 'parity'
 if n<=4:return 'known small'
 if len({frozenset(s) for s in a})<n:return 'twins'
 leaves={i for i in range(n) if d[i]==1}
 core=set(range(n))-leaves
 if all(len(a[i]&core)==2 for i in core):
  assert len(core)>=4 and len(core)%2==0
  assert not leaves or len(leaves)==len(core)
  return 'cycle' if not leaves else 'corona'
 # Find a small reflection by trying all terminal cycle blocks; enumerate all simple cycles anchored at minimum vertex.
 cycles=set()
 for x in core:
  def dfs(path):
   v=path[-1]
   for w in a[v]&core:
    if w==x and len(path)>=3:
     rev=(x,)+tuple(path[:0:-1]); p=tuple(path)
     cycles.add(min(p,rev))
    elif w>x and w not in path:dfs(path+[w])
  dfs([x])
 small=0
 for cyc in cycles:
  roots=[v for v in cyc if len(a[v]&core)>2]
  if len(roots)!=1:continue
  j=cyc.index(roots[0]);L=len(cyc);p=list(range(n))
  for i,v in enumerate(cyc):
   w=cyc[(2*j-i)%L]
   p[v]=w
   va=a[v]&leaves;wa=a[w]&leaves
   if v!=w:
    assert len(va)==len(wa)
    if va:p[next(iter(va))]=next(iter(wa))
  assert all({p[v] for v in a[u]}==a[p[u]] for u in range(n))
  moved=sum(i!=v for i,v in enumerate(p))
  if 0<moved*2<n:small+=1
 assert small,(a,d)
 return 'small reflection'
def graph(n,es):
 a=[set() for i in range(n)]
 for u,v in es:a[u].add(v);a[v].add(u)
 return a
counts={}
for n in range(2,7):
 e=list(combinations(range(n),2))
 for mask in range(1<<len(e)):
  a=graph(n,[x for i,x in enumerate(e) if mask>>i&1])
  if connected(a) and bip(a) and cactus(a):
   q=cert(a);counts[q]=counts.get(q,0)+1
print('labeled n<=6',counts)
# random construction with cycles attached at arbitrary existing vertices. Add leaf to each even-degree vertex for odd-degree case.
R=random.Random(20261230); counts={}
for rep in range(1000):
 es=[];n=1
 for b in range(R.randint(1,9)):
  root=R.randrange(n)
  if R.randrange(4)==0:
   es.append((root,n));n+=1
  else:
   l=R.choice([4,6,8,10]);v=[root]+list(range(n,n+l-1));n+=l-1
   es+=list(zip(v,v[1:]+[root]))
 a=graph(n,es)
 if R.randrange(2)==0:
  for i,s in enumerate(a):
   if len(s)%2==0:es.append((i,n));n+=1
  a=graph(n,es)
 q=cert(a);counts[q]=counts.get(q,0)+1
print('random cactus',counts)
