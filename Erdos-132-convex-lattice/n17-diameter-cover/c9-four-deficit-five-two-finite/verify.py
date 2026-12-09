import itertools as it,sympy as s
from collections import Counter,defaultdict
u,v=s.symbols('u v')
K=s.QQ.frac_field(u)
def words(a,b):
 n=a+b; out=set()
 for B in it.combinations(range(n),b):
  w=''.join('B' if i in B else 'A' for i in range(n))
  for i in range(4):
   x,y=w[:i],w[i:]
   out.add(min((x,y),(x[::-1],y[::-1])))
 return sorted(out)
def pref(w):
 r=[(0,0)]
 for k in w:
  a,b=r[-1];r.append((a+(k=='A'),b+(k=='B')))
 return r
def W(w):return [u**i*v**j for i,j in pref(w)]
def star(x):return s.sympify(x).xreplace({u:1/u,v:1/v})
def to_poly(x):
 p=s.Poly(s.together(x).as_numer_denom()[0],u,v,domain=s.QQ)
 return p
def phases(x,y):
 A,B=W(x),W(y);S,T=sum(A),sum(B);ww=-S/T/A[-1];zz=-T/S/B[-1]
 E=[w*T for w in A]+[-w*S for w in B]
 V=[0]
 for w in E[:-1]:V.append(s.expand(V[-1]+w))
 return S,T,ww,zz,V
class Curve:
 def __init__(self,F):
  self.f=s.Poly(F,v,domain=K)
  self.den=set()
  self.collect(self.f.LC())
 def collect(self,D):
  D=s.Poly(D,u,domain=s.QQ)
  self.den.update(x for x,e in D.factor_list()[1])
 def reg(self,p):
  p=s.Poly(p,v,domain=K)
  for e in p.all_coeffs():self.collect(s.fraction(s.cancel(e))[1])
  return p
 def red(self,F):
  a,b=s.cancel(F).as_numer_denom()
  A,B=s.Poly(a,v,domain=K),s.Poly(b,v,domain=K)
  # If denominator is identically zero, the chart has no physical point.
  return self.reg((A*B.invert(self.f)).rem(self.f))
def inspect(a,b):
 for x,y in words(a,b):
  S,T,w,z,V=phases(x,y)
  S1,T1=star(S),star(T)
  H=to_poly(S*S1-T*T1)
  for G,e in H.factor_list()[1]:
   F=G.as_expr()
   if G.degree(v)==0:
    yield (x,y,'vertical',F)
    continue
   C=Curve(F)
   try:
    aa=[C.red(t) for t in [u,v,w,z]]
    if len({j.as_expr() for j in aa})!=4:
     yield (x,y,'repeat',F)
     continue
    if any(j.as_expr()==-1 for j in aa):
     yield (x,y,'zero-angle',F)
     continue
    P=[C.red(q/T) for q in V];Q=[C.red(star(q)/T1) for q in V]
   except s.polys.polyerrors.NotInvertible:
    yield(x,y,'undefined',F)
    continue
   D={}
   for i,j in it.combinations(range(9),2):
    d=C.reg(((P[i]-P[j])*(Q[i]-Q[j])).rem(C.f))
    D.setdefault(d.as_expr(),(i,j))
    if not d.as_expr() or (d.as_expr()==1 and j-i not in (1,8)):
     yield (x,y,'zero-distance or unit chord',F)
     break
   else:yield(x,y,C,D)
if __name__=='__main__':
 a,b=(5,2)
 Z=words(a,b);assert len(Z)==48
 c=Counter()
 for x,y,C,D in inspect(a,b):
  if isinstance(C,str):
   if C=='vertical':
    assert D in (u*u+u+1,u**4+u**3+u**2+u+1),(x,y,D)
   c[C]+=1
  else:
   assert len(D)>=15,(x,y,len(D))
   c['formal '+str(len(D))]+=1
 assert c==Counter({'repeat':24,'vertical':11,'formal 18':7,'formal 19':7,'formal 17':6,'formal 16':3,'zero-angle':3,'zero-distance or unit chord':3,'formal 15':1}), c
 print("binary block words",len(Z))
 print("closure factors",sum(c.values()))
 print(sorted(c.items()))
 print("PASS: remaining 24 factors each have at least 15 formal label values")
