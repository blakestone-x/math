from itertools import combinations,product
import heapq
def comp(n,E,V=None):
 if V is None:V=set(range(n))
 else:V=set(V)
 C=[]
 while V:
  u=V.pop(); S={u}; todo=[u]
  while todo:
   a=todo.pop()
   for x,y in E:
    b=y if x==a else x if y==a else -1
    if b in V:V.remove(b);S.add(b);todo.append(b)
  C.append(S)
 return C
def dijkstra(n,adj,s):
 d=[999]*n;d[s]=0;Q=[(0,s)]
 while Q:
  cost,u=heapq.heappop(Q)
  if cost!=d[u]:continue
  for v,w in adj[u]:
   if cost+w<d[v]:d[v]=cost+w;heapq.heappush(Q,(d[v],v))
 return d
cases=checks=unresolved=moves=0
for n in range(2,5):
 full=list(combinations(range(n),2))
 for em in range(1<<len(full)):
  E=[e for j,e in enumerate(full) if em>>j&1]
  if len(comp(n,E))!=1:continue
  for bits in product((1,2),repeat=len(E)):
   W=dict(zip(E,bits));adj=[[] for _ in range(n)]
   for (i,j),w in W.items():adj[i].append((j,w));adj[j].append((i,w))
   D=[dijkstra(n,adj,s) for s in range(n)]
   for fm in range(1<<len(E)):
    F=[e for j,e in enumerate(E) if fm>>j&1];C=comp(n,F)
    if len(F)!=n-len(C):continue
    deg=[sum(v in e for e in F) for v in range(n)]
    if max(deg)>2:continue
    X=set(E)-set(F);M=set(v for e in X for v in e);CX=comp(n,X,M)
    for z in [i for i in range(n) if deg[i]<2]:
     A={z}|(M-{min(c,key=lambda i:(D[z][i],-i)) for c in CX})
     assert len(A)==len(M)-len(CX)+1<=len(C)+len(E)-n+1
     H=set()
     for x,y in combinations(range(n),2):
      if all(D[a][x]==D[a][y] for a in A):
       unresolved+=1
       p=max((a for a in A if D[z][a]+D[a][x]==D[z][x]),key=lambda a:(D[z][a],a))
       assert deg[p]==2 and p!=z
       H.add(p)
       # independently trace all shortest next-hop choices and check unique forest path.
       starts=[]
       for t in (x,y):
        u=p
        while u!=t:
         nxt=[v for v,w in adj[u] if w+D[v][t]==D[u][t]]
         assert len(nxt)==1 and tuple(sorted((u,nxt[0]))) in F
         if u==p:starts.append(nxt[0])
         u=nxt[0]
       assert starts[0]!=starts[1]
     L={}
     for p in A:
      if p in H:
       q=max(v if u==p else u for u,v in F if p in (u,v));l=W[tuple(sorted((p,q)))]
       L[p]=[min(4*D[p][v]+1,4*l-1+4*D[q][v]) for v in range(n)]
      else:L[p]=[4*D[p][v] for v in range(n)]
     for x,y in combinations(range(n),2):
      assert any(L[a][x]!=L[a][y] for a in A)
      checks+=1
     moves+=len(H);cases+=1
print(cases,checks,unresolved,moves)
