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


from itertools import combinations
from collections import defaultdict
B0=W/4+S
trace=2*C
Hdisc=C*C-B0
assert any(e%2 for p in (Hdisc.numer,Hdisc.denom) for _f,e in p.factor_list()[1])
class QH:
 __slots__=('a','b')
 def __init__(self,a=Z,b=Z):self.a=K(a);self.b=K(b)
 def __sub__(self,q):return QH(self.a-q.a,self.b-q.b)
 def __add__(self,q):return QH(self.a+q.a,self.b+q.b)
 def sq(self):return QH(self.a*self.a-B0*self.b*self.b,2*self.a*self.b+trace*self.b*self.b)
 def scale(self,q):return QH(self.a*q,self.b*q)
 def norm(self):return self.a*self.a+trace*self.a*self.b+B0*self.b*self.b
 def mod(self,f):
  assert self.a.denom.rem(f) and self.b.denom.rem(f)
  return (self.a.numer*self.b.denom).rem(f),(self.b.numer*self.a.denom).rem(f)
def dst(a,b):return (a[0]-b[0]).sq()+(a[1]-b[1]).sq()

def possible_at(D,palette,f):
 def ff(z):
  a,b=z.numer.rem(f),z.denom.rem(f)
  assert b
  return a,b
 cn,cd=ff(trace);bn,bd=ff(B0)
 cand=None
 for d in D:
  E=[]; wild=False
  for q in palette:
   a,b=(d-q).mod(f)
   if not b:
    if not a:wild=True;break
   elif not ((a*a*cd*bd+cn*a*b*bd+bn*b*b*cd).rem(f)):
    E.append((a,b))
  if wild:continue
  if not E:return False
  cand=E if cand is None else [(a,b) for a,b in cand if any(not (a*y-b*x).rem(f) for x,y in E)]
  if not cand:return False
 P=[(a-b).mod(f) for a,b in combinations(palette,2)]
 if cand is None:return all(a or b for a,b in P)
 return any(all((a*y-b*x).rem(f) for a,b in P) for x,y in cand)
X=[(QH(),QH()),(QH(C),QH(-S)),(QH(c),QH(-s)),(QH(c),QH(s)),(QH(C),QH(S)),(QH(Z,W),QH(-W/2)),(QH(Z,W),QH(W/2))]
palette=[dst(X[1],X[j]) for j in (2,3,4)]+[QH(W)]+[dst(X[5],X[j]) for j in (1,2,3)]+[dst(X[5],X[0])]
cnt=Counter();keep=defaultdict(set);ident=set()
assert all((a-b).norm() for a,b in combinations(palette,2))
for ai,bi,ci in product(range(8),repeat=3):
 a,b,d=(palette[j] for j in (ai,bi,ci))
 y=(b-d).scale(1/(4*s));x=((a-b).scale(W/2)-y.scale(S-s)).scale(1/(c-C))
 D=[dst((x,y),P) for P in X]
 A=(D[1]-a).norm()
 cnt['assignments']+=1
 if A:factors=set(phases([A.numer]))
 else:
  cnt['identity radius']+=1
  for q in D:
   ns=[(q-z).norm() for z in palette]
   if any(not z for z in ns):continue
   factors=set(phases([z.numer for z in ns]));break
  else:
   cnt['full identity']+=1;ident.add((ai,bi,ci));continue
 cnt['factor trials']+=len(factors)
 for f in sorted(factors,key=coeff):
  if not (4*S*S-W).numer.rem(f):
   cnt['old chord equals diameter']+=1;continue
  if possible_at(D,palette,f):
   cnt['possible']+=1;keep[f].add((ai,bi,ci))
   print('candidate',ai,bi,ci,f,flush=True)
print(sorted(cnt.items()),flush=True)
print('max extra rows',len(ident)+max((len(z) for z in keep.values()),default=0),flush=True)
assert len(ident)+max((len(z) for z in keep.values()),default=0)<10
