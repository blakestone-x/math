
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
 assert h in (1,2)
 F,z=ring("z",QQ)
 R,x=ring("x",QQ);O=R.one
 labs=marks(h,B);k=len(labs);q=8-k
 L=max(j for j,e in B);Z=z**L
 W=lambda e: 1 if e%2==0 else -1
 D=[2*Z-W(e)*(z**(L+j)+z**(L-j)) for j,e in labs]
 a=[(W(e)*z**(L+j),W(e)*z**(L-j)) for j,e in B]
 Cheb=[2*O,x]
 for j in range(2,8*L+1):Cheb.append(x*Cheb[-1]-Cheb[-2])
 def comp(f,n):
  assert all(f.get((j,),QQ.zero)==f.get((2*n-j,),QQ.zero) for j, in f)
  return f.get((n,),QQ.zero)*O+sum(f.get((n+j,),QQ.zero)*Cheb[j] for j in range(1,n+1) if (n+j,) in f)
 def sig(f):return tuple(sorted(f.items()))
 dp=[comp(d,L) for d in D]
 badpal=O
 for d in dp+[j-i for i,j in combinations(dp,2)]:
  assert d
  if not d.is_ground:badpal=badpal.lcm(d.sqf_part().monic())
 T=five_pins(B) if q==1 else list(combinations(range(7),3))
 if q==2:
  assert h==1 and B==tuple((j,0) for j in range(7))
  T=[t for t in T if t<=tuple(sorted(6-j for j in t))]
  assert len(T)==19
 GLOB={}
 acount=Counter()
 def fs(g):
  if g.is_ground:return ()
  return (f.monic() for f,_ in g.factor_list()[1])
 pmod=int(nextprime(1000000))
 while (pmod-1)%h:pmod=int(nextprime(pmod))
 root=pow(int(primitive_root(pmod)),(pmod-1)//h,pmod)
 M,y=ring("y",GF(pmod));one=M.one
 def reduction(f):
  def rat(x):return int(x.numerator)*pow(int(x.denominator),-1,pmod)%pmod
  def value(c):
   return rat(c)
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

 pcache={}
 def palette_ok(f):
  key=sig(f)
  if key not in pcache:
   v=[d.rem(f) for d in dp]
   ok=all(v) and len({sig(z) for z in v})==k
   pcache[key]=v if ok else None
  return pcache[key]
 for triple in T:
  (p,pb),(u,ub),(v,vb)=[a[j] for j in triple]
  A,B1=ub-pb,u-p
  C,E=vb-pb,v-p
  Q=A*E-B1*C;Q2=Q*Q
  assert Q
  QQX=comp(Q2,4*L)
  DD=[d*QQX for d in dp]
  rest=[j for j in range(7) if j not in triple]
  for i,j,l in product(range(k),repeat=3):
   e,f=D[i]-D[j],D[i]-D[l]
   P=E*e-B1*f;R0=A*f-C*e;PR=P*R0
   unit=comp(PR-Q2,4*L)
   if not unit or not(P or R0):continue
   BASE=Z*(Q2+PR)
   G=comp(BASE-Q*(P*pb+R0*p),5*L)-DD[i]
   if G:
    if G.is_ground:continue
    G=G.sqf_part().monic()
    G=G.quo(G.gcd(badpal))
    if G.is_ground:continue
   U=[comp(BASE-Q*(P*b+R0*c),5*L) for c,b in a]
   if G:
    if not good_mod(G,[U[j] for j in rest],DD,q):
     acount['mod_reject']+=1;continue
    ff=fs(G)
   else:
    spec=[]
    for u in U:
     if u not in DD and u not in spec:spec.append(u)
    assert len(spec)>q
    spec=spec[:q+1]
    allf={}
    for f0 in [r-d for r in spec for d in DD]+[b-c for b,c in combinations(spec,2)]:
     assert f0
     for f in fs(f0):allf[sig(f)]=f
    ff=allf.values()
   for f in ff:
    acount['factor_test']+=1
    old=palette_ok(f)
    if old is None or not QQX.rem(f) or not unit.rem(f):continue
    F0,B0,C0=QQX.gcdex(f)
    assert C0.is_ground and C0
    inv=F0.quo(C0)
    ss=[(inv*u).rem(f) for u in U]
    known={j for j,r in enumerate(ss) if r in old}
    new=frozenset(sig(r) for r in ss if r not in old)
    if len(known)<3 or len(new)>q:continue
    assert any(set(t)<=known for t in T)
    if next(t for t in T if set(t)<=known)!=triple:continue
    key=sig(f)
    GLOB.setdefault(key,[f,set(map(sig,old)),[]])
    GLOB[key][2].append((new,P,R0,Q))
  print("triple",h,B,triple,len(GLOB),sum(len(W) for f,o,W in GLOB.values()),dict(acount),flush=True)
 cap=0;nactive=0
 for f,old,working in GLOB.values():
  fsp=Poly.from_dict(dict(f),zs,domain=QQ)
  if not fsp.count_roots(-2,2):continue
  nactive+=1
  c=sig(O)
  center_new=frozenset() if c in old else frozenset([c])
  M=set().union(*(N for N,p,r,s in working),center_new)
  top=max(2*sum(N<=set(V) for N,p,r,s in working)+int(center_new<=set(V)) for V in combinations(M,min(q,len(M))))
  cap=max(cap,top)
 assert (len(GLOB),nactive,sum(len(W) for f,o,W in GLOB.values()),cap)==(236,231,386,9)
 print("FINAL",h,B,k,len(GLOB),nactive,sum(len(W) for f,o,W in GLOB.values()),cap,dict(acount),flush=True)

idx=[(h,B) for h,B in build() if len(marks(h,B))<8]
assert len(idx)==16
assert idx[0][0]==1
symbolic(*idx[0])
