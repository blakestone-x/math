from itertools import product, combinations
from functools import lru_cache
from collections import Counter
from sympy import QQ, Poly, Rational, Symbol
from sympy.polys.fields import field
K,t=field('t',QQ)
c,s=(1-t*t)/(1+t*t),2*t/(1+t*t)
C,S=4*c**3-3*c,3*s-4*s**3
u=Symbol('u')
def dst(a,b):return sum((x-y)**2 for x,y in zip(a,b))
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

families=[(C,-S),(c,-s),(c,s),(C,S)]
for label,(co,si) in enumerate(families):
 h=(1+si)/(2*co)
 X=[(K(0),K(0)),(C,-S),(c,-s),(c,s),(C,S),(h,K(-1)/2),(h,K(1)/2)]
 palette=[dst(X[1],X[j]) for j in (2,3,4)]+[K(1)]+[dst(X[5],X[j]) for j in (1,2,3,4)]
 assert len(set(palette))==8 and dst(X[5],X[0])==palette[4+label]
 cnt=Counter(); keep=set(); possible=set()
 for ai,bi,ci in product(range(8),repeat=3):
  a,b,d=(palette[j] for j in (ai,bi,ci))
  y=(b-d)/(4*s)
  x=((a-b)/2-(S-s)*y)/(c-C)
  Y=(x,y)
  D=[dst(Y,P) for P in X]
  A=D[1]-a
  cnt['assignments']+=1
  if A:
   factors=set(phases([A.numer]))
  else:
   cnt['identity radius']+=1
   for q in D:
    dif=[q-z for z in palette]
    if any(not z for z in dif):continue
    factors=set(phases([z.numer for z in dif]))
    break
   else:
    cnt['full identity']+=1
    possible.add((ai,bi,ci))
    print('full identity',label,ai,bi,ci,flush=True)
    continue
  cnt['factor trials']+=len(factors)
  for f in sorted(factors,key=coeff):
   if any(not (a-b).numer.rem(f) for a,b in combinations(palette,2)):
    cnt['palette collision']+=1
    continue
   if all(any(not (d-q).numer.rem(f) for q in palette) for d in D):
    cnt['possible']+=1
    possible.add((ai,bi,ci))
    keep.add(f)
    print('possible',label,ai,bi,ci,f,flush=True)
 print('family',label,sorted(cnt.items()),'distinct rows',len(possible),flush=True)
 print('remaining phases',sorted(map(str,keep)),flush=True)
 assert len(possible)<10
