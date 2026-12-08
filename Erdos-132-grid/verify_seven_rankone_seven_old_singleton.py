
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



from sympy import QQ,Poly,Symbol,cyclotomic_poly
from sympy.polys.rings import ring
from sys import argv
u,zs=Symbol('u'),Symbol('t')
def five_pins(B):
 def pivots(S):
  return list(combinations(S,3))+[tuple(j for j in range(7) if j not in S)]
 def score(T):
  return sum((max(B[j][0] for j in t)-min(B[j][0] for j in t)+1)**2 for t in T)
 L=min((pivots(S) for S in combinations(range(7),4)),key=score)
 assert len(L)==5 and all(any(set(t)<=set(J) for t in L) for J in combinations(range(7),5))
 return L
def symbolic(h,B):
 k=len(marks(h,B));q=8-k
 assert q in (1,2)
 K=QQ if h<=2 else QQ.algebraic_field((Poly(cyclotomic_poly(h,u),u,domain=QQ),u))
 w=K.one if h==1 else -K.one if h==2 else K.unit
 W=[w**j for j in range(h)]
 F,z=ring('z',K);O=F.one
 L=max(j for j,e in B);Z=z**L
 D=[2*Z-W[e]*z**(L+j)-W[(-e)%h]*z**(L-j) for j,e in marks(h,B)]
 a=[(W[e]*z**(L+j),W[(-e)%h]*z**(L-j)) for j,e in B]
 T=five_pins(B) if q==1 else list(combinations(range(7),3))
 GLOB={};profile_count=0
 # For each mask of at most two new classes, enumerate the equalities within
 # each class; each class uses at most two anchor vertices for a noncentral outsider.
 flags=[]
 def parts(left,n):
  if not left:
   yield ()
   return
  if not n:return
  for rest in parts(left[1:],n-1):yield ((left[0],),)+rest
  for j in left[1:]:
   for rest in parts(tuple(i for i in left[1:] if i!=j),n-1):
    yield ((left[0],j),)+rest
 for t in range(5):
  for new in combinations(range(4),t):
   for PH in parts(new,q):
    flags.append((tuple(j for j in range(4) if j not in new),tuple(c for c in PH if len(c)==2)))
 def norm(g):
  if not g:return F.zero
  if g.is_ground:return O
  m=min(i for i, in g)
  if m:g=g.quo(z**m)
  return g.sqf_part().monic()
 def meet(g,Rs):
  if g==O:return O
  if any(not a for a in Rs):return g
  if not g:
   p=O
   for a in Rs:p*=a
   return norm(p)
  p=O
  for a in Rs:
   p=p.lcm(g.gcd(a))
   if p==g:return g
  return p
 def unite(g,h):
  return g.lcm(h) if g and h else F.zero
 for triple in T:
  (p,pb),(x,xb),(y,yb)=[a[j] for j in triple]
  A,B1=xb-pb,x-p
  C,E=yb-pb,y-p
  Q=A*E-B1*C;Q2=Q*Q;assert Q
  DD=[d*Q2 for d in D]
  rest=[j for j in range(7) if j not in triple]
  for i,j,l in product(range(k),repeat=3):
   e,f=D[i]-D[j],D[i]-D[l]
   P=E*e-B1*f;R=A*f-C*e;PR=P*R
   unit=PR-Q2
   if not unit or not(P or R):continue
   BASE=Z*(Q2+PR)
   G=norm(BASE-Q*(P*pb+R*p)-DD[i])
   bad=Q*unit
   if G:
    G=G.quo(G.gcd(bad))
    if G==O:continue
   U=[BASE-Q*(P*b+R*c) for c,b in a]
   V=[U[j] for j in rest]
   old=[meet(G,[v-d for d in DD]) for v in V]
   eqs={ij:meet(G,[V[ij[0]]-V[ij[1]]]) for ij in combinations(range(4),2)}
   go=O
   for AA,PP in flags:
    now=G
    for u0 in AA:
     now=now.gcd(old[u0])
     if now==O:break
    if now==O:continue
    for pp in PP:
     now=now.gcd(eqs[pp])
     if now==O:break
    if now!=O:go=unite(go,now)
    if go==G:break
   assert go
   if go==O:continue
   go=go.quo(go.gcd(bad))
   if go==O:continue
   for f,_ in go.factor_list()[1]:
    f=f.monic()
    ds=[d.rem(f) for d in DD]
    if len({tuple(sorted(d.items())) for d in ds})!=k or any(not d for d in ds):continue
    us=[u.rem(f) for u in U];known={j for j in range(7) if us[j] in ds}
    if len(known)<3:continue
    assert any(set(t)<=known for t in T)
    if next(t for t in T if set(t)<=known)!=triple:continue
    a0,b0,g0=(Z*Q2).gcdex(f)
    assert g0.is_ground and g0
    iv=a0.quo(g0)
    # Distances U/(Z*Q²) can be compared across the different triple pins.
    new=frozenset(tuple(sorted((iv*v).rem(f).items())) for v in us if v not in ds)
    if len(new)>q:continue
    dd=frozenset(tuple(sorted((iv*d).rem(f).items())) for d in ds)
    assert len(dd)==k
    key=tuple(sorted(f.items()))
    GLOB.setdefault(key,[f,dd,[]])
    assert GLOB[key][1]==dd
    GLOB[key][2].append(new)
    profile_count+=1
  print('triple',h,B,triple,len(GLOB),profile_count,flush=True)
 cap=0
 for f,old,working in GLOB.values():
  center=tuple(sorted(O.items()))
  working=working+[frozenset() if center in old else frozenset([center])]
  M=set().union(*working)
  top=max(sum(u<=set(V) for u in working) for V in combinations(M,min(q,len(M))))
  cap=max(cap,top)
 print("FINAL",h,B,k,len(GLOB),profile_count,cap,flush=True)
 assert (len(GLOB),profile_count,cap)==((3,3,2) if tuple(j for j,e in B)==(0,1,2,3,5,6,7) else (1,1,2))
idx=[(h,B) for h,B in build() if len(marks(h,B))<8]
assert len(idx)==16
cases=[(h,B) for h,B in idx if h==1 and len(marks(h,B))==7]
assert len(cases)==4
for h,B in cases:symbolic(h,B)
