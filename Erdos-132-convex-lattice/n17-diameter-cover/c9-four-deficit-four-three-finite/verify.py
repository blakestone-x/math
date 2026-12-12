"""Algebraic finite phase reduction for C9 multiplicity (4,3,1,1)."""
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
 def reg(self,p):
  return s.Poly(p,v,domain=K)
 def red(self,F):
  a,b=s.cancel(F).as_numer_denom()
  A,B=s.Poly(a,v,domain=K),s.Poly(b,v,domain=K)
  # If denominator is identically zero, the chart has no physical point.
  return self.reg((A*B.invert(self.f)).rem(self.f))
def inspect(a,b,lo=0,hi=None):
 for x,y in words(a,b)[lo:hi]:
  S,T,w,z,V=phases(x,y)
  S1,T1=star(S),star(T)
  H=to_poly(S*S1-T*T1)
  for G,e in H.factor_list()[1]:
   F=G.as_expr()
   if G.degree(v)==0:
    yield (x,y,'vertical',F)
    continue
   if G.degree(u)==0:
    assert F==v*v+v+1
    yield(x,y,'horizontal',F)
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
    if len(D)==9:
     yield(x,y,'nine distinct formal labels',F)
     break
   else:raise AssertionError((x,y,F,len(D)))

def exact_vertical(x,y,H):
 if H==u*u+u+1:return 'vertical excluded by aperture'
 H5=u**4+u**3+u**2+u+1
 assert (x,y)==('B','AAAABB') and H==H5
 # On H5 we have S=1+v, T=u**4*v*(1+v), final b=u**4*v**2.
 A,B=W(x),W(y);S,T=sum(A),sum(B)
 assert S==1+v and B[-1]==u**4*v**2
 R=lambda q:s.Poly(q,u,v,domain=s.QQ).rem(s.Poly(H5,u,v,domain=s.QQ)).is_zero
 assert R(T-u**4*v*S)
 # The second singleton step is -T/(S*b)=-1/v, impossible on the physical arc.
 assert R(v*T-S*B[-1])
 return 'vertical excluded by singleton phase'

if __name__=='__main__':
 import sys
 Z=words(4,3);assert len(Z)==76
 lo=int(sys.argv[1]) if len(sys.argv)>1 else 0
 hi=int(sys.argv[2]) if len(sys.argv)>2 else len(Z)
 digits=Counter()
 for x,y,C,D in inspect(4,3,lo,hi):
  k=exact_vertical(x,y,D) if C=='vertical' else C
  digits[k]+=1
 assert 0<=lo<hi<=len(Z)
 if (lo,hi)==(0,76):
  assert digits==Counter({'nine distinct formal labels':51,'repeat':27,'zero-angle':3,
    'horizontal':3,'vertical excluded by aperture':4,'vertical excluded by singleton phase':1,
    'undefined':2,'zero-distance or unit chord':4}),digits
 print('binary block chart range',lo,hi,'out of',len(Z))
 print('closure factors',sum(digits.values()))
 print(sorted(digits.items()))
