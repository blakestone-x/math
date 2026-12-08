
from itertools import product,combinations
from collections import Counter,defaultdict
from sympy import QQ,GF,Poly,Symbol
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

def factor_set(G):
 if not G or G.is_ground:return {}
 return {sig(h.monic()):h.monic() for h,j in G.factor_list()[1]}
def pair_eq(P,R,P1,R1,d):
 return V0*(P-P1)**2+U0*(R-R1)**2-16*U0*V0*M*d
CENT=[4*U0*d-M*W for d in v]
def cap_graph(g,ids,pl,keep_data=False):
 labels=sorted(ids)
 center=any(not pl(x).rem(g) for x in CENT)
 p0=[data(*ids)[:2] for ids in labels]
 dst=[set() for i in labels+([None] if center else [])]
 for i,j in combinations(range(len(labels)),2):
  P,R=p0[i];S,T=p0[j]
  if any(not pl(pair_eq(P,R,S,T,d)).rem(g) for d in v):dst[i].add(j);dst[j].add(i)
 if center:
  i=len(labels)
  for j,(P,R) in enumerate(p0):
   if any(not pl(pair_eq(P,R,F.zero,F.zero,d)).rem(g) for d in v):dst[j].add(i);dst[i].add(j)
 def clique(L,k):
  if not k:return []
  for jj,i in enumerate(L):
   if len(L)-jj<k:return None
   w=clique([j for j in L[jj+1:] if j in dst[i]],k-1)
   if w is not None:return [i]+w
  return None
 for k in range(len(dst),0,-1):
  R=clique(list(range(len(dst))),k)
  if R is not None:return k,[labels[i] if i<len(labels) else None for i in R]
 return 0,[]
rings={p:ring('s',GF(p))[0] for p in [101,103,107,109,113,127,131,137,139,149,151]}
def roots_mod(h,p):
 try:L=[(d,int(c.numerator)*pow(int(c.denominator),-1,p)%p) for (d,),c in h.items()]
 except ValueError:return []
 return [r for r in range(p) if not sum(c*pow(r,d,p) for d,c in L)%p]
def residue_chart(p,r):
 pw=[1]
 for _ in range(1,80):pw.append(pw[-1]*r%p)
 S=rings[p]
 cache={}
 def pl(P):
  k=sig(P)
  if k not in cache:
   v=defaultdict(int)
   for (i,j),c in P.items():
    val=int(c.numerator)*pow(int(c.denominator),-1,p)%p
    v[i,]=(v[i,]+val*pw[j])%p
   cache[k]=S.from_dict(v)
  return cache[k]
 return S,pl
def mod_graph(h,records,p,r0):
 S,pl=residue_chart(p,r0);one=S.one
 rows=defaultdict(set);fs={}
 for ids,L in records.items():
  for f,Gs in L:
   use=Gs
   if f.degree(q)==0:
    # This branch is at a zero of the r-only f. Take a guard with
    # no possible constant solution over Q[r]/h as integrality pin.
    choose=[]
    try:
     for W in Gs:
      V=[w for w in W if w.degree(q)>0]
      if V and all(pl(w).degree()==w.degree(q) and not pl(w).is_ground for w in V):
       if not any(w.degree(q)==0 and not E.from_dict({(j,):c for (i,j),c in w.items()}).rem(h) for w in W):
        choose=V;break
     if not choose:return None
     U=one
     for w in choose:U=U.lcm(pl(w).monic())
    except ValueError:return None
   else:
    try:U=pl(f)
    except ValueError:return None
    if U.degree()!=f.degree(q):return None
    U=U.monic()
   try:
    for W in use:
     V=[pl(w) for w in W]
     if not all(V):continue
     Q0=one
     for v0 in V:Q0=Q0.lcm(U.gcd(v0))
     U=Q0
     if U.is_ground:break
   except ValueError:return None
   for k,g in factor_set(U).items():
    rows[k].add(ids);fs[k]=g
 try:
  return max((cap_graph(g,rows[k],pl)[0] for k,g in fs.items()),default=0)
 except ValueError:return None
def modular_cap(h,L,tries=5):
 best=10**9;key=None
 for p in rings:
  for r in roots_mod(h,p):
   u=mod_graph(h,L,p,r)
   if u is None:continue
   tries-=1
   if u<best:best=u;key=(p,r)
   if best<=2 or not tries:return best,key
 return best,key

marks=Counter();defer=[]
for key,(h,pins) in lifts.items():
 if len(pins)<=1:marks['one-profile']+=1;continue
 b,k=modular_cap(h,pins)
 if b<=2:marks['modular-cap']+=1
 else:defer.append((key,h,pins));marks['deferred']+=1
 if sum(marks.values())%200==0:print('MOD',marks,flush=True)
print('MOD FINAL',marks,'need exact',len(defer),flush=True)
cap=2;top=[];allout=Counter()
for key,h,pins in defer:
 out=defaultdict(set);gs={}
 for ids,V in pins.items():
  P,R,G,unit,L=data(*ids)
  for f,L1 in V:
   for g in solve(h,f,L1):
    K0,S,pl=field_at(h)
    if not pl(unit).rem(g):continue
    keyg=sigA(g)
    out[keyg].add(ids);gs[keyg]=g
 for k,g in gs.items():
  K0,S,pl=field_at(h)
  size,witness=cap_graph(g,out[k],pl)
  if size>cap:cap=size;top=[]
  if size==cap:top.append((h.as_expr(),g.as_expr(),witness))
  allout[len(out[k])]+=1
 print('DEFERRED',h.as_expr(),len(pins),len(out),cap,flush=True)

assert len(lifts)==2155 and not curves
assert marks=={'one-profile':1779,'modular-cap':352,'deferred':24}
assert cap==2 and not allout
print('CAP 2: all 24 deferred exact lifts have no noncentral fiber.',flush=True)
# Sharp witness. For r=(7-sqrt(33))/2, s=4-r, the physical t and v are
# t=(-sqrt(33)+i*sqrt(3))/6 and v=t*(1-i*sqrt(3))/2.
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
print('Sharp universal-rank-two two-point witness checked.')

