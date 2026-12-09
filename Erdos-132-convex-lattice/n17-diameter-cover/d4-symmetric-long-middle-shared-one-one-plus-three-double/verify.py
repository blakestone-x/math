#!/usr/bin/env python3
import json,sys
import sympy as S
from sympy.polys.fields import field
from sympy.polys.domains import QQ
from sympy.polys.polyconfig import setup
setup("USE_COLLINS_RESULTANT",True)
F,x,y=field("x,y",QQ); X,Y=S.symbols("x y")
def A(t):return [(1-t*t)/(1+t*t),2*t/(1+t*t)]
def square(t):return 4*t*t/(1+t*t)
def sub(v,w):return [a-b for a,b in zip(v,w)]
def dot(v,w):return sum(a*b for a,b in zip(v,w))
def ds(P,Q):v=sub(P,Q);return dot(v,v)
def solve(u,v,r,t):
 D=2*(u[0]*v[1]-u[1]*v[0])
 return [(r*v[1]-t*u[1])/D,(u[0]*t-v[0]*r)/D]
a=(y-x)/(1+x*y);b=(a-x)/(1+x*a)
Z0=[F(1),F(0)]; V=[Z0,A(x),A(a),A(y)]
K=[square(x),square(b),square(a),square(y)]

rows=json.load(sys.stdin)
assert len(rows)==7
def strip(z):
 p=z.numer.as_expr()
 assert p!=0
 return S.prod(g for g,m in S.factor_list(p)[1] if g not in (X,Y,X-Y,X+Y,X*X+1,Y*Y+1))
def run(k):
 p,q,sg=rows[k]
 if p==[4,5,6,7]:p,q,sg=q,p,-sg
 shared=next(x for x in p if 4<=x<=6)
 ix=[i for i,x in enumerate(p) if x<4 or x==7]
 a,b,c=[V[i] for i in ix]
 S0,S1,S2=[K[p[i]] if p[i]<4 else 1 for i in ix]
 P=solve(sub(b,a),sub(c,a),S0-S1,S0-S2)
 spr=2*dot(P,V[3])
 seen=1-2*dot(P,sub(V[p.index(shared)],V[3]))
 Q=solve(sub(V[3-q.index(shared)],V[0]),sub(P,V[0]),1-seen,spr-1)
 sqr=2*dot(Q,V[0])
 ps=[ds(P,V[3])-1,ds(Q,V[0])-1]
 levels=K+[1-2*dot(Q,sub(V[i],V[0])) for i in [3,2,1]]
 f,g=map(strip,ps)
 print(k,"base degrees",S.total_degree(f),S.total_degree(g),flush=True)
 base=S.Poly(S.resultant(f,g,Y),X).primitive()[1]
 print(k,"projection degree",base.degree(),flush=True)
 for tag,t in enumerate(levels):
  assert sqr-t!=0
  h=strip(sqr-t);v=S.Poly(S.resultant(f,h,Y),X)
  gcd=S.gcd(base,v).primitive()[1]
  assert not gcd.is_zero
  allowed=(X,X**2+1,3*X**2-1,X**2-3,X**2-4*X+1,X**2+4*X+1)
  factors=S.factor_list(gcd.as_expr())[1]
  assert all(f in allowed for f,m in factors)
  print(k,tag,"radius degree",S.total_degree(h),"gcd degree",gcd.degree(),"PASS",flush=True)
for k in range(len(rows)):run(k)

print('all seven profiles excluded by 49 exact radius projections')
