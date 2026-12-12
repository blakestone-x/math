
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
totals=defaultdict(set);curves={};counts=Counter();facts={}
for i,j,k in product(range(8),repeat=3):
 h0=J*D+v[i]-v[j];h1=K*D+v[i]-v[k]
 P=2*K*h0-K*h1
 R=2*J*h1-K*h0
 G=h0*P+h1*R-2*H*D*v[i]
 U=H*v[i]-J*P-K*R
 if not U:counts['formal_unit']+=1;continue
 L=[[v[i]+(a+1)*(v[k]-v[j])-w for w in v]]
 L += [[H*D*(v[i]+r-w)-P*s-R*t for w in v] for r,s,t in P_LOW]
 if G:fs=aff(G)
 else:
  nonid=[V for V in L if all(V)]
  assert nonid
  g0=min(nonid,key=lambda V:sum(td(g) for g in V))
  fs=list({sig(f):f for w in g0 for f in aff(w)}.values())
 for f in fs:
  if not U.rem(f):continue
  L1=[V for V in L if all(g.rem(f) for g in V)]
  if not L1:
   curves.setdefault(sig(f),(f,set()))[1].add((i,j,k))
   continue
  L1.sort(key=lambda V:sum(td(g) for g in V))
  for h in projection(f,L1[0]):
   for g in solve(h,f,L1):
    _,S,pl=field_at(h)
    if not pl(U).rem(g):continue
    if all(not pl(v[jj]-D).rem(g) for jj in [i,j,k]):continue
    ukey=(sig(h),sigA(g))
    totals[ukey].add((i,j,k))
    facts[ukey]=(h,g)
 counts['pins']+=1
 if j==7 and k==7:print('ROW',i,'curves',len(curves),'fibers',len(totals),Counter(map(len,totals.values())),'res_cache',len(res_cache),'fields',len(fields),flush=True)

assert len(curves)==8
for f,ids in curves.values():
 assert len(ids)==1
 i,j,k=next(iter(ids))
 assert i==j==k and not (v[i]-D).rem(f)
assert set(next(iter(ids))[0] for f,ids in curves.values())==set(range(8))
assert len(totals)==19 and Counter(map(len,totals.values()))=={1:19}
assert counts=={'pins':504,'formal_unit':8}
print('Eight continuous center curves; 19 finite noncentral fibers, each supporting a single pin.')
print('At most two off-circle points.')
S,z=ring('z',QQ)
def pl(p):
 return S.from_dict({(i,):v for (i,),v in p.evaluate(a,1).items()})

f=z*z+2*z-1
i,j,k=7,0,5
h0=J*D+v[i]-v[j];h1=K*D+v[i]-v[k]
P=2*K*h0-K*h1;R=2*J*h1-K*h0
G=h0*P+h1*R-2*H*D*v[i];U=H*v[i]-J*P-K*R
L=[[v[i]+(a+1)*(v[k]-v[j])-v0 for v0 in v]] 
L += [[H*D*(v[i]+r-v0)-P*s-R*t for v0 in v] for r,s,t in P_LOW]
assert not pl(G).rem(f) and all(pl(w).rem(f) for w in bad+[U])

assert [[j for j,h in enumerate(row) if not pl(h).rem(f)] for row in L]==[[3],[3],[5]]
assert [j for j,d in enumerate(v) if not pl(H*D+U-H*d).rem(f)]==[6]
assert not pl(v[0]-D).rem(f)
print('Sharp witness: a=1, q=sqrt(2)-1, pin (7,0,5), and center.')
