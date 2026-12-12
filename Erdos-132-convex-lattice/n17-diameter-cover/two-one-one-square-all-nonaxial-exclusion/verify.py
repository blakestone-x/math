import sympy as sp
from sympy import QQ
from sympy.polys.rings import ring
from itertools import product
from collections import Counter
from functools import lru_cache
R,b,a=ring('b,a',QQ)
P,u=ring('a',QQ)
zero=R.zero
def d(P,Q):
 return (P[0]-Q[0])**2+(P[1]-Q[1])**2
def circ(rot,x,y):
 if rot==0:return (x,y)
 if rot==1:return (-y,x)
 if rot==2:return (-x,-y)
 if rot==3:return (y,-x)
 raise AssertionError
@lru_cache(None)
def factors(F,g):
 r=F.resultant(g)
 if not r:return None
 # resultants in this variable order are polynomials in a only
 assert r.ring.symbols==(a.ring.symbols[1],)
 h=r.monic()
 return frozenset(f.monic() for f,e in h.factor_list()[1] if f.monic()!=u)
def jointly(p,F,C,Ls):
 z=sp.Dummy('minor_parameter')
 pol=sp.Poly(p.as_expr(),p.ring.symbols[0],domain=QQ).monic()
 K=QQ.algebraic_field((pol,z))
 assert K.ext.root == z
 assert [QQ.to_sympy(c) for c in K.mod.to_list()] == pol.all_coeffs()
 U,v=ring('b0',K); u0=K.unit
 def map(P):
  coeff={}
  for (i,j),c in P.items():coeff[(i,)]=coeff.get((i,),K.zero)+K.convert(c)*u0**j
  return U.from_dict(coeff)
 W=map(F)
 if not W:return None
 G=W
 for cross in C:
  H=U.one
  for z in Ls:H=(H*map(cross-z)).rem(G)
  G=G.gcd(H)
  if G==U.one:break
 return G.monic()

def guard_bound(p,bb,lo,hi,Q):
 v=P.zero
 for (i,j),c in Q.items():v+=(c * bb**i * u**j)
 v=v.rem(p)
 if not v:return QQ.zero
 L=H=QQ.zero
 for i in range(v.degree(),-1,-1):
  d=(L*lo,L*hi,H*lo,H*hi)
  c=v.get((i,),QQ.zero)
  L=min(d)+c;H=max(d)+c
 return H

total=Counter()
for sig,eta in product((1,-1),repeat=2):
 L=2*a;A=b*(2+sig*b);B=A-2*sig*a*a
 Y1=L*a;Y2=L*b
 S=[(L,L),(L,-L),(-L,L),(-L,-L)]
 H=(A,Y1);I=(-B,eta*Y2)
 F=d(H,I)-8*L**2
 Pals=set([4*L**2]+[d(P,Q) for P in S for Q in (H,I)])
 assert len(Pals)==7 and zero not in Pals and 8*L**2 not in Pals
 for rot,s in product(range(4),(1,-1)):
  J=circ(rot,A,s*Y1);K=circ(rot,-B,eta*s*Y2)
  C=[d(P,Q) for P,Q in product((H,I),(J,K))]
  total["profiles"]+=1
  if any(v==zero or v==8*L**2 for v in C):
   total["duplicate or extra diameter"]+=1
   continue
  allowed=None
  for i,D in enumerate(C):
   if D in Pals:continue
   tests=[factors(F,D-g) for g in Pals]
   if None in tests:continue
   ss=set().union(*tests)
   allowed=ss if allowed is None else allowed&ss
   if not allowed:break

  assert allowed is not None
  row=Counter()
  guards=[b-a,1-b,A-L,B-L]
  guards += [8*L**2-v for v in sorted(Pals|set(C),key=str)]
  for p in sorted(allowed,key=str):
   row["resultant"]+=1
   if p==u-1 or p==u+1:
    row["a endpoint"]+=1
    continue
   g=jointly(p,F,C,Pals)
   if g==g.ring.one:
    row["joint gcd unit"]+=1
    continue
   assert g.degree()==1,(sig,eta,rot,s,p,g)
   b0=-g.get((0,),g.ring.domain.zero)
   bb=P.zero
   for c in b0.to_list():bb=bb*u+QQ.convert(c)
   pp=sp.Poly(p.as_expr(),p.ring.symbols[0],domain=QQ)
   interval=pp.intervals(eps=sp.Rational(1,10**12),inf=0,sup=1)
   if not interval:
    row["no physical a"]+=1
    continue
   for (lo,hi),m in interval:
    assert m==1
    lo,hi=QQ.convert(lo),QQ.convert(hi)
    ii=next((i for i,z in enumerate(guards) if guard_bound(p,bb,lo,hi,z)<=0),None)
    assert ii is not None,(sig,eta,rot,s,p,g,lo,hi)
    row["ear or diameter guard"]+=1
  total.update(row)
  print("profile",sig,eta,rot,s,sorted(row.items()),flush=True)
assert total=={"profiles":32,"duplicate or extra diameter":4,"resultant":32,"a endpoint":8,"no physical a":10,"ear or diameter guard":14},total
print("aggregate",sorted(total.items()),flush=True)
