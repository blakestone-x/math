from sympy import QQ,sqrt
from itertools import combinations,product
from sympy import symbols,Poly,CRootOf
x=symbols('x');f=Poly(208*x*x-128*x+1,x);assert f.is_irreducible
K=QQ.algebraic_field((f,CRootOf(f,1)));q=K.unit;o=K.one;z=K.zero
# c^2=q; c*d and c*s from exact Groebner relations.
cd=11792768*q**4/3105-6275488*q**3/1035+269776*q*q/115-116687*q/3105
cs=-50996608*q**4/9315+26896448*q**3/3105-1128896*q*q/345+185302*q/9315
assert cd==-(200*q*q-172*q-o)/(8*(11*q-2*o))
assert cs==-(244*q*q-191*q+o)/(6*(11*q-2*o))
ds=cd*cs/q
V=[(o,z),(2*q-o,-2*cd/3),(-(cs+ds)/2,-cs/2+ds/6)]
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
word=json.load(open('finite-classes.json'))['291']['word'];vals={}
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
