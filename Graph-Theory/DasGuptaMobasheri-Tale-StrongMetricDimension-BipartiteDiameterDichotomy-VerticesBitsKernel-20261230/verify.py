from itertools import combinations
from collections import defaultdict,deque
import random

def graph(V,E):
 G={v:set() for v in V}
 for u,v in E:G[u].add(v);G[v].add(u)
 return G

def dist(G,u):
 D={u:0};Q=deque([u])
 while Q:
  v=Q.popleft()
  for w in G[v]:
   if w not in D:D[w]=D[v]+1;Q.append(w)
 return D

def sr(G):
 D={v:dist(G,v) for v in G}
 return graph(G,[(u,v) for u,v in combinations(G,2) if all(D[x][v]<=D[u][v] for x in G[u]) and all(D[x][u]<=D[u][v] for x in G[v])]),D

def vc(G):
 V=list(G);E=[(u,v) for u,v in combinations(V,2) if v in G[u]]
 for k in range(len(V)+1):
  for C in combinations(V,k):
   S=set(C)
   if all(u in S or v in S for u,v in E):return k

def make4(H,b):
 X={v:[('x',v,j) for j in range(2**b)] for v in H};Y={('Yv',v):set(X[v]) for v in H}
 for v,w in combinations(H,2):
  if w not in H[v]:Y[('Ypair',v,w)]=set(X[v]+X[w])
 for v in H:
  for i in range(b):
   for a in range(2):Y['Ybit',v,i,a]={x for x in X[v] if (x[-1]>>i)&1==a}
 Y['empty',0]=set();Y['empty',1]=set();orig={x for L in X.values() for x in L};V=orig|set(Y)|{('d',y) for y in Y}|{'hub'}
 E=[('hub',y) for y in Y]+[(y,x)for y,N in Y.items()for x in N]+[(y,('d',z))for y in Y for z in Y if y!=z];G=graph(V,E);R,D=sr(G)
 assert max(max(d.values()) for d in D.values())==4 and max(D['hub'].values())==2
 assert len({frozenset(G[v]) for v in G})==len(G) and len({frozenset(G[v])|{v} for v in G})==len(G)
 for y in Y:assert R[('d',y)]=={y}
 assert not R['hub']
 for u,v in combinations(orig,2):assert (v in R[u])==(v[1] in H[u[1]])
 assert all(u in Y or v in Y or (u in orig and v in orig) for u in R for v in R[u])

def make2(H):
 n=len(H);r=(n-1).bit_length();X=list(H);C=[('c',j) for j in range(r)];D=[('d',j) for j in range(r)];V=X+C+D+['hub'];E=[('hub',v)for v in V if v!='hub']+[(u,v)for u,v in combinations(X,2) if v not in H[u]]+list(combinations(C,2))+list(combinations(D,2))
 for j in range(r):E += [(D[j],v)for v in X+[c for c in C if c!=C[j]]] + [(C[j],v)for i,v in enumerate(X)if(i>>j)&1]
 G=graph(V,E);R,dist=sr(G);assert max(max(d.values())for d in dist.values())==2
 assert len({frozenset(G[v])|{v} for v in G})==len(G)
 for u,v in combinations(X,2):assert (v in R[u])==(v in H[u])
 for j in range(r):assert R[D[j]]=={C[j]}
 assert all(u in C or v in C or (u in X and v in X) for u in R for v in R[u])
 assert not R['hub'] and vc(R)==vc(H)+r

def test3(G):
 D=dist(G,0)
 if len(D)!=len(G):return False
 if any(D[u]%2==D[v]%2 for u in G for v in G[u]):return False
 if max(max(dist(G,u).values())for u in G)>3:return False
 A=[u for u in G if D[u]%2==0];B=[u for u in G if D[u]%2==1];classes=[]
 for side in (A,B):
  C=defaultdict(list)
  for u in side:C[frozenset(G[u])].append(u)
  classes.append(list(C.values()))
 a=[('a',i)for i in range(len(classes[0]))];b=[('b',j)for j in range(len(classes[1]))];Q=graph(a+b,[(a[i],b[j])for i,U in enumerate(classes[0])for j,V in enumerate(classes[1])if V[0] not in G[U[0]]]);R,_=sr(G)
 assert vc(R)==(len(G)-len(Q)+vc(Q) if len(G)>2 else 1)
 return True

cnt3=cnt4=cnt2=0;rng=random.Random(14081390)
for n in range(2,7):
 E=list(combinations(range(n),2));masks=range(1<<len(E))if n<=5 else rng.sample(range(1<<len(E)),100)
 for mask in masks:
  H=graph(range(n),[e for i,e in enumerate(E)if(mask>>i)&1]);cnt3+=test3(H)
  if not any(H.values()):continue
  if n<=4 or rng.randrange(6)==0:
   for b in (1,2):make4(H,b);cnt4+=1
   H={v:N for v,N in H.items()if N};make2(H);cnt2+=1
# The old transformation preserves the induced 2K2 among original C4 vertices.
J=graph(range(5),[(0,2),(1,3)]+[(4,v)for v in range(4)]);E=[(u,v)for u,v in combinations(J,2)if v in J[u]];V=list(J)+[('mid',i) for i in range(len(E))];G=graph(V,[(a,('mid',i))for i,(u,v)in enumerate(E)for a in (u,v)]);R,D=sr(G);i=E.index((0,2));j=E.index((1,3));assert D[('mid',i)][('mid',j)]==6 and ('mid',j)in R[('mid',i)]
print(f'PASS {cnt3} connected bipartite diameter<=3 instances (all labelled graphs n<=5 plus sample n6); {cnt4} twin-free diameter4 constructions at m=2,4; {cnt2} diameter2 kernel realizations with exhaustive cover optima; subdivision midpoint MMD distance6.')
