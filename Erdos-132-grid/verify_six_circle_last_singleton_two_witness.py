
from itertools import product,combinations
from collections import Counter,defaultdict
from sympy import QQ,Poly,Symbol
from sympy.polys.rings import ring,PolyElement
F,q,a=ring('s,r',QQ);E,x=ring('x',QQ);O=F.one  # a denotes r, q denotes s
M=q*q-a*a;W=M*M
U0=q*q-a;V0=a-a*a
A=2*a-a*a-q*q
C=(1-a)*M+a*A
v=[W,2*(M+A)*M,a*W,2*q*q*(M+A)*M,(M+a*A-q*(M+A))*M,(M+a*A+q*(M+A))*M,
   a*W+2*(M+A)*(C-q*A),W+2*(M+A)*q*(q*A-C)]
bad=[M,U0,V0,a,q]+v+[u-v for u,v in combinations(v,2)]
assert len(set(tuple(sorted(d.items())) for d in v))==8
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
  p_cache[key]=f.eval(0)!=0 and f.eval(1)!=0 and f.count_roots(0,1)>0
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

lifts={};curves={};counts=Counter()
def data(i,j,k):
 P=v[j]+v[k]-2*v[i];R=v[k]-v[j]
 G=16*U0*V0*v[i]*M-V0*(P-2*W)**2-U0*R**2
 unit=V0*P*P+U0*R*R-4*V0*W*W
 L=[
  [2*(v[i]-d)+a*P-q*R for d in v],
  [2*(v[i]-d)+a*P+q*R for d in v],
  [2*M*(v[i]-d)+((1-q)*M+A*(a-q))*P-(A*q-C)*R for d in v]]
 return P,R,G,unit,L

h=x*x-7*x+4
K0,S,pl=field_at(h);z,=S.gens;g=K0.unit+z-4
i,j,k=1,2,5
P,R,G,unit,L=data(i,j,k)
assert not pl(G).rem(g) and all(pl(w).rem(g) for w in bad+[unit])
assert [[j for j,d in enumerate(V) if not pl(d).rem(g)] for V in L]==[[5],[4],[1]]
assert [j for j,d in enumerate(v) if not pl(4*U0*d-M*W).rem(g)]==[4]
assert not any(not pl(U0*d-M*W).rem(g) for d in v)
assert [j for j,d in enumerate(v) if not pl(V0*P*P+U0*R*R-16*U0*V0*M*d).rem(g)]==[1]
assert not pl(P-W).rem(g) and not pl(R*M+2*W*(M+A)).rem(g)
print('Exact two-point witness in universal angular rank two.')
