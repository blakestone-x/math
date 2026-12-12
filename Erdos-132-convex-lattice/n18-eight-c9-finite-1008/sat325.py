from sympy import QQ, symbols, Poly, CRootOf
from itertools import product
x=symbols('x');f=Poly(x**5+x**4-4*x**3-3*x*x+3*x+1,x)
K=QQ.algebraic_field((f,CRootOf(f,4)));t=K.unit;o=K.one;z=K.zero
P=[(o,z),(z,o)]
for k in range(2,11):a,b=P[-1];P.append((-b,a+t*b))
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def norm(v):a,b=v;return a*a+t*a*b+b*b
def dist(a,b):return norm(sub(a,b))
def solve(a,b,c,r,s,q):
 u=sub(b,a);v=sub(c,a);u=(2*u[0]+t*u[1],t*u[0]+2*u[1]);v=(2*v[0]+t*v[1],t*v[0]+2*v[1]);det=u[0]*v[1]-u[1]*v[0];assert det;h=norm(b)-norm(a)+r-s;l=norm(c)-norm(a)+r-q
 return ((h*v[1]-l*u[1])/det,(u[0]*l-v[0]*h)/det)
base=[P[k] for k in [5,4,3,2,0,10,9,8]];D=dist(base[3],base[7]);h=sub(base[3],base[4]);hh=norm(h);Q=(D-hh/4)/((4-t*t)*hh)
y=symbols('y');fac=Poly.from_list([o,z,-Q],y,domain=K).factor_list();assert len(fac[1])==1 and fac[1][0][0].degree()==2
class F:
 def __init__(self,a,b=z):self.a=a;self.b=b
 def __add__(self,v):
  if not isinstance(v,F):v=F(K.convert(v))
  return F(self.a+v.a,self.b+v.b)
 __radd__=__add__
 def __neg__(self):return F(-self.a,-self.b)
 def __sub__(self,v):return self+-v
 def __rsub__(self,v):return -self+v
 def __mul__(self,v):
  if not isinstance(v,F):v=F(K.convert(v))
  return F(self.a*v.a+Q*self.b*v.b,self.a*v.b+self.b*v.a)
 __rmul__=__mul__
 def __truediv__(self,v):
  if not isinstance(v,F):v=F(K.convert(v))
  den=v.a*v.a-Q*v.b*v.b
  return self*F(v.a/den,-v.b/den)
 def __eq__(self,v):return isinstance(v,F) and self.a==v.a and self.b==v.b
 def __hash__(self):return hash((self.a,self.b))
 def __bool__(self):return bool(self.a or self.b)
 def __repr__(self):return str((K.to_sympy(self.a),K.to_sympy(self.b)))
J=(-t*h[0]-2*h[1],2*h[0]+t*h[1]);m=tuple((a+b)/2 for a,b in zip(base[3],base[4]));new=tuple(F(a,b) for a,b in zip(m,J));V=[tuple(F(a) for a in v) for v in base]+[new];t0=t;t=F(t)
import json
word=json.load(open('finite-classes.json'))['325']['word'];pairs=[(a,b) for a in range(9) for b in range(a+1,9)];vals={}
for (a,b),rank in zip(pairs,word):
 v=dist(V[a],V[b]);assert rank not in vals or vals[rank]==v;vals[rank]=v
assert len(set(vals.values()))==8;S=set(vals.values());print('outside coords',new,flush=True)
print('palette distinct8; rank equalities verified',flush=True);cand=set();trials=0
for r,s,q in product(S,repeat=3):
 v=solve(V[0],V[1],V[2],r,s,q);trials+=1
 if dist(v,V[0])==r and all(dist(v,a) in S|{F(z)} for a in V):cand.add(v)
print('trials',trials,'survivors',len(cand),'existing',sum(v in V for v in cand),flush=True)
for v in cand-set(V):print('extra',v,flush=True)
# Actual new points use positive distances to anchors; candidates may include old sites only conservatively.
assert not(cand-set(V));print('PASS no added site, class325 at most9 points.')
