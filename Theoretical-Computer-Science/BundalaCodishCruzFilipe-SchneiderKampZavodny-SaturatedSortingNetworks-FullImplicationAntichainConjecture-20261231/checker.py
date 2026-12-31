import itertools as it
def matchings(xs):
 if not xs:
  yield ();return
 i,*ys=xs
 for mat in matchings(ys):yield mat
 for j in ys:
  for mat in matchings([x for x in ys if x!=j]):yield ((i,j),)+mat
def sat(n,m):
 first=[(i,i+1) for i in range(0,n-1,2)]
 if set(first)&set(m):return False
 used={x for e in m for x in e}
 free=set(range(n))-used
 if len(free)<=1:return True
 if len(free)==2 and tuple(sorted(free)) in first:return True
 if any(x==n-1 and n%2 for x in free):return False
 if len({x%2 for x in free})>1:return False
 mate={x:y for a,b in first for x,y in [(a,b),(b,a)]}
 if any(mate[a] in free for a in free):return False
 ms=set(m)|{(b,a) for a,b in m}
 if any((mate[a],mate[b]) in ms for a,b in it.combinations(free,2)):return False
 return True
def typ(n,i):return 0 if n%2 and i==n-1 else 1+i%2
def word(n,m):
 f=[(i,i+1) for i in range(0,n-1,2)]
 allE=set(f)|set(m)
 adj=[[] for _ in range(n)]
 for a,b in allE:adj[a].append(b);adj[b].append(a)
 visited=set();res=[]
 def walk(i,j):
  seq=[i,j]
  while True:
   nxt=[v for v in adj[seq[-1]] if v not in seq]
   if not nxt:return seq
   seq.append(nxt[0])
 for i in range(n):
  if i in visited:continue
  if not adj[i]:res.append(('h',(0,)));visited.add(i);continue
  seq=walk(i,adj[i][0]);comp=set(seq)
  # get other direction if starting in path interior
  if len(adj[i])==2:comp.update(walk(i,adj[i][1]))
  visited.update(comp)
  ends=[v for v in comp if len(adj[v])==1]
  if ends:
   seq=walk(ends[0],adj[ends[0]][0]);w=tuple(typ(n,i) for i in seq)
   if 0 in w:res.append(('h',w if w[0]==0 else w[::-1]))
   else:res.append(('s',min(w,w[::-1])))
  else:
   ws=[]
   for a,b in f:
    if a in comp:
     for i,j in [(a,b),(b,a)]:ws.append(tuple(typ(n,t) for t in walk(i,j)))
   res.append(('c',min(ws)))
 return tuple(sorted(res))
def calc(n,m):
 f=[(i,i+1) for i in range(0,n-1,2)]
 l={v:a for a,b in m for v in (a,b)};h={v:b for a,b in m for v in (a,b)}
 ps=set(m)|{(l.get(a,a),h.get(b,b)) for a,b in f}
 fs=set(f)
 for q,r in it.combinations(m,2):
  for a,b in [(q,r),(r,q)]:
   if all(any((x,y) in fs for x in a) for y in b):
    ps.add((a[0],b[0]));ps.add((a[1],b[1]))
 assert not any(a==b for a,b in ps)
 return ps
def check(n,m,P):
 inter=it.product([(0,0),(0,1),(1,1)],repeat=n//2)
 outs=[]
 for z in inter:
  arr=list(it.chain.from_iterable(z))
  for u in range(2) if n%2 else [False]:
   y=arr+[u] if n%2 else arr[:]
   for a,b in m: y[a],y[b]=min(y[a],y[b]),max(y[a],y[b])
   outs.append(y)
 actual={(a,b) for a in range(n) for b in range(n) if a!=b and all(y[a]<=y[b] for y in outs)}
 assert actual==P,(n,m,actual,P)
def embed(n,P,Q):
 # Q must embed in P (bijection of vertices, every edge preserved)
 pd=[(sum(a==i for a,b in P),sum(b==i for a,b in P)) for i in range(n)]
 qd=[(sum(a==i for a,b in Q),sum(b==i for a,b in Q)) for i in range(n)]
 cand={i:[j for j in range(n) if all(u<=v for u,v in zip(qd[i],pd[j]))] for i in range(n)}
 def rec(assign,used):
  if len(assign)==n:return True
  ds={}
  for i in range(n):
   if i in assign:continue
   ds[i]=[j for j in cand[i] if j not in used and all(((i,k) not in Q or (j,v) in P) and ((k,i) not in Q or (v,j) in P) for k,v in assign.items())]
  i=min(ds,key=lambda i:len(ds[i]))
  for j in ds[i]:
   assign[i]=j
   if rec(assign,used|{j}):return True
   del assign[i]
  return False
 return rec({},set())
for n in range(1,11):
 reps={};s=0
 for m in matchings(list(range(n))):
  if not sat(n,m):continue
  s+=1;w=word(n,m);P=calc(n,m)
  check(n,m,P)
  if w not in reps:reps[w]=P
  else:assert len(P)==len(reps[w]) and embed(n,P,reps[w])
 pairs=0
 for w,P in reps.items():
  for v,Q in reps.items():
   if w==v or len(P)<len(Q):continue
   pairs+=1
   assert not embed(n,P,Q),(n,w,v,P,Q)
 print(n,s,len(reps),pairs,flush=True)
