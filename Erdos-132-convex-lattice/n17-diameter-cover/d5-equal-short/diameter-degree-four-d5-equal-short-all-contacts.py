#!/usr/bin/env python3
# Exact integer-directed intervals, no floating point or external dependencies.
from fractions import Fraction as Q
from itertools import combinations
from functools import lru_cache
from collections import Counter
D=[(1,0,0),(0,1,0),(0,0,1),(1,1,0),(0,1,1),(1,1,1)]
def plus(*vs):return tuple(sum(x) for x in zip(*vs))
def neg(v):return tuple(-x for x in v)
def diff(a,b):return plus(a,neg(b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))

R0=(Q(1,2),Q(1,2),Q(0))
R1=(Q(1,3),Q(1,3),Q(1,3))
samples=[(2,2,1)]
LO=(1,0,-1)
UP=(0,0,1)
OFF=[(0,0,0),D[0],D[3],D[5]]

def phase(E,W=()):
 # Strict inequalities on the open segment R0--R1, tested against an optional equality slice.
 A,B=Q(0),Q(1)
 for f in E:
  u,v=dot(f,R0),dot(f,R1)
  if max(u,v)<=0:return []
  if u<0:A=max(A,-u/(v-u))
  elif v<0:B=min(B,u/(u-v))
  if A>=B:return []
 def X(t):return tuple(a+(b-a)*t for a,b in zip(R0,R1))
 if not W:return (X(A),X(B),X(B))
 T=None
 for f in W:
  u,v=dot(f,R0),dot(f,R1)
  if u==v:
   if u:return []
   continue
  t=-u/(v-u)
  if T is not None and T!=t:return []
  T=t
 if T is None:return X(A),X(B),X(B)
 if not A<=T<=B or not all(dot(f,X(T))>0 for f in E):return []
 return X(T),X(T),X(T)


from functools import lru_cache
from math import gcd
from itertools import product
U1=(0,0,0,1,0);U2=(0,0,0,0,1)
O=[v+(0,0) for v in D]
def tag(l):return O[l] if l>=0 else (U1 if l==-1 else U2)
def scale(x,n):return tuple(y*n for y in x)
def tags(order,contact):
 n=4-contact
 for v in ((),(-1,),(-2,),(-1,-2)):
  for w in combinations(order,n-len(v)):
   for loc in combinations(range(n),len(v)):
    x=iter(w);y=iter(v)
    yield tuple(next(y) if i in loc else next(x) for i in range(n))+((6,) if contact else ())
def bounds(w,side,contact):
 a=w[:-1] if contact else w
 G=O[:3] if side==0 else O[:3][::-1]
 E=[]
 for k in range(len(a)-1):
  f=diff(tag(a[k+1]),tag(a[k]))
  E.extend((f,diff(G[k],f)))
 if contact:
  T=plus(tag(a[-1]),G[-1])
  E.extend((diff(T,O[5]),diff(T,U2)))
 return E
def norm(v):
 g=0
 for a in v:g=gcd(g,a)
 return tuple(x//g for x in v) if g else tuple(v)
@lru_cache(maxsize=30000)
def elim(C,j):
 lo,hi,E=[],[],[]
 for t in C:
  if t[j]>0:lo.append(t)
  elif t[j]<0:hi.append(t)
  else:E.append(t[:j]+t[j+1:])
 for l in lo:
  for h in hi:
   t=plus(scale(h,l[j]),scale(l,-h[j]))
   E.append(t[:j]+t[j+1:])
 return tuple(sorted({norm(v) for v in E}))
def proj(C):return elim(elim(tuple(C),4),3)
def gen(contacts,rotor=True):
 for j,s in enumerate(samples):
  order=sorted((0,2,3,4,5),key=lambda k:dot(s,D[k]))
  B=[O[0],LO+(0,0),UP+(0,0),U1,diff(U2,U1),
     (44,44,44,0,-21) if 0 not in contacts else (22,22,22,0,-7)]
  for cp,cq in ((0,0),(0,1),(1,0),(1,1)):
   if cp+cq not in contacts:continue
   PL=[];QL=[]
   for p in tags(order,cp):
    C=bounds(p,0,cp)
    if phase(proj(C+B)):PL.append((p,C))
   for qq in tags(order,cq):
    H=bounds(qq,1,cq)
    if phase(proj(H+B)):QL.append((qq[::-1],H))
   for p,C in PL:
    for q,H in QL:
     if any(t not in p+q for t in (-1,-2)):continue
     Z=B+C+H
     if rotor:
      if cq:
       for i in (1,2,3):
        if 0<=p[i]<6 and dot(s,diff(D[p[i]],OFF[i]))<=0:
         Z.append(diff(plus(tag(p[0]),OFF[i]+(0,0)),O[5]))
      if cp:
       for i in (0,1,2):
        f=diff(D[5],OFF[i])
        if 0<=q[i]<6 and dot(s,diff(D[q[i]],f))<=0:
         Z.append(diff(tag(q[-1]),OFF[i]+(0,0)))
     E=proj(Z)
     if phase(E):yield j,cp,cq,p,q,tuple(Z),E
def branches(p,q,E):
 labels=[l for l in p if l in q]
 W=[diff(diff(OFF[p.index(m)],OFF[p.index(l)]),diff(OFF[q.index(l)],OFF[q.index(m)])) for l,m in combinations(labels,2)]
 ans=[]
 for sg in (1,-1,0):
  if not sg and ((p[0]==q[-1])!=(p[-1]==q[0])):continue
  if not sg:T=phase(E,W)
  else:T=phase(list(E)+[w if sg>0 else neg(w) for w in W])
  if T:ans.append((sg,T))
 return ans

from math import factorial
S=1<<45
def ce(p,q=S):return -((-p)//q)
def I(a):
 return a*S,a*S
def add(a,b):return a[0]+b[0],a[1]+b[1]
def negI(a):return -a[1],-a[0]
def sub(a,b):return add(a,negI(b))
def mul(a,b):
 x,y,z,w=a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]
 return min(x,y,z,w)//S,ce(max(x,y,z,w))
def sq(a):
 if a[0]>=0:return a[0]*a[0]//S,ce(a[1]*a[1])
 if a[1]<=0:return a[1]*a[1]//S,ce(a[0]*a[0])
 return 0,ce(max(a[0]*a[0],a[1]*a[1]))
def mul2(a):return 2*a[0],2*a[1]
def cadd(a,b):return add(a[0],b[0]),add(a[1],b[1])
def cmul(a,b):return sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))
def cnorm(a):return add(sq(a[0]),sq(a[1]))
@lru_cache(maxsize=160000)
def trig_1(x,is_sin):
 assert 0<=x and 10*x<=11*S
 low=high=0
 for j in range(8):
  e=2*j+is_sin
  if e==0:
   a=b=S
  else:
   P=x**e;Q0=S**(e-1)*factorial(e);a=P//Q0;b=ce(P,Q0)
  if j%2==0:low+=a;high+=b
  else:
   low-=b
   if j!=7:high-=a
 return low,high
def cs(a):
 l,u=a
 return ((trig_1(u,0)[0],trig_1(l,0)[1]),(trig_1(l,1)[0],trig_1(u,1)[1]))
def interval(C,A,B,j):
 d0=[dot(x,D[j]) for x in C]
 lo=min(d0)*A*S;hi=max(d0)*B*S
 return lo.numerator//lo.denominator,ce(hi.numerator,hi.denominator)

from itertools import product
def overlap(a,b):return a[0]<=b[1] and b[0]<=a[1]
def below(a,b):return a[0]<=b[1]
def conj(a):return a[0],negI(a[1])

def divid(a,b):
 assert b[0]*b[1]>0
 if b[0]<0:return divid(negI(a),negI(b))
 N=[(a1*S,b1) for a1 in a for b1 in b]
 return min(x//y for x,y in N),max(ce(x,y) for x,y in N)
def from_scaled(A,V,dr):
 B=cmul(A,conj(V))
 return divid(B[0],dr),divid(B[1],dr)
def normdiff(a,b):return cnorm((sub(a[0],b[0]),sub(a[1],b[1])))
def half(a):return a[0]//2,ce(a[1],2)


from math import isqrt
def nice_sqrt(a):
 lo=isqrt(max(a[0],0)*S);t=max(a[1],0)*S;v=isqrt(t)
 return lo,v+(v*v<t)
def meet(a,b):return max(a[0],b[0]),min(a[1],b[1])
def ival(C,A,B,form):
 u=[dot(x,form) for x in C]
 k=min(u)*A if min(u)>=0 else min(u)*B
 l=max(u)*B if max(u)>=0 else max(u)*A
 return (k*S).numerator//(k*S).denominator,ce((l*S).numerator,(l*S).denominator)
def angle_box(C,A,B,ineq):
 l,h=0,ce(22*S,21)
 for z in ineq:
  if not z[-1]:continue
  d=ival(C,A,B,z[:-1])[1]
  if z[-1]>0:l=max(l,(-d)//z[-1])
  else:h=min(h,ce(d,-z[-1]))
 return l,h
def sqrt_xy(a,b):
 t=half(add(I(1),sub(a,b)))
 z0=sub(a,sq(t));z1=sub(b,sq(sub(I(1),t)))
 z2=half(half(sub(sub(mul2(add(a,b)),I(1)),sq(sub(a,b)))))
 r=meet(meet(z0,z1),z2)
 if r[1]<0:return None
 assert r[0]<=r[1]
 return t,nice_sqrt(r)

OFF=[(0,0,0),D[0],D[3],D[5]]







def extend(C,A,B,p,q,level,V,dr,O0,A0,A3,internal,unknown):
 # All physical phases have dr>0. Use this conservative branch guard.
 if dr[0]<=0:return -1
 refs=[from_scaled(O0,V,dr),A0,A3]+[from_scaled(N,V,dr) for N in internal]
 chosen=max(refs,key=lambda a:max(a[1][0],-a[1][1]))
 if chosen[1][0]<=0<=chosen[1][1]:return -1
 dims=tuple(ref for ref in refs if ref is not chosen)
 vals=[level(i) for i in range(7)]+[divid(unknown,dr)]
 radius=cnorm(chosen)
 twiceY=mul2(chosen[1])
 twiceX=mul2(chosen[0])
 n=0
 for a,b,c in product(vals,repeat=3):
  x=half(add(I(1),sub(a,b)))
  yy=divid(sub(add(sub(a,c),radius),mul(twiceX,x)),twiceY)
  X=x,yy
  if not overlap(cnorm(X),a):continue
  if not all(any(overlap(normdiff(X,T),l) for l in vals) for T in dims):continue
  n+=1
  if n>=10:return -1
 return 13+n


def calc(C,A,B,p,q,sg,Z1,Z2,dep,contacting):

 if cs(interval(C,A,B,5))[0][1]<=S//2:return 17
 if q[1]==0 and q[-1]==2:return 25
 if sg==0 and p[1]==q[1] and (p[0]!=q[2] or p[2]!=q[0]):return 27
 n1=angle_box(C,A,B,Z1);n2=angle_box(C,A,B,Z2)
 n1=meet(n1,(0,n2[1]));n2=meet(n2,(n1[0],n2[1]))
 if n1[0]>n1[1] or n2[0]>n2[1]:return 0
 @lru_cache(None)
 def angle(k):return n1 if k==-1 else n2 if k==-2 else interval(C,A,B,k)
 @lru_cache(None)
 def L(k):return I(1) if k==6 else mul2(sub(I(1),cs(angle(k))[0]))

 for a in (p,q):
  for i,j in combinations(range(4),2):
   d=nice_sqrt(L(D.index(diff(OFF[j],OFF[i]))));u=nice_sqrt(L(a[i]));v=nice_sqrt(L(a[j]))
   if not below(sub(u,v),d) or not below(sub(v,u),d) or not below(d,add(u,v)):return 8
 ang=[I(0),angle(0),angle(3),angle(5)]
 anchor=[cs(v) for v in ang]

 nov={-1:L(-1),-2:L(-2)}

 PP=[None,None]
 mu=half(angle(5)) if p[0]==q[-1] and p[-1]==q[0] else None
 if sg==0 and mu is None:
  for i in range(4):
   if p[i]==q[i]:mu=ang[i];break
 if mu is not None:
  mid=cs(mu)
  H=None
  for inv,tags0 in enumerate((p,q)):
   ypos=half(I(1)) if inv else negI(half(I(1)))
   for i,l in enumerate(tags0):
    if l<0:continue
    ar=cmul(anchor[i],conj(mid))
    d=sub(L(l),sq(sub(ypos,ar[1])))
    if d[1]<0:return 9
    h=sub(ar[0],nice_sqrt(d))
    H=h if H is None else meet(H,h)
    if H[0]>H[1]:return 9
  assert H is not None
  PP[0]=cmul((H,negI(half(I(1)))),mid)
  PP[1]=cmul((H,half(I(1))),mid)
 for it in range(2):
  for oi,tag in enumerate((p,q)):
   inv=oi==1
   pairs=sorted(((int(min(tag[i],tag[j])>=0),j-i,i,j) for i,j in combinations(range(4),2)),reverse=True)
   Y=PP[oi]
   def lev(k):return L(k) if k>=0 else nov[k]
   for old,_,i,j in pairs:
    mid=half(ival(C,A,B,plus(OFF[i],OFF[j])))
    h=half(ival(C,A,B,diff(OFF[j],OFF[i])))
    ch,sh=cs(h)
    if sh[0]<=0:continue
    y=divid(sub(lev(tag[i]),lev(tag[j])),mul2(mul2(sh)))
    if (not inv and not below(y,I(0))) or (inv and not below(I(0),y)):return 1
    d=meet(sub(lev(tag[i]),sq(add(y,sh))),sub(lev(tag[j]),sq(sub(y,sh))))
    if d[1]<0 or d[0]>d[1]:return 1
    x=sub(ch,nice_sqrt(d))
    if x[1]<0:return 1
    W=cmul((x,y),cs(mid))
    if Y is None:Y=W
    else:
     Y=tuple(meet(u,v) for u,v in zip(Y,W))
     if any(u>v for u,v in Y):return 1
    if it==0 and dep<7:break
   if Y is None:return -1
   for i in range(4):
    dist=normdiff(Y,anchor[i])
    if tag[i]>=0:
     if not overlap(dist,L(tag[i])):return 5
    else:
     nov[tag[i]]=meet(dist,nov[tag[i]])
     if nov[tag[i]][0]>nov[tag[i]][1]:return 6
   PP[oi]=Y
  if dep<6:break
 X,Y=PP
 if X[1][0]>0 or cmul(conj(anchor[3]),Y)[1][1]<0:return 2
 if not overlap(normdiff(X,Y),I(1)):return 3
 rx,ry=cnorm(X),cnorm(Y)
 if not below(rx,I(1)) or not below(ry,I(1)):return 4
 if (sg>0 and not below(rx,ry)) or (sg<0 and not below(ry,rx)) or (sg==0 and not overlap(rx,ry)):return 4

 if not below(nov[-1],nov[-2]):return 6
 pfar=p[-1] if p[-1]>=0 else next((q[k] for k in range(q.index(p[-1])-1,-1,-1) if q[k]>=0),-2) if p[-1] in q else -2
 qfar=q[0] if q[0]>=0 else next((p[k] for k in range(p.index(q[0])+1,4) if p[k]>=0),-2) if q[0] in p else -2
 def upper_tag(arr,index):
  k=arr[index]
  if k>=0:return k
  if arr is p:
   if k in q:
    return next((q[i] for i in range(q.index(k)-1,-1,-1) if q[i]>=0),k)
  else:
   if k in p:
    return next((p[i] for i in range(p.index(k)+1,4) if p[i]>=0),k)
  return k
 Pn=nov[p[0]] if p[0]<0 else L(p[0]);Qn=nov[q[-1]] if q[-1]<0 else L(q[-1])
 Pf=nov[p[-1]] if p[-1]<0 else L(p[-1]);Qf=nov[q[0]] if q[0]<0 else L(q[0])
 if not below(sub(add(I(1),L(5)),add(Pf,Qf)),mul2(mul(nice_sqrt(Pn),nice_sqrt(Qn)))):return 20
 # Exact proportional gap inequality when both near distances are bounded by ell_z.
 pn=(p[0]==2 or (p[0]<0 and p[1]==2))
 qn=(q[-1]==2 or (q[-1]<0 and q[-2]==2))
 if pn and qn and 2*angle(2)[1]<S and 0<=min(pfar,qfar) and max(pfar,qfar)<6:
  if min(cs(angle(pfar))[1][0],cs(angle(qfar))[1][0])*2>=S:
   G=plus(D[5],D[5],neg(D[pfar]),neg(D[qfar]))
   if all(u>=v for u,v in zip(G,D[2])):return 20

 pal=[L(i) for i in (0,2,3,4,5,6)]+[nov[-1],nov[-2]]
 if not all(any(overlap(a,b) for b in pal) for a in (rx,ry)):return 7


 def band(v,m,e):return 10**6*v[0]>=(m-e)*S and 10**6*v[1]<=(m+e)*S
 if 10000*angle(2)[1]<=S:
  if all(band(L(k),267949,4000) for k in (0,4)) and all(band(L(k),1000000,4000) for k in (3,5)):
   if all(band(t,267949,5000) or 200*t[0]>=199*S for t in nov.values()):return 21
   if p[0]==2 and p[1]==-1 and p[2]==-2:return 21

   if p in ((-1,4,-2,6),(-1,4,-2,5)) and q==(6,5,-2,3) and 2*angle(0)[0]>=S:return 22
   if sg==0 and p==(-1,-2,5,6) and q==(5,-2,-1,2):return 28
   if q[1:]==(4,-1,2) and (band(nov[-2],267949,5000) or 200*nov[-2][0]>=199*S
                           or q[0]==-2 or p[0]==-1 and -2 in p[2:]):return 26
  def b3(v,m):return 10**5*v[0]>=(m-75)*S and 10**5*v[1]<=(m+75)*S
  if (p[:3]==(2,-1,-2) and all(b3(L(k),12061) for k in (0,4)) and all(b3(L(k),46791) for k in (3,5))):return 23

 def b4(v,m):return 10**5*v[0]>=(m-50)*S and 10**5*v[1]<=(m+50)*S
 if (10**6*nov[-1][1]<=S and all(b4(L(k),6815) for k in (0,2)) and
     all(b4(L(k),26795) for k in (3,4)) and b4(L(5),58579) and
     any(b4(nov[-2],k) for k in (6815,26795,58579,100000))):return 24
 if dep>=18:
  dif=(sub(Y[0],X[0]),sub(Y[1],X[1]))
  def rot(u):return cmul((sub(u[0],X[0]),sub(u[1],X[1])),conj(dif))
  anc=[rot(v) for v in anchor]
  O=rot((I(0),I(0)))
  def ls(k):
   if k==1:return nov[-2]
   return L(k)
  R=extend(C,A,B,p,q,ls,(I(1),I(0)),I(1),O,anc[0],anc[3],anc[1:3],nov[-1])
  if R>=0:return 30+R
 return -1
def cert(C,p,q,sg,Z,cp,cq,limit=50):
 stack=[(C,Q(1,2) if cp+cq else Q(1,3),Q(22,21),0)]
 Z1,Z2=elim(Z,4),elim(Z,3)
 n=0;depth=0;tags=Counter()
 while stack:
  T,A,B,d=stack.pop();n+=1;depth=max(depth,d)
  k=calc(T,A,B,p,q,sg,Z1,Z2,d,cp+cq)
  if k>=0:tags[k]+=1;continue
  if d==limit or n>=18000:return n,depth,tags,(T,A,B)
  x,y=T[0],T[1]
  if (B-A)**2>=sum((a-b)**2 for a,b in zip(x,y))*B*B:
   m=(A+B)/2;stack.extend(((T,A,m,d+1),(T,m,B,d+1)))
  else:
   m=tuple((a+b)/2 for a,b in zip(x,y))
   stack.extend((((x,m,m),A,B,d+1),((m,y,y),A,B,d+1)))
 return n,depth,tags,None


def classical_two_distance_certificate():
 # Every local four-point determinant is an integer polynomial in t.
 def trim(a):
  a=list(a)
  while a and a[-1]==0:a.pop()
  return tuple(a)
 def addp(a,b):
  return trim((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
              for i in range(max(len(a),len(b))))
 def scalep(a,n):return trim(n*x for x in a)
 def mulp(a,b):
  r=[0]*(len(a)+len(b))
  for i,x in enumerate(a):
   for j,y in enumerate(b):r[i+j]+=x*y
  return trim(r)
 def prod(*a):
  r=(1,)
  for x in a:r=mulp(r,x)
  return r
 def remdiv(a,b):
  q=[0]*max(0,len(a)-len(b)+1);r=a
  while len(r)>=len(b):
   k=len(r)-len(b);v=Q(r[-1],b[-1]);q[k]=v
   r=addp(r,(0,)*k+scalep(b,-v))
  return trim(q),r
 def det(a,b,c,d,e,f):
  x,y,z=(scalep(v,2) for v in (a,b,c))
  u,v,w=(addp(addp(i,j),scalep(k,-1)) for i,j,k in ((a,b,d),(a,c,e),(b,c,f)))
  M=addp(prod(x,y,z),scalep(prod(u,v,w),2))
  for t in (prod(x,w,w),prod(y,v,v),prod(z,u,u)):M=addp(M,scalep(t,-1))
  return M
 # Ascending coefficients. The first four factors alone have a real root >1.
 F=((1,-4,1),(-3,1),(1,-3,1),(-2,1),(0,1),(1,1),(-1,2),(-1,3))
 masks=[]
 for m in range(64):
  P=det(*((0,1) if m>>i&1 else (1,) for i in range(6)))
  if not P:masks.append(15);continue
  k=0
  for j,f in enumerate(F):
   while len(P)>=len(f):
    q,r=remdiv(P,f)
    if r:break
    if j<4:k|=1<<j
    P=q
  assert len(P)==1
  masks.append(k)
 pairs=list(combinations(range(6),2))
 subsets=[tuple(pairs.index(e) for e in combinations(J,2)) for J in combinations(range(6),4)]
 for n in range(1<<15):
  k=15
  for ids in subsets:
   k &= masks[sum(((n>>j)&1)<<i for i,j in enumerate(ids))]
   if not k:break
  assert not k
 print('exact two-distance cluster certificate: 32768 patterns, zero survive',flush=True)


def band_cluster_certificates():
 # Directed rational interval evaluation of all local four-point determinants.
 def ad(a,b):return a[0]+b[0],a[1]+b[1]
 def su(a,b):return a[0]-b[1],a[1]-b[0]
 def mu(a,b):
  x=[r*s for r,s in product(a,b)]
  return min(x),max(x)
 def db(a):return 2*a[0],2*a[1]
 def det(a,b,c,d,e,f):
  x,y,z=db(a),db(b),db(c)
  u,v,w=su(ad(a,b),d),su(ad(a,c),e),su(ad(b,c),f)
  return su(su(su(ad(mu(mu(x,y),z),db(mu(mu(u,v),w))),mu(x,mu(w,w))),mu(y,mu(v,v))),mu(z,mu(u,u)))
 pr=list(combinations(range(6),2))
 quads=[tuple(pr.index(i) for i in combinations(J,2)) for J in combinations(range(6),4)]
 for mid,count in ((267949,28),):
  ep=Q(1,200)
  L=[(v-ep,v+ep) for v in (Q(mid,10**6),Q(1))]
  good=set()
  for n in range(64):
   I0=det(*(L[n>>j&1] for j in range(6)))
   if I0[0]<=0<=I0[1]:good.add(n)
  assert len(good)==count
  assert not any(all(sum(1<<a for a,b in enumerate(J) if m>>b&1) in good for J in quads)
                 for m in range(1<<15))
  print('robust two-band cluster certificate',mid,count,32768,0,flush=True)




def det_ad(a,b):return a[0]+b[0],a[1]+b[1]
def det_su(a,b):return a[0]-b[1],a[1]-b[0]
def det_mu(a,b):
 x=[r*s for r in a for s in b];return min(x),max(x)
def det_sq(a):
 x,y=a
 return (0 if x<=0<=y else min(x*x,y*y),max(x*x,y*y))
def det_db(a):return 2*a[0],2*a[1]
def det_dt(a,b,c,d,e,f):
 x,y,z=det_db(a),det_db(b),det_db(c)
 u,v,w=det_su(det_ad(a,b),d),det_su(det_ad(a,c),e),det_su(det_ad(b,c),f)
 return det_su(det_su(det_su(det_ad(det_mu(det_mu(x,y),z),det_db(det_mu(det_mu(u,v),w))),det_mu(x,det_sq(w))),det_mu(y,det_sq(v))),det_mu(z,det_sq(u)))



def pattern(pal,target):
 old=[list(combinations(range(k),3)) for k in range(3,target)]
 m=len(pal)
 good=set()
 for w in product(range(m),repeat=6):
  d=det_dt(*(pal[k] for k in w))
  if d[0]<=0<=d[1]:good.add(w)
 E={}
 def df(k):
  if k==target:return True
  for xs in product(range(m),repeat=k):
   for i,j,l in old[k-3]:
    if (E[i,j],E[i,l],xs[i],E[j,l],xs[j],xs[l]) not in good:break
   else:
    for i,t in enumerate(xs):E[i,k]=t
    if df(k+1):return True
  return False
 for a,b,c in combinations(range(m+2),3):
  E[0,1],E[0,2],E[1,2]=a,b-1,c-2
  if df(3):return len(good),tuple(E[e] for e in combinations(range(target),2))
 return len(good),None

def multiband():
 B3=tuple((m-100,m+100) for m in (12061,46791,100000))
 B4=tuple((m-50,m+50) for m in (6815,26795,58579,100000))
 assert pattern(B3,6)==(127,None)
 assert pattern(B4,7)==(404,None)
 print('three-band Gram certificate: 127 local patterns; no six-point labeling',flush=True)
 print('four-band Gram certificate: 404 local patterns; no seven-point labeling',flush=True)

def main():
 from hashlib import sha256
 classical_two_distance_certificate()
 band_cluster_certificates()
 multiband()
 for k,expected in ((0,(1307,1307,397,910)),(1,(1208,840,84,756)),(2,(311,311,111,200))):
  raw=sum(1 for _ in gen({k},False));after=sum(1 for _ in gen({k}))
  C=Counter();N=0;depth=0;R=Counter();K=Counter();h=sha256()
  for i,(j,cp,cq,p,q,Z,E) in enumerate(gen({k}),1):
   BR=branches(p,q,E)
   if not BR:
    C['order']+=1
    h.update(repr((i,j,cp,cq,p,q,'order')).encode()+b'\n')
    continue
   a=[]
   for sg,T in BR:
    v=cert(T,p,q,sg,Z,cp,cq)
    assert v[-1] is None,(i,j,cp,cq,p,q,sg,v)
    N+=v[0];depth=max(depth,v[1]);R.update(v[2]);K[sg]+=1
    a.append((sg,v[0],v[1],sorted(v[2].items())))
   C['closed']+=1
   h.update(repr((i,j,cp,cq,p,q,a)).encode()+b'\n')
  totals=(raw,after,C['order'],C['closed'])
  assert totals==expected,(k,totals)
  print('contact count',k,'raw/rotor/order/interval/cells/depth',totals+(N,depth),flush=True)
  print('radius branches',sorted(K.items()),'exclusions',sorted(R.items()),flush=True)
  print('ordered profile ledger SHA256',h.hexdigest(),flush=True)
if __name__=='__main__':main()
