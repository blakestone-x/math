
from itertools import product,combinations
from collections import defaultdict,Counter
from sympy import QQ
from sympy.polys.rings import ring

F,s,r=ring('s,r',QQ);O=F.one  # r=C/A and s=D/B
E,x=ring('x',QQ)
M=r*r-s*s;A=1-s*s;B=r*r-1
v=[4*M,4*A,4*B,4*s*s*B]+[2*M+2*i*(r*A+j*s*B) for i,j in product([-1,1],repeat=2)]
assert len(set(tuple(sorted(d.items())) for d in v))==8
bad=[M,A,B,r,s]+v+[a-b for a,b in combinations(v,2)]
def sgncoeff(f):return all(c>0 for c in f.values()) or all(c<0 for c in f.values())
def sig(p):return tuple(sorted(p.items()))
def td(p):return max((sum(q) for q in p),default=0)
def factors(f):return [g.monic() for g,n in f.factor_list()[1]]
pals={}
def allow(f):
 key=sig(f)
 if key not in pals:
  pals[key]=not sgncoeff(f) and all(g.rem(f) for g in bad)
 return pals[key]


from sympy import Poly, Symbol, oo
from sympy.polys.rings import PolyElement
rr=Symbol('r')
rescache={};families={}
def res(f,g):
 K=tuple(sorted([sig(f),sig(g)]))
 if K in rescache:return rescache[K]
 h=f.resultant(g)
 if not isinstance(h,PolyElement):
  h=E(h)
 else:
  h=E.from_dict({(e[0],):c for e,c in h.items()})
 assert h
 n=min(j for j, in h);h=h.quo(x**n);h=h.sqf_part().monic()
 rescache[K]=h
 return h
def keyP(h):return tuple(sorted((e,tuple(c.to_list())) for e,c in h.items()))
fac_cache={}
def aff(f):
 assert f
 f=f.monic();zt=sig(f)
 if zt not in fac_cache:fac_cache[zt]=[g for g in factors(f) if allow(g)]
 return fac_cache[zt]
curves={};totals=defaultdict(set);WF={};counts=Counter();lengths=Counter();rcache={}
def physical_r(f):
 key=sig(f)
 if key not in rcache:
  p=Poly.from_dict(dict(f),rr,domain=QQ)
  rcache[key]=p.eval(1)!=0 and p.eval(0)!=0 and p.count_roots(0,oo)>0
 return rcache[key]
def field_at(h):
 key=sig(h)
 if key not in families:
  K=QQ.algebraic_field((Poly.from_dict(dict(h),rr,domain=QQ),rr));t=K.unit
  S,z=ring('z',K)
  tr=[K.one]
  for j in range(1,64):tr.append(tr[-1]*t)
  def plug(P):
   A={}
   for (i,j),c in P.items():A[i,]=A.get((i,),K.zero)+c*tr[j]
   return S.from_dict(A)
  families[key]=K,S,plug
 return families[key]
def solve_fiber(h,f,guards):
 K,S,plug=field_at(h);S1=S.one
 g0=plug(f)
 if g0 and g0.is_ground:return []
 if g0:g0=g0.sqf_part().monic()
 for V in guards:
  L=[plug(v) for v in V]
  if not all(L):continue
  if not g0:
   g0=S1
   for p in L:g0=g0.lcm(p.sqf_part().monic())
  else:
   R=S1
   for p in L:R=R.lcm(g0.gcd(p))
   g0=R
  if g0.is_ground:return []
 assert g0
 return [a.monic() for a,n in g0.factor_list()[1] if all(plug(w).rem(a) for w in bad)]
for i,j,k in product(range(8),repeat=3):

 P=v[j]-v[i];R=v[k]-v[i]
 U=B*P*P+A*R*R-16*M*A*B
 if not(P or R) or not U:counts['center_or_unit']+=1;continue
 G=8*A*B*(2*M-v[j]-v[k])+B*P*P+A*R*R
 W=v[j]+v[k]-r*P
 L=[
  [v[j]+v[k]-v[i]-d for d in v],
  [W+s*R-2*d for d in v],
  [W-s*R-2*d for d in v]]
 guards=None
 for V in L:
  if not any(not w for w in V):
   if guards is None or sum(td(w) for w in V)<sum(td(w) for w in guards):guards=V
 if G:
  fs=factors(G)
 else:
  assert guards is not None,(i,j,k)
  fs=list({sig(f):f for h in guards for f in factors(h)}.values())
 for f in fs:
  if not allow(f) or not U.rem(f):continue
  L1=[V for V in L if all(x.rem(f) for x in V)]
  key=sig(f)
  lengths[td(f)]+=1
  if not L1:
   oldf,ids=curves.setdefault(key,[f,set()]);ids.add((i,j,k));continue
  L1=sorted(L1,key=lambda V:sum(td(w) for w in V))
  if f.degree(s)==0:
   G0=E.from_dict({(j,):c for (i,j),c in f.items()})
   hs=[G0.monic()] if physical_r(G0) else []
  else:
   hset={}
   for V in [L1[0]]:
    for w in V:
     for g in aff(w):
      R0=res(f,g)
      if R0.is_ground:continue
      for h,n in R0.factor_list()[1]:
       h=h.monic()
       if physical_r(h):hset[sig(h)]=h
   hs=list(hset.values())
  for h in hs:
   for g in solve_fiber(h,f,L1):
    K,S,pg=field_at(h)
    if not pg(U).rem(g):continue
    if ((S.gens[0]-1).rem(g)==S.zero or S.gens[0].rem(g)==S.zero):continue
    tg=(sig(h),keyP(g))
    totals[tg].add((i,j,k))
    WF.setdefault(tg,(h,g))
    counts['r_factor_hits']+=1
 counts['triples']+=1


 if k==7 and j==7:
  print('pin row',i,'continuous curves',len(curves),'finite fibers',len(totals),flush=True)
assert len(curves)==1
f,ids=next(iter(curves.values()))
assert f==s-2 and ids=={(5,6,5)}
hist=Counter(map(len,totals.values()))
assert hist=={1:152,2:8}
assert counts['triples']==499 and counts['center_or_unit']==13 and counts['r_factor_hits']==168

double=set()
for key,ids0 in totals.items():
 if len(ids0)!=2:continue
 h,g=WF[key];K,S,pg=field_at(h)
 assert g.degree()==1
 sg=(-g.get((0,),K.zero)).to_list()
 assert len(sg)==1
 s0=sg[0];double.add((sig(h),s0))
 ph=Poly.from_dict(dict(h),rr,domain=QQ)
 if s0<0:continue
 if s0>1 and not ph.count_roots(0,1):continue
 if s0<1 and not ph.count_roots(1,oo):continue
 assert s0!=2
 assert all(pg(d-M).rem(g) for d in v)
expected=set()
for a0,h in [(QQ(4,3),x-QQ(4,3)),(QQ(2),x*x-2),(QQ(7,4),x-QQ(7,4)),(QQ(2),x-2)]:
 t0=QQ(2) if a0==QQ(4,3) else (QQ(4,7) if h==x-2 else QQ(1,2))
 for c0 in [t0,-t0]:expected.add((sig(h),c0))
assert double==expected
print('eight double fibers; none of the physical ones admits an extra center or curve point')
from sympy import Poly, Symbol
xx=Symbol('r')
def oncurve(f):
 return E.from_dict({(j,):c for (j,),c in f.evaluate(s,2).items()})
centers={}
for d in v:
 P0=oncurve(d-M)
 for h,n in P0.factor_list()[1]:
  pp=Poly.from_dict(dict(h),xx,domain=QQ)
  if pp.eval(0) and pp.eval(1) and pp.count_roots(0,1):
   centers[sig(h.monic())]=h.monic()
def test_center(h):
 def g(f):return oncurve(f).rem(h)
 if not all(g(d) for d in bad):return None
 hits=[]
 for i,j,k in product(range(8),repeat=3):
 
  P=v[j]-v[i];R=v[k]-v[i]
  U=B*P*P+A*R*R-16*M*A*B
  if not(P or R) or not U:continue
  G=8*A*B*(2*M-v[j]-v[k])+B*P*P+A*R*R
  W=v[j]+v[k]-r*P
  L=[
   [v[j]+v[k]-v[i]-d for d in v],
   [W+s*R-2*d for d in v],
   [W-s*R-2*d for d in v]]
 
  if g(G) or not g(U):continue
  if not(g(P) or g(R)):continue
  if all(any(not g(v1) for v1 in R0) for R0 in L):hits.append((i,j,k))
 return hits
assert set(centers)=={sig(x*x-E.domain(4)/5),sig(x-E.domain(4)/5)}
assert all(test_center(h)==[(5,6,5)] for h in centers.values())
print('center on continuous curve:',len(centers),'admissible positive r factors')
print('UNIVERSAL OFF-CIRCLE CAP 2 (sharp witness in notes)')
