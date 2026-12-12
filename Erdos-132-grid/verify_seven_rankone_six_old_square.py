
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



from sympy import QQ,GF,Poly,Symbol,cyclotomic_poly,nextprime,primitive_root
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
 assert h==4 and B==((0,0),(0,1),(0,2),(0,3),(1,0),(1,1),(1,2))
 Ts=list(combinations(range(7),3))
 def rot(j,b):return (j+b)%4 if j<4 else j
 def tro(T,b):return tuple(sorted(rot(j,b) for j in T))
 T=[tt for tt in Ts if tt==min(tro(tt,b) for b in range(4))]
 assert len(T)==11
 def rephase(P,b):
  return F.from_dict({(j,):c*W[(-b*j)%4] for (j,),c in P.items()})
 def sig(P):return tuple(sorted(P.items()))
 orbit={tt:dict((tro(tt,b),b) for b in reversed(range(4))) for tt in T}
 GLOB={};profile_count=0
 counters=Counter()
 def reduced(g):
  if not g or g.is_ground:return g
  m=min(i for i, in g)
  return g.quo(z**m).monic()
 def fs(g):
  g=reduced(g)
  if not g or g.is_ground:return ()
  return (f.monic() for f,_ in g.factor_list()[1])

 badpal=O
 for d in D+[a-b for a,b in combinations(D,2)]:
  dd=reduced(d)
  assert dd
  if not dd.is_ground:badpal=badpal.lcm(dd.sqf_part().monic())
 pmod=int(nextprime(1000000))
 while (pmod-1)%h:pmod=int(nextprime(pmod))
 root=pow(int(primitive_root(pmod)),(pmod-1)//h,pmod)
 M,y=ring("y",GF(pmod));one=M.one
 def reduction(f):
  def rat(x):return int(x.numerator)*pow(int(x.denominator),-1,pmod)%pmod
  def value(c):
   if h<=2:return rat(c)
   x=0
   for a in c.to_list():x=(x*root+rat(a))%pmod
   return x
  return M.from_dict({j:value(c) for j,c in f.items()})
 def good_mod(A,V,W,q):
  try:G=reduction(A);v=[reduction(x) for x in V];w=[reduction(x) for x in W]
  except ValueError:return True
  if G.degree()!=A.degree():return True
  def any_hit(f,L):
   g=one
   for p in L:
    g=g.lcm(f.gcd(p))
    if g==f:return f
   return g
  old=[any_hit(G,[v[i]-x for x in w]) for i in range(4)]
  eq={(i,j):G.gcd(v[i]-v[j]) for i,j in combinations(range(4),2)}
  if q==1:
   for n in [0,1,2]:
    for S in combinations(range(4),n):
     if n==2:F=eq[S]
     else:F=G
     for i in range(4):
      if i not in S:F=F.gcd(old[i])
      if F==one:break
     if not F.is_ground:return True
   return False
  for n in [0,1,2,3,4]:
   for S in combinations(range(4),n):
    F=G
    for i in range(4):
     if i not in S:F=F.gcd(old[i])
     if F.is_ground:break
    if F.is_ground:continue
    if n<=2:return True
    if n==3 and any(not F.gcd(eq[ij]).is_ground for ij in combinations(S,2)):return True
    if n==4 and any(not F.gcd(eq[(0,j)]).gcd(eq[tuple(i for i in [1,2,3] if i!=j)]).is_ground for j in [1,2,3]):return True
  return False
 palette_cache={}
 def color_cache(f):
  key=tuple(sorted(f.items()))
  if key in palette_cache:return palette_cache[key]
  row=[d.rem(f) for d in D]
  bad=len(set(map(lambda p:tuple(sorted(p.items())),row)))!=k or any(not d for d in row)
  palette_cache[key]=not bad
  return not bad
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
   G=BASE-Q*(P*pb+R*p)-DD[i]
   G=reduced(G)
   bad=Q*unit
   if G:
    if G.is_ground:continue
    # Strip all powers of any determinant or unit factor before factoring.
    G=G.sqf_part().monic(); G=G.quo(G.gcd(badpal))
    if G.is_ground:continue
   U=[BASE-Q*(P*b+R*c) for c,b in a]
   if G:
    # The primitive monic G and its irreducible factors are over the local
    # integral ring whenever all coefficients reduce and the degree is kept.
    if not good_mod(G,[U[j] for j in rest],DD,q):
     counters['mod_reject']+=1;continue
    ff=fs(G)
   else:
    spec=[]
    for d in U:
     if d not in DD and d not in spec:spec.append(d)
    assert len(spec)>q
    spec=spec[:q+1]
    # At a real candidate these q+1 distinct formal new values cannot stay
    # separate and outside the old palette. Factor their pairwise and old
    # comparison equations, deduplicating factors for this pin.
    allf={}
    for g in [x-d for x in spec for d in DD]+[x-y for x,y in combinations(spec,2)]:
     assert g
     for f in fs(g):allf[tuple(sorted(f.items()))]=f
    ff=allf.values()
   for f in ff:
    counters['factor']+=1
    if not color_cache(f) or not bad.rem(f):continue
    ds=[d.rem(f) for d in DD]
    us=[u.rem(f) for u in U];known={j for j in range(7) if us[j] in ds}
    if len(known)<3:continue
    unique_new={tuple(sorted(u.items())) for u in us if u not in ds}
    if len(unique_new)>q:continue
    a0,b0,g0=(Z*Q2).gcdex(f)
    assert g0.is_ground and g0
    iv=a0.quo(g0)
    new=[(iv*v).rem(f) for v in us if v not in ds]
    dd=[(iv*d).rem(f) for d in ds]
    scl=(iv*Z*Q).rem(f)
    x0,y0=(P*scl).rem(f),(R*scl).rem(f)
    if not(x0 or y0):continue
    for tt,b in orbit[triple].items():
     if tt!=tuple(sorted(rot(j,b) for j in known)[:3]):continue
     ff=rephase(f,b).monic();key=sig(ff)
     old=frozenset(sig(rephase(d,b).rem(ff)) for d in dd)
     newed=frozenset(sig(rephase(d,b).rem(ff)) for d in new)
     xx=(W[b]*rephase(x0,b)).rem(ff)
     yy=(W[(-b)%4]*rephase(y0,b)).rem(ff)
     coord=(sig(xx),sig(yy))
     GLOB.setdefault(key,[ff,old,{}])
     assert GLOB[key][1]==old
     assert coord not in GLOB[key][2]
     GLOB[key][2][coord]=(newed,xx,yy)
     profile_count+=1
  print('triple',h,B,triple,len(GLOB),profile_count,dict(counters),flush=True)
 cap=0;nontrivial_pairs=0
 for f,old,work in GLOB.values():
  c=tuple(sorted(O.items()))
  working=list(work.values())+[(frozenset() if c in old else frozenset([c]),F.zero,F.zero)]
  M=set().union(*(N for N,x,y in working))
  top=max(sum(N<=set(V) for N,x,y in working) for V in combinations(M,min(q,len(M))))
  cap=max(cap,top)
  if top<10:continue
  nontrivial_pairs+=1
  values={}
  def bits(N):
   flag=0
   for d in N:
    if d not in old:flag|=1<<values.setdefault(d,len(values))
   return flag
  def sig(p):return tuple(sorted(p.items()))
  incidence=[bits(N) for N,x,y in working]
  H=[0]*len(working);E={}
  for i,j in combinations(range(len(working)),2):
   _,x,y=working[i];_,xx,yy=working[j]
   d=((x-xx)*(y-yy)).rem(f)
   assert d
   e=bits([sig(d)])
   if (incidence[i]|incidence[j]|e).bit_count()<=q:
    H[i]|=1<<j;H[j]|=1<<i;E[i,j]=e
  good=(1<<len(working))-1
  while True:
   reduced=good&~sum(1<<j for j,h in enumerate(H) if (h&good).bit_count()<9)
   if reduced==good:break
   good=reduced
  def clique(n,left,used,mask):
   if not n:return True
   while left.bit_count()>=n:
    b=left&-left;left^=b;j=b.bit_length()-1
    nxt=mask|incidence[j]
    for i in used:nxt|=E[i,j]
    if nxt.bit_count()<=q and clique(n-1,left&H[j],used+[j],nxt):return True
   return False
  assert not clique(10,good,[],0), (h,B,f)
 assert (len(GLOB),profile_count,cap,nontrivial_pairs)==(104,608,8,0)
 print("FINAL",h,B,k,len(GLOB),profile_count,cap,nontrivial_pairs,flush=True)

idx=[(h,B) for h,B in build() if len(marks(h,B))<8]
assert len(idx)==16
assert idx[11][0]==4
symbolic(*idx[11])
