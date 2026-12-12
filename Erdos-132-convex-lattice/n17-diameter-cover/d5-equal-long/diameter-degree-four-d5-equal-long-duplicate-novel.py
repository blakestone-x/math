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

R0=(Q(0),Q(0),Q(1))
R1=(Q(1,4),Q(1,4),Q(1,2))
samples=[(1,1,3)]
LO=(-1,-1,1)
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


U=(0,0,0,1)
O=[v+(0,) for v in D]
def tag(l):return O[l] if l>=0 else U
def scale(x,n):return tuple(y*n for y in x)
def tags(order,contact,nov):
 n=4-contact
 if not nov:
  for w in combinations(order,n):yield w+((6,) if contact else ())
 else:
  for w in combinations(order,n-1):
   for i in range(n):
    yield w[:i]+(-1,)+w[i:]+((6,) if contact else ())
def bounds(w,side,contact):
 a=w[:-1] if contact else w
 G=O[:3] if side==0 else O[:3][::-1]
 E=[]
 for k in range(len(a)-1):
  f=diff(tag(a[k+1]),tag(a[k]))
  E.extend((f,diff(G[k],f)))
 if contact:
  T=plus(tag(a[-1]),G[-1])
  E.extend((diff(T,O[5]),diff(T,U)))
 return E
def proj(C):
 lo,hi,E=[],[],[]
 for t in C:
  if t[-1]>0:lo.append(t)
  elif t[-1]<0:hi.append(t)
  else:E.append(t[:3])
 for l in lo:
  for h in hi:
   E.append(plus(scale(h,l[-1]),scale(l,-h[-1]))[:3])
 return tuple(sorted(set(E)))
def gen(rotor=True):
 for j,s in enumerate(samples):
  order=sorted((0,2,3,4,5),key=lambda k:dot(s,D[k]))
  B=[O[0],LO+(0,),U,(44,44,44,-21)]
  for cp,cq in ((0,0),(0,1),(1,0),(1,1)):
   for m in (2,):
    for p in tags(order,cp,True):
     for qq in tags(order,cq,True):
      q=qq[::-1]
      Z=B+bounds(p,0,cp)+bounds(qq,1,cq)
      if rotor:
       if cq:
        for i in (1,2,3):
         if 0<=p[i]<6 and dot(s,diff(D[p[i]],OFF[i]))<=0:
          Z.append(diff(plus(tag(p[0]),OFF[i]+(0,)),O[5]))
       if cp:
        for i in (0,1,2):
         p0=diff(D[5],OFF[i])
         if 0<=q[i]<6 and dot(s,diff(D[q[i]],p0))<=0:
          Z.append(diff(tag(q[-1]),OFF[i]+(0,)))
      E=proj(Z)
      P=phase(E)
      if P:yield j,cp,cq,p,q,Z,E
def branches(p,q,E):
 labels=[l for l in p if l in q]
 W=[diff(diff(OFF[p.index(m)],OFF[p.index(l)]),diff(OFF[q.index(l)],OFF[q.index(m)])) for l,m in combinations(labels,2)]
 ans=[]
 for sg in (1,-1,0):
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






def baseline(C,A,B,p,q,sg,Z,extra,dep):
 na=angle_box(C,A,B,Z)
 if na[0]>na[1]:return 11
 @lru_cache(None)
 def b(k):return cs(na if k<0 else interval(C,A,B,k))
 @lru_cache(None)
 def L(k):return I(1) if k==6 else mul2(sub(I(1),b(k)[0]))
 @lru_cache(None)
 def E(i,j):
  if i==j:return I(0),I(0)
  cs0,e=b(D.index(diff(OFF[max(i,j)],OFF[min(i,j)])))
  return sub(cs0,I(1)),negI(e) if i>j else e

 def nearband(v,m):return 10**6*v[0]>=(m-5000)*S and 10**6*v[1]<=(m+5000)*S
 if p==(4,-1,5,6) and q==(5,-1,4,3) and sg==0 and 1000*interval(C,A,B,0)[1]<=S:
  if all(nearband(L(k),267949) for k in (2,4,5)):return 25
 m,l=p.index(-1),q.index(-1)
 P=[None if i in (m,l) and not extra else sqrt_xy(L(u),L(v)) for i,(u,v) in enumerate(zip(p,q))]
 if any(P[i] is None for i in range(4) if extra or i not in (m,l)):return 0
 known=[i for i in range(4) if i not in (m,l)]
 a,c=(0,3) if extra else (known[0],known[-1])
 V=E(c,a);dr=L(D.index(diff(OFF[c],OFF[a])));Del=tuple(sub(x,y) for x,y in zip(P[c],P[a]))
 if not overlap(cnorm(Del),dr):return 1
 AV=cmul(P[a],V);O=tuple(sub(x,y) for x,y in zip(AV,Del))
 if not below(cmul(O,conj(V))[1],I(0)):return 2
 rp,rq=cnorm(O),cnorm((sub(O[0],V[0]),sub(O[1],V[1])))
 if not below(rp,dr) or not below(rq,dr):return 3
 if sg>0 and not below(rp,rq):return 4
 if sg<0 and not below(rq,rp):return 4
 if sg==0 and not overlap(rp,rq):return 4
 UU=mul(dr,L(-1));pts=[]
 for i in range(4):
  N=cadd(AV,cmul(Del,E(i,a)));pts.append(N)
  if i in (a,c):continue
  if not below(I(0),cmul(N,conj(V))[1]):return 5
  if P[i] is not None and not all(overlap(x,y) for x,y in zip(N,cmul(P[i],V))):return 5
  vp,vq=cnorm(N),cnorm((sub(N[0],V[0]),sub(N[1],V[1])))
  for v,k in ((vp,p[i]),(vq,q[i])):
   if k>=0:
    if not overlap(v,mul(dr,L(k))):return 6
   else:
    UU=meet(UU,v)
    if UU[0]>UU[1]:return 7
 if m==l:
  if not overlap(mul2(cmul(pts[m],conj(V))[0]),dr):return 9
 else:
  if not overlap(mul2(cmul(cadd(pts[m],pts[l]),conj(V))[0]),mul(dr,add(I(2),sub(L(p[l]),L(q[m]))))):return 9

 return -1
def cert(C,p,q,sg,Z,limit=30):
 stack=[(C,Q(1,2),Q(22,21),0)]
 n=0;depth=0;tags=Counter()
 while stack:
  T,A,B,d=stack.pop();n+=1;depth=max(depth,d)
  k=baseline(T,A,B,p,q,sg,Z,False,d)
  if k<0 and (p[0]<0 or q[0]<0 or p[-1]<0 or q[-1]<0):
   k=baseline(T,A,B,p,q,sg,Z,True,d)
  if k>=0:tags[k]+=1;continue
  if d==limit or n>=15000:return n,depth,tags,(T,A,B)
  x,y=T[0],T[1]
  if (B-A)**2>=sum((a-b)**2 for a,b in zip(x,y))*B*B:
   m=(A+B)/2;stack.extend(((T,A,m,d+1),(T,m,B,d+1)))
  else:
   m=tuple((a+b)/2 for a,b in zip(x,y))
   stack.extend((((x,m,m),A,B,d+1),((m,y,y),A,B,d+1)))
 return n,depth,tags,None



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



def robust_binary():
 # Exact expansion of the six-variable doubled Gram determinant about each label center.
 zero=(0,)*6
 def cadd(a,b):
  r=dict(a)
  for p,v in b.items():r[p]=r.get(p,0)+v
  return r
 def cmul(a,b):
  r={}
  for p,u in a.items():
   for q,v in b.items():
    k=plus(p,q);r[k]=r.get(k,0)+u*v
  return r
 def sc(a,k):return {p:k*v for p,v in a.items()}
 def pd(a,b,c,d,e,f):
  x,y,z=(sc(t,2) for t in (a,b,c))
  u,v,w=(cadd(cadd(i,j),sc(k,-1)) for i,j,k in ((a,b,d),(a,c,e),(b,c,f)))
  r=cadd(cmul(cmul(x,y),z),sc(cmul(cmul(u,v),w),2))
  for h,t in ((x,w),(y,v),(z,u)):r=cadd(r,sc(cmul(h,cmul(t,t)),-1))
  return r
 for c in product((1,4),repeat=6):
  A=[{zero:v,tuple(int(i==j) for j in range(6)):1} for i,v in enumerate(c)]
  P=pd(*A)
  assert sum(Q(abs(v),50**sum(p)) for p,v in P.items() if any(p)) < abs(P[zero])
 print('robust binary certificate: 64 four-point patterns fail',flush=True)


def main():
 band_cluster_certificates()
 robust_binary()
 raw=Counter(cp+cq for j,cp,cq,*_ in gen(False));after=Counter(cp+cq for j,cp,cq,*_ in gen())
 assert raw=={0:24,1:17,2:5} and after=={0:24,1:2,2:5}
 print('raw/rotor profiles by contact count',sorted(raw.items()),sorted(after.items()),flush=True)
 C=Counter();N=Counter();D=Counter();R=Counter();K=Counter()
 for i,(j,cp,cq,p,q,Z,E) in enumerate(gen(),1):
  k=cp+cq
  BR=branches(p,q,E)
  if not BR:
   C[k,'order']+=1
   continue
  for sg,T in BR:
   a=cert(T,p,q,sg,Z)
   assert a[-1] is None,(i,j,p,q,sg,a)
   N[k]+=a[0];D[k]=max(D[k],a[1]);R.update(a[2]);K[sg]+=1
   print('closed',i,j,cp,cq,p,q,sg,a[0],a[1],sorted(a[2].items()),flush=True)
  C[k,'closed']+=1
 assert C=={(0,'closed'):18,(0,'order'):6,(1,'closed'):2,(2,'order'):5}
 print('profiles',sorted(C.items()),'radius phases',sorted(K.items()),'cells',sorted(N.items()),'depth',sorted(D.items()),'exclusions',sorted(R.items()),flush=True)
if __name__=='__main__':main()
