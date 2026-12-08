# Import the exact projection ledgers and the necessary triangle/cap tests.
# The imported script prints the coarse projection totals and writes the same keep JSON.
from verify_six_event_multi_projection import *
from verify_six_guard_curves import R,C,B,nofull,fkey,norm
from sympy.polys.rings import ring
from sympy import QQ,Symbol,Poly
from functools import lru_cache
from sys import argv

x=Symbol('u')
N0={I:(S[2],T[2]) for I,S,T in nofull if not any(S[:2]+T[:2])}
N1={I:(S if any(S[:2]) else T) for I,S,T in nofull if any(S[:2]+T[:2])}

def refine(k):
 rational=len(k)==2
 if rational:K=QQ;lv=-QQ.convert(k[0])/k[1]
 else:
  K=QQ.algebraic_field((Poly.from_list(k[::-1],x),x));lv=K.unit
 RV,V=ring('v',K)
 @lru_cache(None)
 def ev(key):
  A={}
  for (i,j),c in key:A[(j,)]=A.get((j,),K.zero)+K.convert(c)*(lv**i)
  return RV.from_dict({e:c for e,c in A.items() if c})
 def val(P):return ev(tuple(sorted(P.items())))
 
 # A degree-preserving modular coprimeness test over the u number field.
 # If an exact resultant were zero, its image in Fp would be zero as well.
 from math import isqrt
 branch=None
 for pp in [101,103,107,109,113,127,131,137,139,149,151]:
  assert all(pp%d for d in range(2,isqrt(pp)+1))
  if not k[-1]%pp:continue
  for aa in range(pp):
   t=0
   for c in reversed(k):t=(t*aa+c)%pp
   if t==0:branch=(pp,aa);break
  if branch is not None:break
 @lru_cache(None)
 def mod_pol(data):
  if branch is None:return None
  pp,aa=branch;A=[0]*(int(data[-1][0][0])+1)
  # Keys are ascending exponents. All polynomial coefficients lie in Q(u).
  for (i,),c in data:
   value=0
   for q in ([c] if rational else c.to_list()):
    a=int(q.numerator);b=int(q.denominator)
    if b%pp==0:return None
    value=(value*aa+a*pow(b,-1,pp))%pp
   A[i]=value
  if not A[-1]:return None
  return tuple(A)
 def quick(a,b):
  if not a or not b:return a.gcd(b)
  if a.is_ground or b.is_ground:return RV.one
  x=mod_pol(tuple(sorted(a.items())));y=mod_pol(tuple(sorted(b.items())))
  if x is None or y is None:return a.gcd(b)
  pp,aa=branch;x=list(x);y=list(y)
  while y:
   k=pow(y[-1],-1,pp)
   while len(x)>=len(y):
    d=len(x)-len(y);v=x[-1]*k%pp
    for j,c in enumerate(y):x[d+j]=(x[d+j]-v*c)%pp
    while x and not x[-1]:x.pop()
   x,y=y,x
  return RV.one if len(x)==1 else a.gcd(b)
 C0=list(map(val,C))
 EV0={i:ev(tuple(((a,b),c) for a,b,c in EV[i])) for i in U[k]}
 
 # The finite positive intersections have at least two active event curves.
 # A vertical event, if present, is constant on the u fiber.
 traits=[([],{i for i,p in EV0.items() if not p})]
 def split(parts,p,labels):
  p=p.sqf_part().monic();new=[]
  for h,L in parts:
   d=quick(p,h)
   if d.is_ground:new.append((h,L));continue
   q=h.quo(d)
   if not q.is_ground:new.append((q,L))
   new.append((d,L|labels));p=p.quo(d)
  if not p.is_ground:new.append((p,labels))
  return new
 F=[]; E0={}
 for i,f in EV0.items():
  if not f.is_ground:
   k0=tuple(sorted(f.sqf_part().monic().items()))
   E0.setdefault(k0,set()).add(i)
 for q,L in E0.items():F=split(F,RV.from_dict(dict(q)),L)
 vert=traits[0][1]
 F=[(h,L|vert) for h,L in F if len(L|vert)>=2]
 summary=Counter();result=[]
 active=None
 oldA=set(O.get(k,()));pairA=set(G.get(k,()))
 @lru_cache(None)
 def residue(P0,Q0):
  P=R.from_dict(dict(P0));Q=R.from_dict(dict(Q0));g=P.gcd(Q)
  p0=val(P.quo(g));q0=val(Q.quo(g));assert p0 or q0
  return p0.gcd(q0)
 def collect():
  A={}
  every=set()
  def append(P,Q,tag):
   v=quick(P,Q)
   if not v:every.add(tag);return
   if not v.is_ground:
    v=v.sqf_part().monic()
    A.setdefault(tuple(sorted(v.items())),set()).add(tag)
  for I in oldA:append(*map(val,N0[I]),('old',I))
  @lru_cache(None)
  def inn(i):
   _,d,x,y=orig[i];return tuple(map(val,(d,x,y)))
  @lru_cache(None)
  def row(j,a,b,c):return tuple(map(val,B[j,a,b,c]))
  for i,j in pairA:
   D,X,Y=inn(i);a,b,c,d=orig[j][0]
   def subst(T):return T[0]*X+T[1]*Y+T[2]*D
   append(subst(row(2,a,b,c)),subst(row(3,a,b,d)),('pair',(i,j)))
  return every,[(RV.from_dict(dict(G)),M) for G,M in A.items()]
 for h,L in F:
  Z0=set();EE=set()
  for i in L:Z0.update(NS[i]);EE.update(PG[i])
  upper=Z0|oldA
  c0=sum(all(j<6 for j in q) for q in upper);c1=len(upper)-c0;assert c1%2==0
  if not clique(EE|pairA,7-c0-c1//2):
   summary['event-cap']+=1;continue
  # Remove all real anchor-length coincidences before refining A.
  for jj,a in enumerate(C0):
   for b in C0[:jj]:h=h.quo(quick(h,a-b))
  if h.is_ground:summary['known-coincidence']+=1;continue
  h=h.monic()
  if all(all(a>=0 for a in ([v] if rational else v.to_list())) for v in h.values()):
   summary['nonpositive-v']+=1;continue
  if active is None:active=collect()
  blocks=[(h,active[0]) ]
  for g,labels in active[1]:
   L0={label for label in labels if (label[0]=='old' and label[1] not in Z0) or (label[0]=='pair' and label[1] not in EE)}
   if not L0:continue
   q=quick(g,h)
   if not q.is_ground:blocks=split(blocks,q,L0)
  for h1,M in blocks:
   EE1=EE|{k for t,k in M if t=='pair'}
   YY=Z0|{k for t,k in M if t=='old'}
   c0=sum(all(j<6 for j in q) for q in YY);c1=len(YY)-c0;assert c1%2==0
   if not clique(EE1,7-c0-c1//2):
    summary['point-cap']+=1;continue
   for Q,fm in ([(h1,1)] if h1.degree()==1 else h1.factor_list()[1]):
    if any(not (a-b).rem(Q) for j,a in enumerate(C0) for b in C0[:j]):
     summary['known-coincidence']+=1;continue
    if all(all(a>=0 for a in ([v] if rational else v.to_list())) for v in Q.values()):
     summary['nonpositive-v']+=1;continue
 
    def rr(P):return P.rem(Q)
    def rr0(P):return rr(val(P))
    C1=[rr(f) for f in C0]
    def good(D,X,Y):
     return D and X and Y and rr(X-Y) and all(rr(X-D*r) and rr(Y-D*r) for r in C1)
 
    # Group the values determined by feasible 1-unknown physical (label-neutral) profiles.
    # Each profile occurs with label 6 and label 7; only one can hold per distinct X,Y.
    vals=[]
    for I in YY:
     if 6 not in I:continue
     s,t,g=N1[I];assert s and not t
     d=rr0(s);z=-rr0(g)
     if not d:continue # No positive-u,v original variable coefficient can be zero.
     if not z or any(not rr(z-d*r) for r in C1):continue
     for j,(dv,zv,w) in enumerate(vals):
      if not rr(d*zv-z*dv):vals[j]=(dv,zv,w+1);break
     else:vals.append((d,z,1))
    best=c0+sum(sorted([w for d,z,w in vals],reverse=True)[:2])
 
    # For a fixed palette, count its graph block and the 1-unknown profiles using its two values.
    V=defaultdict(set)
    for i,j in EE1:V[i].add(j);V[j].add(i)
    original=set(V)
    groups=[]
    while V:
     i=next(iter(V));H={i};W=[i]
     while W:
      for j in V.pop(W.pop(),()):
       if j not in H:H.add(j);W.append(j)
     groups.append((min(H),len(H)))
    groups += [(i,1) for i in P0-original]
    for i,w in groups:
     if w+best<7:continue
     _,d0,x0,y0=orig[i];D,X,Y=map(rr0,(d0,x0,y0))
     if not good(D,X,Y):continue
     b=c0+w+sum(v for dv,zv,v in vals if not rr(D*zv-X*dv) or not rr(D*zv-Y*dv))
     best=max(best,b)
    if best<7:summary['quotient-cap']+=1;continue
    result.append((str(Q),best,[sorted(L),len(EE1),len(YY)]))
 return result,summary

mode=int(argv[1]) if len(argv)>1 else 0
shards=int(argv[2]) if len(argv)>2 else 4
start=int(argv[3]) if len(argv)>3 else 0
stop=int(argv[4]) if len(argv)>4 else len(out)
c=0;st=Counter();surv=[]
for i,k in enumerate(sorted(out)):
 if i%shards!=mode or not start<=i//shards<stop:continue
 r,s=refine(k);c+=1;st.update(s)
 if r:surv.append((k,r));print('SURV',k,r,flush=True)
 if c%25==0:print(mode,c,len(surv),st,flush=True)
total=[1057,1057,1056,1056][mode]
assert c==min(stop,total)-min(start,total) and not surv
print('FINAL',mode,start,stop,c,len(surv),st,flush=True)
with open(f'six_event_point_screen_results_{mode}_{start}_{stop}.json','w') as f:json.dump(surv,f)
