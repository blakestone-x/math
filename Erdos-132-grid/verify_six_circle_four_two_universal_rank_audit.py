
from itertools import product,combinations
from collections import Counter,defaultdict
from sympy import QQ,Poly,Symbol
from sympy.polys.rings import ring,PolyElement
F,q,a=ring('q,a',QQ);E,x=ring('x',QQ);O=F.one
D=1+q*q-a*q
b=2*D+a*a-4
c=a*D+q*(a*a-4)
T=[a*D,(a*a-2)*D,(a*a*a-3*a)*D,a*b-c,b,c,a*c-b,(a*a-1)*c-a*b]
v=[2*D-t for t in T]
J=2-a
K=4-a*a
H=K*J*J
bad=[D,H]+v+[d-e for d,e in combinations(v,2)]
assert len({tuple(sorted(g.items())) for g in v})==8
# remaining lower anchors {1,t} against {u,tu,t^2u}
trip_low=[[v[4],v[5],v[6]],[v[3],v[4],v[5]]]
P_LOW=[(r,J*D+r-s,K*D+r-t) for r,s,t in trip_low]
rr=Symbol('a')
def td(p):return max((sum(e) for e in p),default=0)
def sig(p):return tuple(sorted(p.items()))
def factors(p):return [f.monic() for f,e in p.factor_list()[1]]
pal={}
def allow(f):
 key=sig(f)
 if key not in pal:pal[key]=all(g.rem(f) for g in bad)
 return pal[key]
fac_cache={}
def aff(f):
 assert f
 f=f.monic();key=sig(f)
 if key not in fac_cache:fac_cache[key]=[g for g in factors(f) if allow(g)]
 return fac_cache[key]
res_cache={}
def resultant(f,g):
 key=tuple(sorted([sig(f),sig(g)]))
 if key in res_cache:return res_cache[key]
 h=f.resultant(g)
 if not isinstance(h,PolyElement):h=E(h)
 else:h=E.from_dict(h)
 assert h
 h=h.sqf_part().monic()
 res_cache[key]=h
 return h
p_cache={}
def phys(h):
 key=sig(h)
 if key not in p_cache:
  f=Poly.from_dict(dict(h),rr,domain=QQ)
  p_cache[key]=f.eval(-2)!=0 and f.eval(2)!=0 and f.count_roots(-2,2)>0
 return p_cache[key]
fields={}
def field_at(h):
 key=sig(h)
 if key not in fields:
  K=QQ.algebraic_field((Poly.from_dict(dict(h),rr,domain=QQ),rr));t=K.unit
  S,z=ring('z',K)
  pw=[K.one]
  for k in range(1,80):pw.append(pw[-1]*t)
  def pl(p):
   L={}
   for (i,j),c in p.items():L[i,]=L.get((i,),K.zero)+c*pw[j]
   return S.from_dict(L)
  fields[key]=K,S,pl
 return fields[key]
def sigA(p):return tuple(sorted((e,tuple(c.to_list())) for e,c in p.items()))
def solve(h,f,L):
 K0,S,pl=field_at(h);one=S.one
 g=pl(f)
 if g and g.is_ground:return []
 if g:g=g.sqf_part().monic()
 for X in L:
  V=[pl(x) for x in X]
  if not all(V):continue
  q=one
  if g:
   for p in V:q=q.lcm(g.gcd(p))
  else:
   for p in V:q=q.lcm(p.sqf_part().monic())
  g=q
  if g.is_ground:return []
 assert g
 return [k.monic() for k,e in g.factor_list()[1] if all(pl(w).rem(k) for w in bad)]
def projection(f,V):
 if f.degree(q)==0:
  h=E.from_dict({(j,):c for (i,j),c in f.items()}).monic()
  return [h] if phys(h) else []
 R={}
 for w in V:
  for g in aff(w):
   for h,e in resultant(f,g).factor_list()[1]:
    h=h.monic()
    if phys(h):R[sig(h)]=h
 return R.values()

h0=x-1;h1=x+QQ(5,3);h2=x**3+x*x-2*x-1;h3=x*x-3
cases=[]
def emit(h,ls):
 K0,S,pl=field_at(h)
 z,=S.gens
 for build,ids in ls:cases.append((h,build(z,K0.unit),ids))
emit(h0,[
 (lambda z,a:z*z-7*z+4,(1,3,0)),
 (lambda z,a:z*z-QQ(5,2)*z-QQ(1,2),(1,5,0)),
 (lambda z,a:z*z-2*z+QQ(1,2),(3,0,7)),
 (lambda z,a:z*z-QQ(7,4)*z+QQ(1,4),(3,0,7)),
 (lambda z,a:z*z-QQ(10,7)*z+QQ(1,7),(3,0,7)),
 (lambda z,a:z*z-4*z+2,(5,3,0)),
 (lambda z,a:z*z-10*z+7,(6,3,0)),
 (lambda z,a:z*z+2*z-1,(7,0,5)),
 (lambda z,a:z*z+5*z-2,(7,0,5)),
 (lambda z,a:z*z-2*z-1,(7,5,0))])
emit(h1,[
 (lambda z,a:z+QQ(1,2),(1,6,5)),(lambda z,a:z+3,(1,7,6)),
 (lambda z,a:z+QQ(1,3),(6,4,3)),(lambda z,a:z+2,(7,5,4))])
emit(h2,[
 (lambda z,a:a*a+a+z-1,(2,6,4)),(lambda z,a:-a*a-a+z+3,(2,7,5)),
 (lambda z,a:a*a+2*a+z+1,(6,5,3)),(lambda z,a:a*a+z-1,(7,6,4))])
emit(h3,[(lambda z,a:z*z+(1-a)*z+1,(2,1,1))])
def audit(cases):
 assert len(cases)==19 and len({(sig(h),sigA(g)) for h,g,ids in cases})==19
 both=[]
 for h,g,(i,j,k) in cases:
  _,S,pl=field_at(h)
  e=J*D+v[i]-v[j];f=K*D+v[i]-v[k]
  P=2*K*e-K*f;R=2*J*f-K*e
  U=H*v[i]-J*P-K*R
  G=e*P+f*R-2*H*D*v[i]
  assert not pl(G).rem(g) and all(pl(w).rem(g) for w in bad+[U])
  L=[[v[i]+(a+1)*(v[k]-v[j])-d for d in v]]
  L += [[H*D*(v[i]+r-d)-P*s-R*t for d in v] for r,s,t in P_LOW]
  assert all(any(not pl(d).rem(g) for d in W) for W in L)
  if any(not pl(d-D).rem(g) for d in v) and any(not pl(H*D+U-H*d).rem(g) for d in v):
   assert h==x-1
   assert [t for t,d in enumerate(v) if not pl(d-4*D).rem(g)]==[2]
   both.append((g.as_expr(),(i,j,k)))
 assert len(both)==4
 print('All center+noncentral cases:',both)
 return both
if '--complete' in __import__('sys').argv:
 from pathlib import Path
 from runpy import run_path
 st=run_path(str(Path(__file__).with_name('verify_six_circle_rank_two_four_two_geometry.py')))
 exact=[]
 for key,ids in st['totals'].items():
  h,g=st['facts'][key]
  _,S0,pl0=st['field_at'](h)
  h1=E.from_dict(dict(h))
  K1,S1,pl1=field_at(h1)
  def into(coef):
   x=K1.zero
   for c in coef.to_list():x=x*K1.unit+c
   return x
  gg=S1.from_dict({e:into(coef) for e,coef in g.items()})
  exact.extend((h1,gg,pin) for pin in ids)
 assert {(sig(h),sigA(g),pin) for h,g,pin in exact}=={(sig(h),sigA(g),pin) for h,g,pin in cases}
audit(cases)
