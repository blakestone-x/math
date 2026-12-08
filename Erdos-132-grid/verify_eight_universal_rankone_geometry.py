"""Fixed-three-pin projection for the two positive-universal-rank angular families."""
from itertools import product,combinations
from collections import Counter,defaultdict
from sympy import QQ,Poly,Symbol,resultant
from sympy.polys.rings import ring
u=Symbol('u')
def run(family,parameter):
 K=QQ if family=='AP' else QQ.algebraic_field((Poly(u*u+u+1,u),u))
 F,z=ring('z',K);O=F.one
 if family=='AP':
  B=sorted(set(range(parameter[0]))-set(parameter[1]))
  W=lambda j:K.one
  L=max(B)
  diff=sorted({j-i for i,j in combinations(B,2)})
  D=[2*z**L-z**(L+j)-z**(L-j) for j in diff]
  points=[(j,0) for j in B]
 else:
  W=lambda j:K.unit**(j%3)
  L=3
  D=[3*z**L]+[2*z**L-W(j)*z**(L+a)-W(-j)*z**(L-a) for a in [1,2] for j in range(3)]
  D+=[2*z**L-W(parameter)*z**(L+3)-W(-parameter)*O]
  points=[(1,j) for j in range(3)]+[(2,j) for j in range(3)]+[(0,0),(3,parameter)]
 assert len(D)==len(points)==8
 Z=z**L
 anchors=[(W(j)*z**(L+a),W(-j)*z**(L-a)) for a,j in points]
 (p0,p0b),(p1,p1b),(p2,p2b),*rest=anchors
 A1,B1=p1b-p0b,p1-p0
 A2,B2=p2b-p0b,p2-p0
 Q=A1*B2-A2*B1;Q2=Q*Q
 DD=[d*Q2 for d in D];assert Q
 def norm(g):
  if not g:return g
  if g.is_ground:return O
  while (0,) not in g:g=g.quo(z)
  return g.sqf_part().monic()
 def meet(g,Rs):
  if g==O:return g
  if not g:
   if any(not r for r in Rs):return g
   p=O
   for r in Rs:p*=r
   return norm(p)
  p=O
  for r in Rs:
   p=p.lcm(g.gcd(r))
   if p==g:return g
  return p
 fcts={};rows=Counter();idc=0
 for i,j,l in product(range(8),repeat=3):
  e,f=D[i]-D[j],D[i]-D[l]
  P=e*B2-f*B1;R=A1*f-A2*e;PR=P*R
  unit=PR-Q2
  if not P and not R:continue
  if not unit:continue
  BASE=Z*(Q2+PR)
  G=norm(BASE-Q*(P*p0b+R*p0)-DD[i])
  for a,b in rest:
   L0=BASE-Q*(P*b+R*a)
   G=meet(G,[L0-d for d in DD])
   if G and G.is_ground:break
  if not G:
   idc+=1
   continue
  G=G.quo(G.gcd(Q*unit))
  for h,n in G.factor_list()[1]:
   h=h.monic();key=tuple(sorted(h.items()));fcts[key]=h;rows[h.degree()]+=1
 print(family,parameter,'field factors',len(fcts),Counter(g.degree() for g in fcts.values()),'profiles',rows,'ident',idc,flush=True)
 zz,ss=Symbol('z'),Symbol('s')
 fac=set()
 for h in fcts.values():
  if family=='AP':
   expr=Poly.from_dict(dict(h),zz,domain=QQ)
  else:
   ex=sum(sum(a*u**i for i,a in enumerate(reversed(c.to_list())))*zz**j for (j,),c in h.items())
   expr=Poly(resultant(u*u+u+1,ex,u),zz,domain=QQ)
  fac.update(p.monic() for p,n in expr.factor_list()[1])

 assert not idc
 if family=='AP':
  assert len(fac)==1 and next(iter(fac)).degree()==2 and all(p.is_cyclotomic for p in fac)
 else:
  assert len(fac)==4 and Counter(h.degree() for h in fcts.values())=={1:3,2:3}
  assert all(p.is_cyclotomic and not Poly(zz**12-1,zz,domain=QQ).rem(p) for p in fac)
 print('All parameter roots have cyclic order too small for 17 angular differences.',flush=True)
 
for B in [(9,(j,)) for j in range(1,5)]+[(10,(1,8))]:
 run('AP',B)
for e in [0,1]: # e=2 is the conjugate of e=1, with t replaced by its inverse
 run('triangle',e)
