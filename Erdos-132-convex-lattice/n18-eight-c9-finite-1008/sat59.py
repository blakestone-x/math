from sympy import QQ,sqrt
from itertools import combinations,product
K=QQ.algebraic_field(sqrt(5));t=K.unit;o=K.one;z=K.zero
V=[(o,z),(3*(t-o)/4,(t-o)/4),(o/2,o/2)]
def rot(v):a,b=v;return ((-a-3*b)/2,(a-b)/2)
V=V+[rot(v) for v in V]+[rot(rot(v)) for v in V]
def norm(v):a,b=v;return a*a+3*b*b
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def dist(a,b):return norm(sub(a,b))
def solve(a,b,c,r,s,q):
 u=sub(b,a);v=sub(c,a);u=(2*u[0],6*u[1]);v=(2*v[0],6*v[1]);det=u[0]*v[1]-u[1]*v[0]
 if not det:return None
 h=norm(b)-norm(a)+r-s;l=norm(c)-norm(a)+r-q
 return ((h*v[1]-l*u[1])/det,(u[0]*l-v[0]*h)/det)
import json
word=json.load(open('finite-classes.json'))['59']['word'];vals={}
for (a,b),r in zip(combinations(range(9),2),word):
 d=dist(V[a],V[b]);assert r not in vals or vals[r]==d;vals[r]=d
S=set(vals.values());assert len(S)==6;print('sixpalette', [K.to_sympy(vals[r]) for r in sorted(vals)],flush=True)
cand=set();trials=0
for i,j,k in combinations(range(7),3):
 p=solve(V[i],V[j],V[k],z,z,z)
 if p is None:continue
 cand.add(p)
 for r,s,q in product(S,repeat=3):
  p=solve(V[i],V[j],V[k],r,s,q);trials+=1
  if dist(p,V[i])==r:cand.add(p)
print('trials',trials,'candidates',len(cand),flush=True)
P=[];news=[]
for p in cand-set(V):
 new={dist(p,v) for v in V}-S
 if len(new)<=2:P.append(p);news.append(new)
print('candidate additions',len(P),flush=True)
for p,new in zip(P,news):print('site',[K.to_sympy(x) for x in p],'new',[K.to_sympy(x) for x in new],flush=True)
best=[]
def dfs(ch,opts,new):
 global best
 if len(ch)>len(best):best=ch
 while opts and len(ch)+len(opts)>len(best):
  i=opts.pop();nn=new|news[i]
  for j in ch:nn|={dist(P[i],P[j])}-S
  if len(nn)<=2:dfs(ch+[i],opts.copy(),nn)
dfs([],list(range(len(P))),set());print('maxadd',len(best),'best',best,flush=True)
assert len(best)<9
