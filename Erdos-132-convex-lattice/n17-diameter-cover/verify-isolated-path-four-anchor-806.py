from collections import defaultdict
from itertools import product,combinations
from time import monotonic
import sympy as sp
z,w=sp.symbols("z w")
P=lambda t: sp.Poly(t,z,w,domain=sp.ZZ)
# Encode Laurent polynomials after multiplying palette by H=z^2 w^2.
H=P(z**2*w**2)
def lenp(s):
 d={}
 for (i,j,u),(k,l,v) in product(s,repeat=2):
  key=(2+i-k,2+j-l);d[key]=d.get(key,0)+u*v
 return sp.Poly.from_dict(d,(z,w),domain=sp.ZZ)
a=[(0,0,1),(1,0,-1),(1,1,1),(2,1,-1),(2,2,1)]
b=[(0,0,1),(0,1,-1),(1,1,1),(1,2,-1)] 
V=[lenp(s) for s in [[a[0]],a[:2],b[:2],a[:3],a[:4],b[:4],a[:5]]]
W=P(w); Z=P(z); one=P(1)
def key(f): return tuple(sorted(f.monic().terms()))
fac=lambda f:{key(g) for g,j in sp.factor_list(f)[1]}
bad=fac(Z*W*(Z**2-one)*(W**2-one))
for a,b in combinations(V,2): bad|=fac(a-b)
J=Z*(W**2-one); pp=W*(Z**2-one); qq=J-(Z**2*W**2-one)
convert=lambda k:sp.Poly.from_dict(dict(k),(z,w),domain=sp.QQ).clear_denoms(convert=True)[1]
def count4():
 identities=set();curves=defaultdict(set);mult=defaultdict(int);individual=[];sumbe=0
 for i,j,k in product(range(7),repeat=3):
  A,B,C=V[i],V[j],V[k]; U=H+B-A; T=H+B-C
  E= -(W**2-one)**2*B*H-W**2*(U**2+T**2)+W*(W**2+one)*U*T
  if not E.is_zero:
   ee=fac(E)-bad
  for l,D in enumerate(V):
   F=J*(B+V[1]-D)-pp*U-qq*T
   t=(i,j,k)
   if E.is_zero and F.is_zero:identities.add(t);continue
   if E.is_zero:gs=fac(F)-bad
   elif F.is_zero:gs=ee
   else:gs={f for f in ee if F.rem(convert(f)).is_zero}
   for g in gs:curves[g].add(t)
   if not E.is_zero and not F.is_zero:
    re=one
    for g in ee-gs:re*=convert(g)
    if re.total_degree():
     # Conservatively use original F; remove ALL common factors to ensure coprimeness.
     assert sp.gcd(re,F).total_degree()==0
     sumbe+=re.total_degree()*F.total_degree()
     individual.append((t,l,re.total_degree(),F.total_degree()))
 return identities,curves,sumbe,individual
ids,cs,isoln,terms=count4()
print('generic',len(ids),'curves',len(cs),'max',max(len(v|ids) for v in cs.values()),'sum of residual Bezout',isoln,'entries',len(terms))
deg=[convert(k).total_degree() for k in cs];s=((sum(deg)**2)-sum(d*d for d in deg))//2
print('maxpairs',s,'bound',s+isoln)
from collections import Counter
print(Counter(len(v|ids) for v in cs.values()),Counter(deg))

assert len(ids)==4 and len(cs)==21 and max(len(v|ids) for v in cs.values())==9 and isoln==266796 and s==8971
print("weighted candidate bound",s+isoln//4)
