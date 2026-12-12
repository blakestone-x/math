from itertools import product
from functools import lru_cache
from collections import Counter
from sympy import QQ, Poly, Rational, Symbol
from sympy.polys.fields import field
K,t=field('t',QQ); u=Symbol('u'); Z=K(0); W=K(1)
c,s=(1-t*t)/(1+t*t),2*t/(1+t*t)
C,S=4*c**3-3*c,3*s-4*s**3
@lru_cache(maxsize=None)
def real(co):
 return bool(Poly.from_list([Rational(a,b) for a,b in co][::-1],u).count_roots(0,Rational(9,100)))
def coeff(f):
 v=[f.get((i,),QQ.zero) for i in range(f.degree()+1)]
 return tuple((int(x.numerator),int(x.denominator)) for x in v)
def phases(ps):
 for p in ps:
  if not p:continue
  for f,e in p.factor_list()[1]:
   f=f.monic()
   if f.degree()>0 and f!=t.numer and real(coeff(f)):yield f

class QH:
 __slots__=('a','b')
 def __init__(self,a=Z,b=Z):self.a=K(a);self.b=K(b)
 def __sub__(self,q):return QH(self.a-q.a,self.b-q.b)
 def __add__(self,q):return QH(self.a+q.a,self.b+q.b)
 def sq(self):return QH(self.a*self.a+H*self.b*self.b,2*self.a*self.b)
 def scale(self,q):return QH(self.a*q,self.b*q)
 def norm(self):return self.a*self.a-H*self.b*self.b
 def mod(self,f):
  assert self.a.denom.rem(f) and self.b.denom.rem(f)
  return (self.a.numer*self.b.denom).rem(f),(self.b.numer*self.a.denom).rem(f)
def dst(a,b):return (a[0]-b[0]).sq()+(a[1]-b[1]).sq()
def possible_at(D,palette,f):
 hn,hd=H.numer.rem(f),H.denom.rem(f)
 assert hd
 cand=None
 for d in D:
  E=[]; wild=False
  for q in palette:
   a,b=(d-q).mod(f)
   if not b:
    if not a:wild=True;break
   elif not ((a*a*hd-b*b*hn).rem(f)):
    E.append((a,b))
  if wild:continue
  if not E:return False
  cand=E if cand is None else [(a,b) for a,b in cand if any(not (a*y-b*x).rem(f) for x,y in E)]
  if not cand:return False
 return True
for label,H in [(3,4*S*S-W/4)]:
 assert any(e%2 for p in (H.numer,H.denom) for _f,e in p.factor_list()[1])
 X=[(QH(),QH()),(QH(C),QH(-S)),(QH(c),QH(-s)),(QH(c),QH(s)),(QH(C),QH(S)),(QH(Z,W),QH(-W/2)),(QH(Z,W),QH(W/2))]
 palette=[dst(X[1],X[j]) for j in (2,3,4)]+[QH(W)]+[dst(X[5],X[j]) for j in (1,2,3,4)]
 cnt=Counter(); keep=set(); possible=set()
 for ai,bi,ci in product(range(8),repeat=3):
  a,b,d=(palette[j] for j in (ai,bi,ci))
  y=(b-d).scale(1/(4*s))
  x=((a-b).scale(W/2)-y.scale(S-s)).scale(1/(c-C))
  D=[dst((x,y),P) for P in X]
  A=(D[1]-a).norm()
  cnt['assignments']+=1
  if A:
   factors=set(phases([A.numer]))
  else:
   cnt['identity radius']+=1
   for q in D:
    ns=[(q-z).norm() for z in palette]
    if any(not z for z in ns):continue
    factors=set(phases([z.numer for z in ns]))
    break
   else:
    cnt['full identity']+=1
    possible.add((ai,bi,ci))
    print('full identity',label,ai,bi,ci,flush=True)
    continue
  cnt['factor trials']+=len(factors)
  for f in sorted(factors,key=coeff):
   if not (4*S*S-W).numer.rem(f):
    cnt['old chord equals diameter']+=1
    continue
   if possible_at(D,palette,f):
    cnt['possible']+=1
    possible.add((ai,bi,ci)); keep.add(f)
    print('possible',label,ai,bi,ci,f,flush=True)
 print('old radial',label,sorted(cnt.items()),'distinct rows',len(possible),flush=True)
 print('remaining phases',sorted(map(str,keep)),flush=True)
 assert not possible
