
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
for i,j,k in product(range(8),repeat=3):
 P,R,G,unit,L=data(i,j,k)
 if not(P or R) or not unit:
  counts['formal_center_or_unit']+=1;continue
 if G:fs=aff(G)
 else:
  nonid=[V for V in L if all(V)]
  assert nonid
  g0=min(nonid,key=lambda V:sum(td(g) for g in V))
  fs=list({sig(f):f for w in g0 for f in aff(w)}.values())
 for f in fs:
  if not unit.rem(f):continue
  L1=[V for V in L if all(g.rem(f) for g in V)]
  if not L1:
   curves.setdefault(sig(f),(f,set()))[1].add((i,j,k));continue
  L1.sort(key=lambda V:sum(td(g) for g in V))
  for h in projection(f,L1[0]):
   key=sig(h)
   lifts.setdefault(key,(h,{}))[1].setdefault((i,j,k),[]).append((f,L1))
 counts['pins']+=1
 if j==7 and k==7:print('ROW',i,'curves',len(curves),'projections',len(lifts),Counter(len(P) for h,P in lifts.values()),'rescache',len(res_cache),flush=True)
print('CURVES',[(f.as_expr(),P) for f,P in curves.values()],flush=True)
C0=Counter(len(P) for h,P in lifts.values())
print('PROJECTED',len(lifts),dict(C0),'counts',counts,flush=True)
assert not curves
lo=max(min(9,c)+1 for c in C0 if c<=9)
out=defaultdict(set);facts={}
for hk,(h,pins) in lifts.items():
 if len(pins)<=9:continue
 for ids,V in pins.items():
  P,R,G,unit,L=data(*ids)
  for f,L1 in V:
   for g in solve(h,f,L1):
    K0,S,pl=field_at(h)
    if not pl(unit).rem(g):continue
    key=(hk,sigA(g))
    out[key].add(ids);facts[key]=(h,g)
 print('HIGH',h.as_expr(),len(pins),len(out),flush=True)
up=max((len(V)+1 for V in out.values()),default=1)
print('HIGH FIBERS',len(out),Counter(map(len,out.values())),'offcircle bound',max(lo,up),flush=True)
assert len(lifts)==2155 and sum(1 for h,P in lifts.values() if len(P)>9)==23
assert len(out)==1 and Counter(map(len,out.values()))=={1:1}
assert (lo,up,max(lo,up))==(10,2,10)
assert counts=={'pins':500,'formal_center_or_unit':12}
