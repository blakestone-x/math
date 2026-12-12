#!/usr/bin/env python3
# Exact integer-directed intervals, no floating point or external dependencies.
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter
D=[(1,0,0),(0,1,0),(0,0,1),(1,1,0),(0,1,1),(1,1,1)]
samples=[(2,4,5),(1,2,4),(4,2,5),(2,1,4),(1,4,2)]
samples += [s[::-1] for s in samples]
def plus(*vs):return tuple(sum(x) for x in zip(*vs))
def neg(v):return tuple(-x for x in v)
def diff(a,b):return plus(a,neg(b))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def cl(pol,q):
 out=[]
 for j,p in enumerate(pol):
  r=pol[(j+1)%len(pol)];a,b=dot(p,q),dot(r,q)
  if a>=0:out.append(p)
  if a*b<0:out.append(tuple((x*b-y*a)/(b-a) for x,y in zip(p,r)))
 return out
def poly(ineq):
 C=[(Q(1),Q(0),Q(0)),(Q(0),Q(1),Q(0)),(Q(0),Q(0),Q(1))]
 for q in ineq:
  if q==(0,0,0):return []
  C=cl(C,q)
  if not C:return []
 if len(C)<3:return []
 p=C[0]
 if not any((q[0]-p[0])*(r[1]-p[1])!=(q[1]-p[1])*(r[0]-p[0]) for q,r in combinations(C[1:],2)):return []
 return C
from math import gcd
from functools import lru_cache
O=[v+(0,) for v in D];U=(0,0,0,1)
def scale(a,k):return tuple(x*k for x in a)
def bounds(sig,side,c):
 gap=O[:3] if side==0 else O[:3][::-1]
 x=[O[j] if j>=0 else U for j in sig]
 K=[]
 for i,(a,b) in enumerate(zip(x,x[1:])):
  d=diff(b,a)
  K.append(d)
  K.append(diff(gap[i],d))
 if c:
  T=plus(x[-1],gap[-1]);K.extend((diff(T,O[-1]),diff(T,U)))
 return tuple(K)
def norm(v):
 g=0
 for i in v:g=gcd(g,i)
 return tuple(x//g for x in v) if g else v
def proj(C):
 lo,hi,E=[],[],[]
 for t in C:
  if t[-1]>0:lo.append(t)
  elif t[-1]<0:hi.append(t)
  else:E.append(t[:3])
 for l in lo:
  for h in hi:
   E.append(plus(scale(h,l[-1]),scale(l,-h[-1]))[:3])
 return tuple(sorted(set(map(norm,E))))
bounded=[U,(44,44,44,-21)]

OFF=[(0,0,0),D[0],D[3],D[5]]



def gen(rotor=True):
 for j,s in enumerate(samples):
  order=sorted(range(6),key=lambda k:dot(s,D[k]))
  B=[diff(O[v],O[u]) for u,v in zip(order,order[1:])]+bounded
  for w in combinations(order,3):
   for mi in (1,2,3):
    p=w[:mi]+(-1,)+w[mi:]
    C=bounds(p,0,0)
    for v in combinations(order,2):
     for t in range(3):
      if 3-t==mi:continue
      qq=v[:t]+(-1,)+v[t:]
      q=(qq+(6,))[::-1]
      Z=list(C)+list(bounds(qq,1,1))+B
      if rotor:
       for k in (1,2,3):
        if p[k]>=0 and dot(s,D[p[k]])<=dot(s,OFF[k]):
         Z.append(diff(plus(O[p[0]],OFF[k]+(0,)),O[-1]))
      E=proj(Z);P=poly(E)
      if P:yield j,p,q,P,Z,E
def eqpoly(P,E,W):
 C=list(P)
 for w in W:
  C=cl(C,w)
  if not C:return []
  C=cl(C,neg(w))
  if not C:return []
 if any(all(dot(v,w)==0 for v in C) for w in E):return []
 return C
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



def tag(l):return O[l] if 0<=l<6 else U
def branches(j,p,q,C,Z,E):
 labels=[l for l in p if l in q]
 W=[diff(diff(OFF[p.index(m)],OFF[p.index(l)]),diff(OFF[q.index(l)],OFF[q.index(m)]))
    for l,m in combinations(labels,2)]
 # sg=1 means rP<rQ. If C=Q has smaller/equal radius then q[k]>p[i] at any
 # mirrored offset sQ(k)>=sP(i); only fixed nonnegative offset order is used here.
 H=[]
 J=[]
 for i,k in product(range(4),repeat=2):
  if q[k]==6:continue
  g=diff(D[-1],plus(OFF[i],OFF[k]))
  if all(dot(v,g)>=0 for v in C):
   H.append(diff(tag(q[k]),tag(p[i])))
  elif p[i]==q[k] or (min(p[i],q[k])>=0 and dot(samples[j],D[q[k]])<=dot(samples[j],D[p[i]])):
   J.append(neg(g))
 ans=[]
 for sg in (1,-1):
  K=Z+(H if sg<0 else [])
  F=list(proj(K))+([*J] if sg<0 else [])
  T=poly(F+[w if sg>0 else neg(w) for w in W])
  if T:ans.append((sg,T,K))
 if not any(sg==-1 for sg,_,_ in ans):
  K=Z+H;F=list(proj(K))+J;T=poly(F)
  if T:
   T=eqpoly(T,F,W)
   if T:ans.append((0,T,K))
 return ans
def parts(P):
 def area(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
 T=[(P[0],P[i],P[i+1]) for i in range(1,len(P)-1) if area(P[0],P[i],P[i+1])]
 if T:return T
 key=lambda uv:sum((x-y)**2 for x,y in zip(*uv))
 a,b=max(combinations(P,2),key=key) if len(P)>1 else (P[0],P[0])
 return [(a,b,b)]
def rtest(O0,V,D0,L,U,sg):
 O1=sub(O0[0],V[0]),sub(O0[1],V[1])
 rp,rq=cnorm(O0),cnorm(O1)
 if not below(rp,D0) or not below(rq,D0):return False
 if sg==1 and not below(rp,rq):return False
 if sg==-1 and not below(rq,rp):return False
 if sg==0 and not overlap(rp,rq):return False
 if not below(cmul(O0,conj(V))[1],I(0)):return False
 pal=[mul(D0,L(j)) for j in range(6)]+[U]
 return all(any(overlap(a,b) for b in pal) for a in (rp,rq))
def scaleI(a,k):return k*a[0],k*a[1]

def radial_pair_test(p,q,E,O0,V,dr,L,U,sg,N):
 if dr[0]<=0:return True
 rp=cnorm(O0); rq=cnorm((sub(O0[0],V[0]),sub(O0[1],V[1])))
 vals=[(L(i),mul(L(i),dr)) for i in range(6)]+[(divid(U,dr),U)]
 us=[a for a,aa in vals if overlap(rp,aa)]
 vs=[b for b,bb in vals if overlap(rq,bb)]
 # A0_x = S_old/2 when QA0 is unit.
 ax=half(L(p[0]));A0=(ax,nice_sqrt(sub(L(p[0]),sq(ax))))
 for a,b in product(us,vs):
  if sg>0 and not below(a,b):continue
  if sg<0 and not below(b,a):continue
  if sg==0 and not overlap(a,b):continue
  W=sqrt_xy(a,b)
  if W is None:continue
  W=(W[0],negI(W[1]))
  if not overlap(normdiff(A0,W),I(1)):continue
  if not all(overlap(x,y) for x,y in zip(O0,cmul(W,V))):continue
  WW=(sub(A0[0],W[0]),sub(A0[1],W[1]))
  UU=divid(U,dr);good=True
  for i in (1,2,3):
   F=cadd(A0,cmul(WW,E(i,0)))
   if not all(overlap(x,y) for x,y in zip(N[i],cmul(F,V))):good=False;break
   for tag,value in ((p[i],cnorm(F)),(q[i],normdiff(F,(I(1),I(0))))):
    if tag<0:
     UU=meet(UU,value)
     if UU[0]>UU[1]:good=False;break
    elif not overlap(L(tag),value):good=False;break
   if not good:break
  if good:return True
 return False
def full_baseline(C,A,B,p,q,sg,dep,ineq,extra):
 na=angle_box(C,A,B,ineq)
 if na[0]>na[1]:return 24
 @lru_cache(None)
 def a(j):return interval(C,A,B,j)
 @lru_cache(None)
 def b(j):return cs(na if j<0 else a(j))
 @lru_cache(None)
 def L(j):return I(1) if j==6 else mul2(sub(I(1),b(j)[0]))
 @lru_cache(None)
 def E(i,j):
  if i==j:return I(0),I(0)
  cs0,e=b(D.index(diff(OFF[max(i,j)],OFF[min(i,j)])))
  return sub(cs0,I(1)),negI(e) if i>j else e
 mi,mj=p.index(-1),q.index(-1)
 P=[None]*4
 for i in range(4):
  if i in (mi,mj) and not extra:continue
  P[i]=sqrt_xy(L(p[i]),L(q[i]))
  if P[i] is None:return 0
 # Direct unit triangle at the contacting anchor.
 A0=sub(I(1),b(p[0])[0]),b(p[0])[1]
 P[0]=A0 if P[0] is None else (meet(A0[0],P[0][0]),meet(A0[1],P[0][1]))
 if any(T[0]>T[1] for T in P[0]):return 0
 bi,b0=(0,3) if extra else tuple(i for i in range(4) if i not in (mi,mj))
 V=E(b0,bi);dr=L(D.index(diff(OFF[b0],OFF[bi])));Del=tuple(sub(x,y) for x,y in zip(P[b0],P[bi]))
 if not overlap(cnorm(Del),dr):return 1
 AV=cmul(P[bi],V);O0=tuple(sub(x,y) for x,y in zip(AV,Del))
 if not below(cmul(O0,conj(V))[1],I(0)):return 2
 if sg==0 and not overlap(mul2(cmul(O0,conj(V))[0]),dr):return 3
 N=[cadd(AV,cmul(Del,E(i,bi))) for i in range(4)]
 U=mul(dr,L(-1))
 if not overlap(mul2(cmul(cadd(N[mi],N[mj]),conj(V))[0]),mul(dr,add(I(2),sub(L(p[mj]),L(q[mi]))))):return 9
 for i in range(4):
  if not below(I(0),cmul(N[i],conj(V))[1]):return 4
  if i not in (bi,b0) and P[i] is not None:
   if not all(overlap(x,y) for x,y in zip(N[i],cmul(P[i],V))):return 5
  vp,vq=cnorm(N[i]),cnorm((sub(N[i][0],V[0]),sub(N[i][1],V[1])))
  for d,l in [(vp,p[i]),(vq,q[i])]:
   if l<0:
    U=meet(U,d)
    if U[0]>U[1]:return 6
   elif i not in (bi,b0) and not overlap(d,mul(dr,L(l))):return 7
 if not rtest(O0,V,dr,L,U,sg):return 8
 if dep>=10 and not radial_pair_test(p,q,E,O0,V,dr,L,U,sg,N):return 11
 
 if (all(16*L(k)[0]>=9*S for k in (1,3,4,5)) and
     all(16*L(k)[1]<=S for k in (0,2)) and 16*U[0]>=9*dr[1]):
  return 25
 if (p[:3]==(0,1,-1) and q==(6,5,4,-1)
     and all(16*L(k)[0]>=9*S for k in (2,4,5))
     and 10000*max(a(0)[1],a(1)[1])<=S and 10000*b(5)[0][1]<=5003*S):
  return 26

 return -1
def subdiv(C,A,B):
 def dist2(i,j):return sum((x-y)**2 for x,y in zip(C[i],C[j]))
 i,j=max(combinations(range(3),2),key=lambda z:dist2(*z))
 if (B-A)**2>=dist2(i,j)*B*B:
  mid=(A+B)/2
  return ((C,A,mid),(C,mid,B))
 mid=tuple((x+y)/2 for x,y in zip(C[i],C[j]))
 if not area(C[0],C[1],C[2]):return (((C[i],mid,mid),A,B),((mid,C[j],C[j]),A,B))
 U=list(C);W=list(C);U[i]=mid;W[j]=mid
 return ((tuple(U),A,B),(tuple(W),A,B))
def area(a,b,c):
 return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])


def certify(C,p,q,sg,ineq,limit=44):
 stack=[(T,Q(1,2),Q(22,21),0) for T in parts(C)]
 n=maxd=0;why=Counter()
 while stack:
  U,A,B,d=stack.pop();n+=1;maxd=max(maxd,d)
  k=full_baseline(U,A,B,p,q,sg,d,ineq,False)
  if k<0:k=full_baseline(U,A,B,p,q,sg,d,ineq,True)
  if k>=0:why[k]+=1;continue
  if d==limit or n>=40000:return n,maxd,why,(U,A,B)
  stack.extend((*r,d+1) for r in subdiv(U,A,B))
 return n,maxd,why,None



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
old=[list(combinations(range(k),3)) for k in (3,4,5)]


def pattern(pal):
 m=len(pal)
 good=set()
 for w in product(range(m),repeat=6):
  d=det_dt(*(pal[k] for k in w))
  if d[0]<=0<=d[1]:good.add(w)
 E={}
 def df(k):
  if k==6:return True
  for xs in product(range(m),repeat=k):
   for i,j,l in old[k-3]:
    if (E[i,j],E[i,l],xs[i],E[j,l],xs[j],xs[l]) not in good:break
   else:
    for i,t in enumerate(xs):E[i,k]=t
    if df(k+1):return True
  return False
 for a,b,c in combinations(range(m+2),3):
  E[0,1],E[0,2],E[1,2]=a,b-1,c-2
  if df(3):return len(good),tuple(E[e] for e in combinations(range(6),2))
 return len(good),None

def robust_four():
 bands=((100000,100000),(299000,301000),(745000,748000),(1117000,1122000))
 n,r=pattern(bands)
 assert n==435 and r is None
 print('robust four-distance certificate: 435 allowed local patterns, no six-point labeling',flush=True)

def main():
 classical_two_distance_certificate()
 robust_four()
 raw=Counter((p.index(-1),q.index(-1)) for j,p,q,*_ in gen(False))
 post=Counter((p.index(-1),q.index(-1)) for j,p,q,*_ in gen())
 assert (raw[2,1],raw[2,3],post[2,1],post[2,3])==(212,91,164,53)
 print('P A2 contraction/rotor counts by Q slot',[(k,raw[2,k],post[2,k]) for k in (1,3)],flush=True)
 order=Counter();closed=Counter();cells=Counter();depth=Counter();tags=Counter();side=Counter()
 for i,(j,p,q,C,Z,E) in enumerate(gen(),1):
  if p.index(-1)!=2:continue
  k=q.index(-1)
  br=branches(j,p,q,C,Z,E)
  if not br:
   order[k]+=1
   print('order',i,j,p,q,flush=True)
   continue
  for sg,U,K in br:
   a=certify(U,p,q,sg,K)
   assert a[-1] is None,(i,j,p,q,sg,a)
   print('closed',i,j,p,q,sg,a[0],a[1],sorted(a[2].items()),flush=True)
   cells[k]+=a[0];depth[k]=max(depth[k],a[1]);tags.update(a[2]);side[sg]+=1
  closed[k]+=1
 assert order=={1:73} and closed=={1:91,3:53}
 print('shared-span/radius exclusions',sorted(order.items()),'exact closures',sorted(closed.items()),flush=True)
 print('cells by Q slot',sorted(cells.items()),'depths',sorted(depth.items()),
       'radius branches',sorted(side.items()),'exclusions',sorted(tags.items()),flush=True)
if __name__=='__main__':main()
