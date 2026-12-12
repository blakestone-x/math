"""Proves there is no generic noncentral attachment for the 46 rank-one seven-circle templates."""

from itertools import combinations,product,permutations
from collections import Counter,defaultdict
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

from sympy import QQ,Poly,Symbol,cyclotomic_poly,nextprime,primitive_root
from sympy.polys.rings import ring
u=Symbol('u')
p=nextprime(1000000)
while p%60!=1:p=nextprime(p)
p=int(p);g=int(primitive_root(p))
def choose_core(h,B):
 # Keep all triples; q extra labels can hide at most 2q anchor distances.
 return list(combinations(range(7),3))
def pre_mod(h,B,triples,allowed,q,t):
 W=[pow(g,((p-1)//h)*j,p) for j in range(h)]
 D=tuple((2-W[e]*pow(t,j,p)-W[(-e)%h]*pow(t,-j,p))%p for j,e in marks(h,B))
 A=[(W[e]*pow(t,j,p)%p,W[(-e)%h]*pow(t,-j,p)%p) for j,e in B]
 hits=[]
 for l,n,o in triples:
  x,xb=A[l];y,yb=A[n];z,zb=A[o]
  a,b=yb-xb,y-x
  c,d=zb-xb,z-x
  Q=(a*d-b*c)%p
  if not Q:
   hits.extend(((l,n,o),profile) for profile in allowed.get((l,n,o),()))
   continue
  qi=pow(Q,-1,p)
  labels=allowed.get((l,n,o),())
  for i,j,k in labels:
   e,f=D[i]-D[j],D[i]-D[k]
   X=(e*d-f*b)*qi%p;Y=(a*f-c*e)*qi%p
   base=(1+X*Y)%p
   if (base-X*xb-Y*x)%p!=D[i]:continue
   extra=set((base-X*vb-Y*v)%p for v,vb in A)-set(D)
   if len(extra)<=q:hits.append(((l,n,o),(i,j,k)))
 return hits
def genuine_generic(h,B,pos,q):
 K=QQ if h<=2 else QQ.algebraic_field((Poly(cyclotomic_poly(h,u),u,domain=QQ),u))
 w=K.one if h==1 else -K.one if h==2 else K.unit
 W=[w**j for j in range(h)]
 F,t=ring('z',K);O=F.one
 L=max(j for j,e in B);T=t**L
 D=tuple(2*T-W[e]*t**(L+j)-W[(-e)%h]*t**(L-j) for j,e in marks(h,B))
 A=[(W[e]*t**(L+j),W[(-e)%h]*t**(L-j)) for j,e in B]
 survivors={}
 def canonical(G,H):
  if not G:return ()
  gg=G.gcd(H);G=G.quo(gg);H=H.quo(gg)
  lc=H.LC
  return tuple(sorted((a,v/lc) for a,v in G.items())),tuple(sorted((a,v/lc) for a,v in H.items()))
 for (l,n,o),(i,j,k) in pos:
  x,xb=A[l];y,yb=A[n];z,zb=A[o]
  a,b=yb-xb,y-x;c,d=zb-xb,z-x
  Q=a*d-b*c;assert Q;Q2=Q*Q
  e,f=D[i]-D[j],D[i]-D[k]
  P=d*e-b*f;R=a*f-c*e
  PR=P*R
  if PR==Q2 or not(P or R):continue
  base=T*(Q2+PR);ld=D[i]*Q2
  if base-Q*(P*xb+R*x)!=ld:continue
  dd=[u*Q2 for u in D];spec=[base-Q*(P*vb+R*v) for v,vb in A]
  new={tuple(sorted(d.items())) for d in spec if d not in dd}
  if len(new)>q:continue
  key=(canonical(P,Q),canonical(R,Q))
  if key not in survivors:
   survivors[key]=(P,R,Q)
 return survivors
def run(h,B):
 k=len(marks(h,B));q=8-k
 T=choose_core(h,B)
 A={t:list(product(range(k),repeat=3)) for t in T}
 for p0 in [2,3,5]:
  P=pre_mod(h,B,T,A,q,p0)
  A=defaultdict(list)
  for t,s in P:A[t].append(s)
 S=genuine_generic(h,B,P,q)
 print(h,B,k,len(P),len(S),flush=True)
 assert not S
templates=build()
assert Counter(len(marks(h,B)) for h,B in templates)=={6:2,7:14,8:30}
for h,B in templates:run(h,B)
