import sympy as sp
from sympy import QQ
from sympy.polys.rings import ring
from itertools import product
from collections import Counter
K=QQ.algebraic_field(sp.sqrt(2));R,w,z=ring('w,z',K)
r=R.ground_new(K.from_sympy(sp.sqrt(2)))
L=1+z*z
A=r*(1-z*z)+w;X=r*(1-z*z)-w;Y=4*r*z
sq=[(L,L),(L,-L),(-L,L),(-L,-L)]
def d(P,Q):return (P[0]-Q[0])**2+(P[1]-Q[1])**2
old=sorted({4*L*L}|{d(P,Q) for P in sq for Q in ((A,R.zero),(-X,Y))},key=str)
assert len(old)==7 and R.zero not in old and 8*L*L not in old

Z,u=ring('z',K)
from functools import lru_cache
@lru_cache(None)
def rfac(P,Q):
 f=P.resultant(Q)
 assert f
 assert f.ring.symbols==Z.symbols
 return frozenset(p.monic() for p,_ in f.factor_list()[1] if p.monic()!=u)

from math import comb
def reduction(a,p):return a.rem(p)
def finv(a,p):
 v,w,g=a.gcdex(p)
 assert g==Z.one
 return v.rem(p)
def spec(Q,p):
 M=[Z.zero for _ in range(Q.degree(w)+1)]
 for (i,j),c in Q.items():M[i]+=c*u**j
 return trim([x.rem(p) for x in M])
def trim(A):
 while A and not A[-1]:A.pop()
 return A
def mul(A,B,p):
 if not A or not B:return []
 C=[Z.zero for _ in range(len(A)+len(B)-1)]
 for i,a in enumerate(A):
  for j,b in enumerate(B): C[i+j]=(C[i+j]+a*b).rem(p)
 return trim(C)
def rem(A,B,p):
 assert B
 A=A[:]
 k=finv(B[-1],p)
 while len(A)>=len(B):
  m=(A[-1]*k).rem(p);t=len(A)-len(B)
  for i,b in enumerate(B):A[t+i]=(A[t+i]-m*b).rem(p)
  trim(A)
 return A
def gcd(A,B,p):
 while B:A,B=B,rem(A,B,p)
 if not A:return []
 v=finv(A[-1],p)
 return [(a*v).rem(p) for a in A]
def val(Q,ww,p):
 V=Z.zero
 for a in spec(Q,p)[::-1]:V=(V*ww+a).rem(p)
 return V
def sign(c):
 v=list(map(QQ.convert,c.to_list()))
 if not v:return 0
 if len(v)==1:return (v[0]>0)-(v[0]<0)
 b,a=v
 sa=(a>0)-(a<0);sb=(b>0)-(b<0)
 if not sa:return sb
 if not sb or sa==sb:return sa
 return sa if a*a>2*b*b else sb
def Bsign(P,L,H):
 if not P:return 0
 d=P.degree()
 q=Z.zero
 W=Z.ground_new(K.convert(L))+(K.convert(H-L))*u
 for j in range(d,-1,-1):q=q*W+P.get((j,),K.zero)
 a=[]
 for i in range(d+1):
  ci=K.zero
  for j in range(i+1):ci+=q.get((j,),K.zero)*K.convert(QQ(comb(i,j),comb(d,j)))
  a.append(sign(ci))
 if min(a)>0:return 1
 if max(a)<0:return -1
 return 0
def sig(p):return tuple(sorted((i[0],tuple(map(str,c.to_list()))) for i,c in p.items()))
total=Counter()
for same,sg,hj in [(True,1,1),(False,1,1),(False,-1,1),(False,-1,-1)]:
 H=(A,R.zero); I=(-X,sg*Y)
 if same:J=(-A,R.zero); J2=(X,Y)
 else:J=(R.zero,A);J2=(hj*Y,-X)
 C=[d(P,Q) for P,Q in product((H,I),(J,J2))]
 hist=[]
 for v in C:
  if v in old:continue
  fs={p.monic() for p0 in old for p,e in (v-p0).factor_list()[1]}
  hist.append(fs)
 assert not set.intersection(*hist)
 possible=set()
 for p in hist[0]:
  if p.degree(w)==0:
   pp=Z.from_dict({(j,):c for (i,j),c in p.items()})
   if pp!=u:possible.add(pp)
  else:
   ss=None
   for row in hist[1:]:
    if p in row:continue
    q=set().union(*(rfac(p,v) for v in row))
    ss=q if ss is None else ss&q
   assert ss is not None
   possible.update(ss)

 row=Counter({"projection":len(possible)})
 for p in sorted(possible,key=sig):
  if Bsign(p,QQ.zero,QQ(1,5)):
   row["simple z sign"]+=1;continue
  G=None
  for v in C:
   P=[Z.one]
   for a0 in old:
    P=mul(P,spec(v-a0,p),p)
    if G is not None:P=rem(P,G,p)
    if not P:break
   if not P:continue
   G=P if G is None else gcd(G,P,p)
   if len(G)==1:break
  assert G is not None,(same,sg,hj,sig(p))
  if len(G)==1:
   row["joint unit"]+=1;continue
  G=gcd(G,[],p)
  assert len(G)==2,(same,sg,hj,sig(p),G)
  ww=-G[0]
  vals=[val(v,ww,p) for v in old]
  crossvals=[val(v,ww,p) for v in C]
  maxdist=val(8*L*L,ww,p)
  reasons=[]
  if Z.zero in vals:reasons.append('zero old distance')
  if maxdist in vals:reasons.append('old distance is diameter')
  if len(set(vals))!=7:reasons.append('old level collapse')
  if Z.zero in crossvals:reasons.append('zero cross distance')
  if maxdist in crossvals:reasons.append('cross is diameter')
  assert reasons,(same,sg,hj,sig(p),sig(ww),vals,crossvals)
  print("identity",same,sg,hj,sig(p),reasons,flush=True)
  row["forbidden identity"]+=1
 print("profile",same,sg,hj,sorted(row.items()),flush=True)
 total.update(row)
assert total=={"projection":29,"simple z sign":26,"forbidden identity":3},total
print("aggregate",sorted(total.items()),flush=True)
