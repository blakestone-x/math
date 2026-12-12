
from itertools import product,combinations
from collections import Counter,defaultdict
from sympy import QQ,GF,Poly,Symbol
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

modroots={}
rings={p:ring("z",GF(p))[0] for p in [101,103,107,109,113,127,131]}
def reductions(h):
 key=sig(h)
 if key in modroots:return modroots[key]
 R=[]
 for p in rings:
  try:c0=[(j,int(v.numerator)*pow(int(v.denominator),-1,p)%p) for (j,),v in h.items()]
  except ValueError:continue
  for u in range(p):
   powers=[1]
   for j in range(1,80):powers.append(powers[-1]*u%p)
   if sum(c*powers[j] for j,c in c0)%p==0:
    R.append((p,powers))
    if len(R)>=3:break
  if len(R)>=3:break
 modroots[key]=R
 return R
def sieve(h,f,L):
 if f.degree(q)==0:return True
 for p,pow0 in reductions(h):
  S=rings[p];one=S.one
  def plug(P):
   cs=defaultdict(int)
   for (i,j),v0 in P.items():
    c=int(v0.numerator)*pow(int(v0.denominator),-1,p)%p
    cs[i,]=(cs[i,]+c*pow0[j])%p
   return S.from_dict(cs)
  try:
   G=plug(f)
   if G.degree()!=f.degree(q):continue
   G=G.monic()
   for V in L:
    ws=[plug(b) for b in V]
    if not all(ws):continue
    T=one
    for W in ws:T=T.lcm(G.gcd(W))
    G=T
    if G.is_ground:return False
  except ValueError:
   continue
 return True
out=defaultdict(dict);outs={}
screened=Counter()
for hk,(h,pins) in lifts.items():
 for (i,j,k),V in pins.items():
  e=J*D+v[i]-v[j];f=K*D+v[i]-v[k]
  P=2*K*e-K*f;R=2*J*f-K*e
  U=H*v[i]-J*P-K*R
  upper=[v[i]+(a+1)*(v[k]-v[j])-w for w in v]
  allowed=[l for l in range(8) if (i,j,k,l)<=(l,k,j,i)]
  for f,L1 in V:
   if not sieve(h,f,L1):
    screened['rejected']+=1;continue
   screened['exact']+=1
   for g in solve(h,f,L1):
    _,S,pl=field_at(h)
    if not pl(U).rem(g):continue
    if all(not pl(v[jj]-D).rem(g) for jj in [i,j,k]):continue
    selected=[l for l in allowed if not pl(upper[l]).rem(g)]
    assert len(selected)==1
    l=selected[0];key=(hk,sigA(g))
    out[key][(i,j,k)]=None
    out[key][(l,k,j)]=None
    outs[key]=(h,g)
 if sum(screened.values())%60==0:print('lifting',dict(screened),len(out),flush=True)
print('ALL FIBERS',len(out),Counter(map(len,out.values())),'sieve',screened,flush=True)
def data(i,j,k):
 h0=J*D+v[i]-v[j];h1=K*D+v[i]-v[k]
 P=2*K*h0-K*h1;R=2*J*h1-K*h0
 U=H*v[i]-J*P-K*R
 return P,R,U
cap=1;top=[]
for key,pins in out.items():
 h,g=outs[key];K0,S,pl=field_at(h)
 old0=[pl(w).rem(g) for w in v]
 M=pl(H*H*D).rem(g)
 assert M
 labels=list(pins)
 Z0={x:pl(P).rem(g) for x,(P,R,U) in [(t,data(*t)) for t in labels]}
 Z1={x:pl(R).rem(g) for x,(P,R,U) in [(t,data(*t)) for t in labels]}
 center=any(not pl(vv-D).rem(g) for vv in v)
 E0=[set() for t in labels+([None] if center else [])]
 for i,j in combinations(range(len(labels)),2):
  dx,dy=Z0[labels[i]]-Z0[labels[j]], Z1[labels[i]]-Z1[labels[j]]
  d=(pl(J)*dx*dx+pl(K)*dy*dy+pl(K)*dx*dy).rem(g)
  if d and any(not (d-M*ss).rem(g) for ss in old0):E0[i].add(j);E0[j].add(i)
 if center:
  for i,t in enumerate(labels):
   U=data(*t)[2]
   if any(not pl(H*D+U-H*d).rem(g) for d in v):
    E0[i].add(len(labels));E0[-1].add(i)
 def clique(L,k):
  if k==0:return True
  for j,i in enumerate(L):
   if len(L)-j<k:break
   if clique([t for t in L[j+1:] if t in E0[i]],k-1):return True
  return False
 size=max(k for k in range(1,len(E0)+1) if clique(list(range(len(E0))),k))
 if size>cap:cap=size;top=[]
 if size==cap:top.append((h.as_expr(),g.as_expr(),labels,center))

assert len(lifts)==589 and len(out)==259
assert Counter(map(len,out.values()))=={1:257,2:2}
assert screened=={'rejected':1215,'exact':470}
assert cap==2 and len(top)==12 and all(center and len(labels)==1 for h,g,labels,center in top)
print('PAIR FEASIBILITY CAP',cap,'all cap-two fibers use the center',flush=True)
# Sharp witness in the universal-rank-two locus.
h=x*x-x/2-QQ(11,4)
K0,S,pl=field_at(h);z,=S.gens
g=z-QQ(1,2)
i,j,k=6,0,0
e=J*D+v[i]-v[j];f=K*D+v[i]-v[k];P=2*K*e-K*f;R=2*J*f-K*e
G=e*P+f*R-2*H*D*v[i];U=H*v[i]-J*P-K*R
assert not pl(G).rem(g) and all(pl(w).rem(g) for w in bad+[U])
L=[[v[i]+(a+1)*(v[k]-v[j])-d for d in v]]
L += [[H*D*(v[i]+r-d)-P*s-R*t for d in v] for r,s,t in P_LOW]
assert [[j for j,z in enumerate(W) if not pl(z).rem(g)] for W in L]==[[6],[4],[4]]
assert [j for j,d in enumerate(v) if not pl(d-D).rem(g)]==[4]
assert [j for j,d in enumerate(v) if not pl(d-4*D).rem(g)]==[]
assert [j for j,d in enumerate(v) if not pl(H*D+U-H*d).rem(g)]==[3]
print('Sharp universal-rank-two witness checked.',flush=True)

