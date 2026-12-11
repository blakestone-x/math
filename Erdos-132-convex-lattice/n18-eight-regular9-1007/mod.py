from itertools import product
p=1009
# Quadratic extension represented a+b*u, u^2=11 (nonsquare).
nu=next(a for a in range(2,p) if pow(a,(p-1)//2,p)==p-1)
def add(x,y):return ((x[0]+y[0])%p,(x[1]+y[1])%p)
def neg(x):return (-x[0]%p,-x[1]%p)
def sub(x,y):return add(x,neg(y))
def mul(x,y):return ((x[0]*y[0]+nu*x[1]*y[1])%p,(x[0]*y[1]+x[1]*y[0])%p)
def sc(x,a):return (x[0]*a%p,x[1]*a%p)
def sqrt(a):
 for x in range(p):
  if x*x%p==a:return (x,0)
 for y in range(p):
  if nu*y*y%p==a:return (0,y)
 assert False
root=next(x for x in range(2,p) if pow(x,9,p)==1 and pow(x,3,p)!=1)
z=[pow(root,k,p) for k in range(9)];cs=[(z[k]+z[-k])%p for k in range(5)];old={(2-c)%p for c in cs[1:]};D={(x,0) for x in old};one=(1,0);zero=(0,0)
rs=set()
for c,d in product(cs,old):
 delta=(c*c-4*(1-d))%p;s=sqrt(delta)
 for sg in (s,neg(s)):rs.add(sc(add((c,0),sg),pow(2,-1,p)))
print('field',p,'nonsquare',nu,'root',root,'old',sorted(old),'radiusroots',len(rs),flush=True)
V=[((q,0),(z[-i],0)) for i,q in enumerate(z)]
def dist(v,w):return mul(sub(v[0],w[0]),sub(v[1],w[1]))
P=set((sc(r,z[a]),sc(r,z[-a])) for r in rs for a in range(9));P.difference_update(V);P.add((zero,zero));P=sorted(P)
ns=[frozenset(dist(v,w) for w in V)-D for v in P];P=[v for v,N in zip(P,ns) if len(N)<=4];ns=[frozenset(dist(v,w) for w in V)-D for v in P]
print('candidatepoints',len(P),'newsizes', {k:sum(len(N)==k for N in ns) for k in range(5)},flush=True)
# Every feasible extension family is clique with pairwise union <=4 and connecting length in old or total-new budget.
adj=[set() for _ in P]
for i in range(len(P)):
 for j in range(i):
  if len(ns[i]|ns[j]|({dist(P[i],P[j])}-D))<=4:adj[i].add(j);adj[j].add(i)
best=[];visits=0
def dfs(ch,opts,new):
 global best,visits
 visits+=1
 if len(ch)>len(best):best=ch;print('best',len(best),flush=True)
 while opts and len(ch)+len(opts)>len(best):
  i=opts.pop();nn=new|ns[i]
  for j in ch:nn|={dist(P[i],P[j])}-D
  if len(nn)<=4:dfs(ch+[i],opts&adj[i],nn)
dfs([],set(range(len(P))),set());print('maxadded',len(best),'visits',visits,'indices',best,'points',[P[i] for i in best],flush=True)
import json
json.dump(dict(p=p,nu=nu,root=root,radii=sorted(rs),points=P,new=[sorted(N) for N in ns],best=best,visits=visits),open('/tmp/n18-c9/mod.json','w'))
