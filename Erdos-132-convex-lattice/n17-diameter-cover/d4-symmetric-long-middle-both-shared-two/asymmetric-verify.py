#!/usr/bin/env python3
"""Exact support exclusions for the fifteen asymmetric both-shared rows."""
import json,sys
import sympy as S
from sympy.polys.fields import field
from sympy.polys.domains import QQ
from sympy.polys.polyconfig import setup
from sympy.polys.rings import ring
setup("USE_COLLINS_RESULTANT",True)
R,x,y=field("x,y",QQ); X,Y,k=S.symbols("x y k")
rows=json.load(sys.stdin)
assert len(rows)==31 and sum(p==q for p,q,_ in rows)==16
sk=[-1,k,-k,1]
def coefdet(p,q):
 i,j=p.index(4),p.index(5); z,w=q.index(4),q.index(5)
 return S.expand(sk[i]*sk[w]-sk[j]*sk[z])
sing=[i for i,(p,q,g) in enumerate(rows) if p!=q and coefdet(p,q)==0]
reg=[i for i,(p,q,g) in enumerate(rows) if coefdet(p,q)!=0]
assert sing==[12,14,20] and reg==[1,2,3,4,5,6,8,9,11,13,16,18]
for i in reg:
 p,q,_=rows[i]
 f=S.Poly(coefdet(p,q),k)
 while f.eval(1)==0:f=f.exquo(S.Poly(k-1,k))
 assert f.count_roots(1,S.oo)==0

f=lambda z:2*z/(1+z*z)
c=lambda z:(1-z*z)/(1+z*z)
u,v=f(x),f(y); C,D=c(x),c(y)
old=[2-2*(C*D+u*v),4*v*v,2-2*(C*D-u*v),4*u*u,0,0,1]
coeff=[-v,u,-u,v]
def square(P,Q):return sum((a-b)**2 for a,b in zip(P,Q))
def regular(p,q):
 i,j=p.index(4),p.index(5);z,w=q.index(4),q.index(5)
 a,b,c,d=coeff[i],coeff[j],coeff[z],coeff[w]
 det=a*d-b*c;assert det
 r,t=[-sum(v*old[i] for i,v in zip(L,coeff)) for L in (p,q)]
 K=old[:];K[4:6]=[(r*d-t*b)/det,(a*t-c*r)/det]
 def xy(L):
  a,b,c,d=map(K.__getitem__,L)
  return (a+d-b-c)/(4*(D-C)),(b-c)/(4*v)
 P,Q=xy(p),xy(q[::-1])
 return [square(P,(C,-u))-K[p[0]],square(Q,(C,-u))-K[q[3]],square(P,Q)-1]
def special(p,q):
 assert p[1:3]==[4,5] and q[0]==4 and q[3]==5
 q=q[::-1]
 p0,p3=old[p[0]],old[p[3]]
 q1,q2=old[q[1]],old[q[2]]
 mp,mq=(p0+p3)/2,(q1+q2)/2
 py,qy=(p0-p3)/(4*u),(q1-q2)/(4*v)
 K=(mp-mq)/(2*(D-C))
 Bp,Bq=1+py**2-mp,1+qy**2-mq
 px=(K**2-2*D*K+Bq-Bp)/(2*(K-C-D))
 qx=K-px
 return [py*v+qy*u,square((px,py),(C,-u))-p0,square((qx,qy),(D,-v))-q1,square((px,py),(qx,qy))-1]
def strip(r):
 p=r.numer.as_expr();assert p!=0
 return S.prod(f for f,m in S.factor_list(p)[1] if f not in (X,Y,X-Y,X+Y,X*X+1,Y*Y+1))
def res(pol):
 g=0
 for w in pol[1:]:
  rr=S.resultant(pol[0],w,Y)
  g=S.gcd(g,rr)
  assert rr!=0 or g!=0
 return S.Poly(g,X).primitive()[1]
def exceptional(pol,g):
 f=X**4+8*X**3+2*X**2-8*X+1
 assert g.count_roots(0,S.Rational(27,100))==1
 assert g.rem(S.Poly(f,X)).is_zero and f.subs(X,S.Rational(13,100))*f.subs(X,S.Rational(14,100))<0
 a=S.CRootOf(f,2); assert S.Rational(13,100)<a<S.Rational(14,100)
 K=QQ.algebraic_field(a); ka=K.from_sympy(a)
 V,Z=ring("z",K)
 def spec(p):
  g=V.zero
  for (i,j),c in S.Poly(p,X,Y).terms():g+=(K.convert(c)*ka**i)*Z**j
  return g
 P=[spec(f) for f in pol]
 H=P[0].gcd(P[1]).gcd(P[2]).monic()
 assert H==Z+(-ka**3-9*ka**2-9*ka+3)/4
 # Since 13/100<a<14/100, the possible y is <−39/100.
 t=S.Rational(14,100)
 assert (-t**3-9*t**2-9*t+3)/4>S.Rational(39,100)
 print("6 field isolation x in (13/100,14/100), y<−39/100",flush=True)
for i in reg+sing:
 p,q,_=rows[i]
 pol=list(map(strip,regular(p,q) if i in reg else special(p,q)))
 deg=[S.total_degree(f) for f in pol]
 g=res(pol)
 for f in (X,X*X-4*X+1):
  f=S.Poly(f,X)
  while g.rem(f).is_zero:g=g.exquo(f)
 if i==6:exceptional(pol,g)
 else: assert g.count_roots(0,S.Rational(27,100))==0
 print(i,"degrees",",".join(map(str,deg)),"residual projection degree",g.degree(),"PASS",flush=True)
print("all fifteen asymmetric both-shared rows passed")
