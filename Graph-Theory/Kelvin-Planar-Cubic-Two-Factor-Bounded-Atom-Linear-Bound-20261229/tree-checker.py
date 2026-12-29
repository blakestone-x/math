from itertools import product
import random
def tree_from_prufer(P):
 n=len(P)+2
 adj=[set() for _ in range(n)]
 deg=[1]*n
 for u in P:deg[u]+=1
 for u in P:
  v=next(v for v in range(n) if deg[v]==1)
  adj[u].add(v);adj[v].add(u);deg[u]-=1;deg[v]-=1
 a,b=[i for i,d in enumerate(deg) if d==1]
 adj[a].add(b);adj[b].add(a)
 return adj
def check_groups(adj):
 n=len(adj);core={i for i in range(n) if len(adj[i])>=2}
 q=len(core)
 if q<2:return q,0
 cdeg={i:len(adj[i]&core) for i in core}
 ends={i for i in core if cdeg[i]!=2}
 leaves={i for i in ends if cdeg[i]==1}
 ell=len(leaves);groups=[]
 for i in leaves:groups.append({i}|(adj[i]-core))
 seen=set();g=0
 for a in ends:
  for b in adj[a]&core:
   if frozenset((a,b)) in seen:continue
   prev=a;cur=b;run=[];seen.add(frozenset((a,b)))
   while cur not in ends:
    run.append(cur);nxt=next(iter((adj[cur]&core)-{prev}));seen.add(frozenset((cur,nxt)));prev,cur=cur,nxt
   for s in range(0,len(run)-3,4):
    chunk=run[s:s+4];group=set(chunk)
    for x in chunk:group|=adj[x]-core
    groups.append(group);g+=1
 used=set()
 for i,S in enumerate(groups):
  assert not (used&S)
  used|=S
  ports=sum(len(adj[x]-S) for x in S)
  assert ports==(1 if i<ell else 2)
  assert len(S)>=2
  # connectivity
  done={next(iter(S))}
  while 1:
   more=set().union(*(adj[x]&S for x in done))-done
   if not more:break
   done|=more
  assert done==S
 assert q<=4*g+8*ell-11,(q,g,ell)
 assert q<=8*(g+ell)
 return q,g+ell
def star_join_K4(adj):
 n=len(adj);assert max(map(len,adj))<=4
 G={4*i+j:{(j^k):4*i+k for k in range(4) if j!=k} for i in range(n) for j in range(4)}
 ports={(i,j):4*i+p for i in range(n) for p,j in enumerate(sorted(adj[i]))}
 for i in range(n):
  for j in adj[i]:
   if j<i:continue
   a,b=ports[i,j],ports[j,i]
   A=G.pop(a);B=G.pop(b)
   for c in (1,2,3):
    x,y=A[c],B[c];assert x!=y and x in G and y in G
    assert G[x][c]==a and G[y][c]==b
    assert y not in G[x].values()
    G[x][c]=y;G[y][c]=x
 assert len(G)==2*n+2
 return {u:set(row.values()) for u,row in G.items()}
def matching_mu(G):
 allv=set(G);best=0;count=0
 def rec(U,M):
  nonlocal best,count
  if not U:
   count+=1;L=allv.copy();c=0
   while L:
    c+=1;u=L.pop();stack=[u]
    while stack:
     v=stack.pop()
     for w in G[v]-{M[v]}:
      if w in L:L.remove(w);stack.append(w)
   best=max(best,c);return
  u=min(U,key=lambda x:len(G[x]&U))
  for v in G[u]&U:
   M[u]=v;M[v]=u;rec(U-{u,v},M)
 rec(allv,{})
 return best,count
trees=groups=0
for n in range(2,8):
 for p in product(range(n),repeat=n-2):
  q,g=check_groups(tree_from_prufer(p));trees+=1;groups+=g
rng=random.Random(636)
for n in range(8,301):
 for i in range(3):
  adj=[set() for _ in range(n)]
  for v in range(1,n):
   u=rng.randrange(v);adj[u].add(v);adj[v].add(u)
  q,g=check_groups(adj);trees+=1;groups+=g
graphs=matches=0
for n in range(2,13):
 for i in range(15):
  adj=[set() for _ in range(n)]
  for v in range(1,n):
   u=rng.choice([u for u in range(v) if len(adj[u])<4]);adj[u].add(v);adj[v].add(u)
  q,g=check_groups(adj);G=star_join_K4(adj);mu,c=matching_mu(G)
  assert q<=24*(mu-1)
  if g:assert g<=3*(mu-1)
  graphs+=1;matches+=c
print(trees,groups,graphs,matches)
