
from itertools import product,combinations
from collections import Counter,defaultdict
from sympy import QQ,Poly,Symbol
from sympy.polys.rings import ring,PolyElement
F,q,a=ring('q,a',QQ);E,x=ring('x',QQ);O=F.one
D0=1+q*q-a*q
D=D0*D0
b=2*D0+a*a-4
c=a*D0+q*(a*a-4)
T=[a*D,(a*a-2)*D,(a*a*a-3*a)*D,(a*b-c)*D0,b*D0,c*D0,(a*c-b)*D0,b*c-a*D]
v=[2*D-t for t in T]
J=2-a
K=4-a*a
H=K*J*J
bad=[D,H]+v+[d-e for d,e in combinations(v,2)]
assert len({tuple(sorted(g.items())) for g in v})==8
# remaining lower anchors {1,t} against {u,tu,t^2u}
trip_low=[[v[3],v[4],v[5]],[v[6],v[5],v[4]]]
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

a_forbidden=E.one
for w in bad:
 by=defaultdict(dict)
 for (i,j),c0 in w.items():by[i][j,]=c0
 C0=E.zero
 for d0 in by.values():C0=C0.gcd(E.from_dict(d0))
 if C0 and not C0.is_ground:a_forbidden=a_forbidden.lcm(C0.sqf_part().monic())
p_cache={}
def phys(h):
 key=sig(h)
 if key not in p_cache:
  f=Poly.from_dict(dict(h),rr,domain=QQ)
  p_cache[key]=bool(a_forbidden.rem(h) and f.eval(-2)!=0 and f.eval(2)!=0 and f.count_roots(-2,2)>0)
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
for i,j,k in product(range(8),repeat=3):
 h0=J*D+v[i]-v[j];h1=K*D+v[i]-v[k]
 P=2*K*h0-K*h1
 R=2*J*h1-K*h0
 G=h0*P+h1*R-2*H*D*v[i]
 U=H*v[i]-J*P-K*R
 if not U:counts['formal_unit']+=1;continue
 upper=[v[i]+(a+1)*(v[k]-v[j])-w for w in v]
 allowed=[l for l in range(8) if (i,j,k,l)<=(l,k,j,i)]
 if not allowed:counts['reflected_empty']+=1;continue
 L=[[upper[l] for l in allowed]]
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
   key=sig(h)
   lifts.setdefault(key,(h,{}))[1].setdefault((i,j,k),[]).append((f,L1))
 counts['pins']+=1

 if j==7 and k==7:print('ROW',i,'curves',len(curves),'projected factors',len(lifts),Counter(len(P) for h,P in lifts.values()),'rescache',len(res_cache),flush=True)
print('CURVES',[(f.as_expr(),P) for f,P in curves.values()],flush=True)
assert all(len(ids)==1 and all(i==j==k and not (v[i]-D).rem(f) for i,j,k in ids) for f,ids in curves.values())
C=Counter(len(P) for h,P in lifts.values())
print('PROJECTION',len(lifts),dict(C),'counts',counts,flush=True)
lo=max(2*c+1 for c in C if c<=4)
print('All low-support a fibers cap',lo,flush=True)
out=defaultdict(set)
for hk,(h,pins) in lifts.items():
 if len(pins)<=4:continue
 for (i,j,k),V in pins.items():
  e=J*D+v[i]-v[j];f=K*D+v[i]-v[k]
  P=2*K*e-K*f;R=2*J*f-K*e
  U=H*v[i]-J*P-K*R
  upper=[v[i]+(a+1)*(v[k]-v[j])-w for w in v]
  allowed=[l for l in range(8) if (i,j,k,l)<=(l,k,j,i)]
  for f,L1 in V:
   for g in solve(h,f,L1):
    _,S,pl=field_at(h)
    if not pl(U).rem(g):continue
    if all(not pl(v[jj]-D).rem(g) for jj in [i,j,k]):continue
    selected=[l for l in allowed if not pl(upper[l]).rem(g)]
    assert len(selected)==1
    l=selected[0];key=(hk,sigA(g))
    out[key].update([(i,j,k),(l,k,j)])
 print('HIGH',h.as_expr(),len(pins),len(out),flush=True)
up=max((len(p)+1 for p in out.values()),default=1)
print('HIGH FIBERS',len(out),Counter(map(len,out.values())),'unconditional cap',max(lo,up),flush=True)
assert len(lifts)==589 and sum(1 for h,P in lifts.values() if len(P)>4)==47
assert len(out)==21 and Counter(map(len,out.values()))=={1:19,2:2}
assert (lo,up,max(lo,up))==(9,3,9)
