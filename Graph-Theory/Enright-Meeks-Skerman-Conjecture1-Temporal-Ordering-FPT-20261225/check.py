import itertools,random
random.seed(7091)
def reach(n,edges,classes,order,directed):
 out=[]
 for v in range(n):
  seen={v}
  for c in order:
   new=set()
   for a,b in (edges[e] for e in classes[c]):
    if a in seen:new.add(b)
    if not directed and b in seen:new.add(a)
   seen|=new
  out.append(len(seen))
 return max(out,default=0)
def adjacent(e,f,directed):
 a,b=e;c,d=f
 return (b==c or d==a) if directed else bool({a,b}&{c,d})
def topo(h,pairs,bits):
 g=[[] for _ in range(h)]; deg=[0]*h
 for (a,b),z in zip(pairs,bits):
  if z:a,b=b,a
  g[a].append(b);deg[b]+=1
 q=[i for i in range(h) if deg[i]==0];ans=[]
 while q:
  a=q.pop();ans.append(a)
  for b in g[a]:
   deg[b]-=1
   if deg[b]==0:q.append(b)
 return ans if len(ans)==h else None
def msoreach(n,edges,classes,arcs,directed,k):
 # Explicit bounded-length path witness, with class choices on edges.
 for v in range(n):
  seen={v}
  def visit(u,vs,last,l):
   if l==k:return
   for i,e in enumerate(edges):
    a,b=e
    if a==u:w=b
    elif not directed and b==u:w=a
    else:continue
    if w in vs:continue
    for c,cl in enumerate(classes):
     if i not in cl or (last is not None and (last,c) not in arcs):continue
     seen.add(w);visit(w,vs|{w},c,l+1)
  visit(v,{v},None,0)
  if len(seen)>k:return False
 return True
cases=0
for directed in (False,True):
 for _ in range(100):
  n=random.randint(2,5)
  es=[(a,b) for a in range(n) for b in range(n) if a!=b and (directed or a<b)]
  random.shuffle(es);edges=es[:random.randint(1,min(6,len(es)))]
  m=len(edges)
  classes=[{i} for i in range(m)]
  # Include overlapping or merged connected classes.
  for _ in range(2):
   a,b=random.sample(range(len(classes)),2) if len(classes)>1 else (0,0)
   if any(adjacent(edges[i],edges[j],directed) for i in classes[a] for j in classes[b] if i!=j):
    classes[a]|=classes[b]
    if random.choice((0,1)):classes.pop(b)
  h=len(classes)
  pairs=[(a,b) for a in range(h) for b in range(a+1,h) if any(i!=j and adjacent(edges[i],edges[j],directed) for i in classes[a] for j in classes[b])]
  exact=min(reach(n,edges,classes,o,directed) for o in itertools.permutations(range(h)))
  model=n
  for bits in itertools.product((0,1),repeat=len(pairs)):
   o=topo(h,pairs,bits)
   if o is None:continue
   arcs={(b,a) if z else (a,b) for (a,b),z in zip(pairs,bits)}
   for k in range(1,model):
    if msoreach(n,edges,classes,arcs,directed,k):model=k;break
  assert model==exact,(directed,edges,classes,model,exact)
  cases+=1
print(cases,'seeded directed/undirected graph-class cases: exhaustive order optimum equals acyclic local comparison bounded-path optimum')
