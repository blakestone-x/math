from verify_six_event_multi_projection import EV,PG,NS,P0,P,clique
from collections import defaultdict,Counter
from verify_six_guard_curves import R,C,B,nofull,orig
from sympy.polys.rings import ring
from sympy import QQ,Symbol,Poly
from functools import lru_cache
from sys import argv
import json
x=Symbol('u')
N0={I:(S[2],T[2]) for I,S,T in nofull if not any(S[:2]+T[:2])}
N1={I:(S if any(S[:2]) else T) for I,S,T in nofull if any(S[:2]+T[:2])}
U=dict((tuple(k),D) for k,D in json.load(open('six_single_event_u_keep.json')))
O=defaultdict(set);G=defaultdict(set)
for j in range(4):
 e=json.load(open(f'isolated_six_{j}.json'))
 for k,s in e['old']:
  if tuple(k) in U:O[tuple(k)].update(tuple(I) for I in s if P(tuple(I)))
 for k,s in e['pairs']:
  if tuple(k) in U:G[tuple(k)].update((i,j) for i,j in s if i in P0 and j in P0)
 
def refine(k):
 rational=len(k)==2
 if rational:K=QQ;lv=-QQ.convert(k[0])/k[1]
 else:K=QQ.algebraic_field((Poly.from_list(k[::-1],x),x));lv=K.unit
 RV,V=ring('v',K)
 @lru_cache(None)
 def ev(key):
  A={}
  for (i,j),c in key:A[(j,)]=A.get((j,),K.zero)+K.convert(c)*(lv**i)
  return RV.from_dict({e:c for e,c in A.items() if c})
 def val(P):return ev(tuple(sorted(P.items())))
 C0=list(map(val,C))
 
 def split(parts,p,labels):
  p=p.sqf_part().monic();new=[]
  for h,L in parts:
   d=p.gcd(h)
   if d.is_ground:new.append((h,L));continue
   q=h.quo(d)
   if not q.is_ground:new.append((q,L))
   new.append((d,L|labels));p=p.quo(d)
  if not p.is_ground:new.append((p,labels))
  return new
 active={}
 @lru_cache(None)
 def residue(P0,Q0):
  P=R.from_dict(dict(P0));Q=R.from_dict(dict(Q0));g=P.gcd(Q)
  p0=val(P.quo(g));q0=val(Q.quo(g));assert p0 or q0
  return p0.gcd(q0)
 from verify_six_guard_curves import norm,fkey
 def append(P,Q,tag):
  z=[fkey(norm(P)),fkey(norm(Q))]
  v=residue(*sorted(z))
  if not v.is_ground:
   v=v.sqf_part().monic()
   active.setdefault(tuple(sorted(v.items())),set()).add(tag)
 for I in O[k]:append(*N0[I],('old',I))
 for i,j in G[k]:
  _,D,X,Y=orig[i];a,b,c,d=orig[j][0]
  def subst(T):return T[0]*X+T[1]*Y+T[2]*D
  append(subst(B[2,a,b,c]),subst(B[3,a,b,d]),('pair',(i,j)))
 active=[(RV.from_dict(dict(G)),M) for G,M in active.items()]
 summary=Counter();result=[]
 for i in U[k]:
  f=ev(tuple(((a,b),c) for a,b,c in EV[i]))
  if f and f.is_ground:continue
  Z0=NS[i];EE=PG[i];L={i}
  blocks=[]
  for g,labels in active:
   L0={label for label in labels if (label[0]=='old' and label[1] not in Z0) or (label[0]=='pair' and label[1] not in EE)}
   if not L0:continue
   q=g.gcd(f)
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
c=0;st=Counter();surv=[]
for i,k in enumerate(sorted(U)):
 if i%shards!=mode:continue
 r,s=refine(k);c+=1;st.update(s)
 if r:surv.append((k,r));print('SURV',k,r,flush=True)
 if c%5==0:print(mode,c,len(surv),st,flush=True)
assert c==[29,29,28,28][mode] and not surv
print('FINAL',mode,c,len(surv),st,flush=True)
with open(f'six_single_fast_{mode}.json','w') as f:json.dump(surv,f)
