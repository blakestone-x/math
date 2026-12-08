
from itertools import combinations,product,permutations
from collections import Counter
from math import gcd
types=[
(4,(4,3)),(5,(5,2)),(5,(4,3)),
(5,(1,5,1)),(4,(2,4,1)),
*((3,a) for a in set(permutations((3,3,1)))),*((3,a) for a in set(permutations((3,2,2)))),
(4,(2,3,2)),(3,(1,3,2,1)),
*((2,a) for a in set(permutations((2,2,2,1)))),
*((2,tuple(2 if j in H else 1 for j in range(5))) for H in combinations([1,2,3],2))]
def build():
 out=set()
 for h,k in types:
  L=len(k)-1
  for Fs in product(*(list(combinations(range(h),f)) for f in k)):
   if h==4 and k==(2,3,2) and (any((F[1]-F[0])%4!=2 for F in (Fs[0],Fs[2]))):continue
   B=tuple(sorted((j,e) for j,F in enumerate(Fs) for e in F))
   rep=min(tuple(sorted((L-j if rev else j,(eps*e+a+b*j)%h) for j,e in B)) for rev,eps,a,b in product(range(2),[-1,1],range(h),range(h)))
   out.add((h,rep))
 for span in range(6,11):
  for H in combinations(range(1,span),5):
   B=(0,)+H+(span,)
   if gcd(*B)!=1 or len({b-a for a,b in combinations(B,2)})>8:continue
   B=min(B,tuple(sorted(span-b for b in B)))
   out.add((1,tuple((j,0) for j in B)))
 return sorted(out)
def marks(h,B):
 D=set()
 for (j,e),(k,f) in combinations(B,2):
  a=k-j;b=(f-e)%h
  D.add((a,b) if a else (0,min(b,h-b)))
 return sorted(D)


from sympy import QQ,Poly,Symbol,cyclotomic_poly,resultant
from sympy.polys.rings import ring
from sys import argv
u,zs=Symbol('u'),Symbol('t')
def exact8(h,B):
 K=QQ if h<=2 else QQ.algebraic_field((Poly(cyclotomic_poly(h,u),u,domain=QQ),u))
 w=K.one if h==1 else -K.one if h==2 else K.unit
 W=[w**j for j in range(h)]
 # Prefer a full exact torsion triangle for the pin whenever possible.
 labels=marks(h,B)
 h0=Counter(j for j,e in B).most_common(1)[0][0]
 B=tuple(sorted(B,key=lambda item:(item[0]!=h0,item)))
 F,z=ring('z',K);O=F.one
 L=max(j for j,e in B);Z=z**L
 D=[2*Z-W[e]*z**(L+j)-W[(-e)%h]*z**(L-j) for j,e in labels]
 a=[(W[e]*z**(L+j),W[(-e)%h]*z**(L-j)) for j,e in B]
 (p,pb),(x,xb),(y,yb),*rest=a
 A,B1=xb-pb,x-p
 C,E=yb-pb,y-p
 Q=A*E-B1*C;Q2=Q*Q;assert Q
 dl=[d*Q2 for d in D]
 def normalize(g):
  if not g:return g
  if g.is_ground:return O
  m=min(i for i, in g)
  if m:g=g.quo(z**m)
  return g
 def meet(G,rc):
  if G==O:return G
  if not G:
   if any(not g for g in rc):return G
   R=O
   for g in rc:R*=normalize(g)
   return R.sqf_part().monic()
  if any(not g for g in rc):return G
  res=O
  for g in rc:
   res=res.lcm(G.gcd(g))
   if res==G:return G
  return res
 roots={}; hits=Counter();skip=Counter();ident=0
 for i,j,k in product(range(len(D)),repeat=3):
  e,f=D[i]-D[j],D[i]-D[k]
  P=E*e-B1*f;R=A*f-C*e
  if not P and not R:continue
  PR=P*R;unit=PR-Q2
  if not unit:continue
  G=normalize(Z*(Q2+PR)-Q*(P*pb+R*p)-dl[i])
  if G:
   G=G.sqf_part().monic()
   G=G.quo(G.gcd(Q*unit))
   if G==O:continue
  for v,vb in rest:
   U=Z*(Q2+PR)-Q*(P*vb+R*v)
   G=meet(G,[U-e for e in dl])
   if G==O:break
  if not G:ident+=1;continue
  if G==O:continue
  G=G.quo(G.gcd(Q*unit))
  for p1,n in G.factor_list()[1]:
   p1=p1.monic()
   if any(not d.rem(p1) for d in D) or any(not (d-e).rem(p1) for d,e in combinations(D,2)):
    skip[p1.degree()]+=1;continue
   key=tuple(sorted(p1.items()));roots[key]=p1;hits[key]+=1
 assert not ident
 Ns=set()
 for P in roots.values():
  if h<=2:N=Poly.from_dict(dict(P),zs,domain=QQ)
  else:
   V=sum(sum(a*u**i for i,a in enumerate(reversed(c.to_list())))*zs**j for (j,),c in P.items())
   N=Poly(resultant(cyclotomic_poly(h,u),V,u),zs,domain=QQ)
  Ns.update(p.monic() for p,n in N.factor_list()[1])
 maxout=max((hits[key]+int(any(not (d-Z).rem(P) for d in D)) for key,P in roots.items()),default=1)
 print(h,sorted(B),len(roots),maxout,dict(skip),sorted((p.degree(),str(p.as_expr()),p.is_cyclotomic) for p in Ns),flush=True)
 assert maxout<=1
 special=tuple(sorted(B))==((0,0),(1,0),(1,1),(2,1),(3,0),(3,1),(4,0)) and h==2
 if special:
  assert Ns=={Poly(zs**2+zs/2+1,zs,domain=QQ),Poly(zs**2-zs/2+1,zs,domain=QQ)}
  assert len(roots)==2 and set(hits.values())=={1}
  assert all(all((d-Z).rem(P) for d in D) for P in roots.values())
 else:assert not roots and not Ns

idx=build();assert len(idx)==46 and sum(len(marks(h,B))==8 for h,B in idx)==30
hs=set(map(int,argv[1:])) if len(argv)>1 else set(range(1,6))
for h,B in idx:
 if h in hs and len(marks(h,B))==8:exact8(h,B)
