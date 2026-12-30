from itertools import combinations
from random import Random
R=Random(3412)
def masks(n):return range(1<<n)
def subsets(n,k=None):
 if k is None:
  for j in range(n+1):yield from combinations(range(n),j)
 else:yield from combinations(range(n),k)
def threshold(d,r):return (d+r+1)//2
def check(A,adj,r):
 A=set(A)
 return bool(A) and all(not (a:=len(N&A)) or a>=threshold(len(N),r) for i,N in enumerate(adj) if i not in A)
class Graph:
 def __init__(self):self.adj=[]
 def new(self,n=1):
  ids=list(range(len(self.adj),len(self.adj)+n));self.adj.extend(set() for _ in ids);return ids
 def edge(self,i,j):
  assert i!=j;self.adj[i].add(j);self.adj[j].add(i)
 def join(self,A,B):
  for i in A:
   for j in B:self.edge(i,j)
def vector_graph(vec,t,m,r,star):
 n=len(vec); l=len(t);p=max(r+2,3,max(map(sum,vec)));h=2*p-r-2
 g=Graph();X=g.new(l+3);G,H,z,*x=X;y=g.new()[0];g.join([y],X)
 C=n*(h+1 if star else p);b=C+r+1;K=b+m*p
 U=g.new(b);g.join(U,X);gadgets=[];tags=[]
 for a in vec:
  P=g.new(h+1 if star else p);gadgets.append(P);g.join(P,[G,H]);avail=P[1:] if star else P
  if star:g.join(P[:1],P[1:])
  else:
   for u,v in zip(P,P[1:]):g.edge(u,v)
  j=0;tag=[]
  for xj,w in zip(x,a):
   D=avail[j:j+w];j+=w;g.join(D,[xj]);tag.extend(D)
  tags.append(tag)
 g.join(g.new(C),[z,y])
 for j,xj in enumerate(x):g.join(g.new(C+2*t[j]-sum(a[j] for a in vec)),[xj,y])
 for _ in range(2*K+1):
  a,b0=g.new(2);g.edge(a,b0);g.edge(y,a)
 return g.adj,U,gadgets,tags,K,p
def balanced(vec,t,m):
 n=len(vec);l=len(t);W=[sum(a[j] for a in vec) for j in range(l)];M=[max(w,x) for w,x in zip(W,t)];L=n
 pool=[tuple(v)+(1,0) for v in vec]+[(0,)*(l+2)]*n+[tuple(a-b for a,b in zip(M,t))+(L-m,1),tuple(a+b-c for a,b,c in zip(M,t,W))+(L+m-n,1)]
 B=[max(1,max(v[j] for v in pool)) for j in range(l+2)]
 real=[v+tuple(a-b for a,b in zip(B,v)) for v in pool]
 return real+[(0,)*(2*(l+2))],n+1
def cocluster_graph(pool,q,r):
 d=len(pool[0]);a=r+1;p=max(4*a,r+3,8,4*max(map(sum,pool)));K=q*p+a
 g=Graph();X=g.new(d);parts=[g.new(p) for _ in pool];special=g.new(a)
 for i,P in enumerate(parts):
  for Q in parts[:i]+[special]:g.join(P,Q)
 for P,v in zip(parts,pool):
  j=0
  for x,w in zip(X,v):g.join([x],P[j:j+w]);j+=w
 g.join(X,special[:r]);return g.adj,parts,special,K
local=0
for r in range(1,5):
 for p in range(max(3,r+2),max(3,r+2)+3):
  for star in (False,True):
   h=2*p-r-2;n=h+1 if star else p
   neigh=[set() for _ in range(n)]
   for i in range(n-1):
    a,b=(0,i+1) if star else (i,i+1);neigh[a].add(b);neigh[b].add(a)
   for mask in masks(n):
    A={i for i in range(n) if mask>>i&1}
    # Minimum external forbidden degree is two; a tag can only make a threshold harder.
    feasible=all(not (a:=len(N&A)) or a>=threshold(len(N)+2,r) for i,N in enumerate(neigh) if i not in A)
    if feasible and A:assert len(A)>=p and (star or len(A)==n)
    if star and A==set(range(1,p+1)):assert feasible
    local+=1
tests=0;full=0
for _ in range(80):
 n=R.randrange(2,5);l=R.randrange(1,3);m=R.randrange(1,n+1)
 vec=[tuple(R.randrange(3) for _ in range(l)) for _ in range(n)]
 W=[sum(v[j] for v in vec) for j in range(l)]
 t=tuple(R.randrange(w+1) for w in W)
 yes=[I for I in subsets(n) if len(I)<=m and all(sum(vec[i][j] for i in I)>=t[j] for j in range(l))]
 for star in (False,True):
  for r in (1,2,3):
   adj,U,gadgets,tags,K,p=vector_graph(vec,t,m,r,star)
   for I in yes:
    A=list(U)
    for i in I:
     if not star:A+=gadgets[i]
     else:
      tag=tags[i];A+=tag+[v for v in gadgets[i][1:] if v not in tag][:p-len(tag)]
    assert len(A)<=K and check(A,adj,r)
    full+=1
 pool,q=balanced(vec,t,m)
 totals=[sum(v[j] for v in pool) for j in range(len(pool[0]))]
 sols=[I for I in subsets(len(pool),q) if all(2*sum(pool[i][j] for i in I)>=totals[j] for j in range(len(totals)))]
 rmss=any(all(sum(vec[i][j] for i in I)==t[j] for j in range(l)) for I in subsets(n,m))
 assert bool(sols)==rmss and all(len(pool)-1 not in I for I in sols)
 # Check one complete graph witness per positive instance and r.
 if sols:
  for r in (1,2,3):
   adj,parts,sp,K=cocluster_graph(pool,q,r)
   A=sp+[v for i in sols[0] for v in parts[i]]
   assert len(A)==K and check(A,adj,r);full+=1
 tests+=1
print('exact exhaustive local gadget selections:',local)
print('exact balanced-pool comparisons vs RMSS:',tests)
print('full explicit graph YES-witness checks:',full)
