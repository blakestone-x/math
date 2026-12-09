#!/usr/bin/env python3
# Exact integer-directed intervals, no floating point or external dependencies.
from fractions import Fraction as Q
from itertools import combinations
from collections import Counter
D=[(1,0,0),(0,1,0),(0,0,1),(1,1,0),(0,1,1),(1,1,1)]
N=['x','y','z','x+y','y+z','x+y+z']
samples=[(2,4,5),(1,2,4),(4,2,5),(2,1,4),(1,4,2)]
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
def endpoint(ids,side):
 if side==0:x,y,z=D[:3]
 else:z,y,x=D[:3]
 a,b,c=(D[j] for j in ids)
 return [diff(x,diff(b,a)),diff(y,diff(c,b)),diff(plus(c,z),D[-1])]

from itertools import product
from math import gcd
from functools import lru_cache
O=[x+(0,) for x in D];U=(0,0,0,1)
def scale(a,k):return tuple(x*k for x in a)
def tags(order,c):
 n=4-c
 for a in combinations(order,n):yield a
 for a in combinations(order,n-1):
  for i in range(n):yield a[:i]+(-1,)+a[i:]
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
@lru_cache(None)
def haspoly(E):return bool(poly(E))
bounded=[U,(44,44,44,-21)]
from math import factorial
import sys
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
def ok(a):return a[0]<=0<=a[1]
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
def cosI(a):
 l,u=a
 return trig_1(u,0)[0],trig_1(l,0)[1]
def interval(C,A,B,j):
 d0=[dot(x,D[j]) for x in C]
 lo=min(d0)*A*S;hi=max(d0)*B*S
 return lo.numerator//lo.denominator,ce(hi.numerator,hi.denominator)

from math import isqrt
from itertools import product
def half(a):return a[0]//2,ce(a[1],2)
def sqrti(a):
 lo=isqrt(max(a[0],0)*S);u=max(a[1],0)*S;r=isqrt(u)
 return lo,r+(r*r<u)
def conj(a):return a[0],negI(a[1])
def eq2(a,b):return ok(sub(a,b))
def below(a,b):return a[0]<=b[1]
def getxy(s,t):
 x=half(add(I(1),sub(s,t)))
 ysq=[sub(s,sq(x)),sub(t,sq(sub(I(1),x))),
      half(half(sub(sub(mul2(add(s,t)),I(1)),sq(sub(s,t)))))]
 lo=max(a[0] for a in ysq);hi=min(a[1] for a in ysq)
 if hi<0:return None
 assert lo<=hi
 return x,sqrti((lo,hi))

def gen():
 for j,ss in enumerate(samples):
  order=sorted(range(6),key=lambda k:dot(ss,D[k]))
  B=[diff(O[v],O[u]) for u,v in zip(order,order[1:])]+bounded
  pa=[(x,bounds(x,0,1)) for x in tags(order,1)]
  qb=[(x,bounds(x,1,1)) for x in tags(order,1)]
  for p,C in pa:
   for q,H in qb:
    if not (-1 in p and -1 in q):continue
    if (p[0]<0)+(q[0]<0)!=1:continue
    T=poly(proj(list(C)+list(H)+B))
    if T:yield j,p+(6,),(q+(6,))[::-1],T,tuple(list(C)+list(H)+B),proj(list(C)+list(H)+B)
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
def calc_near(V,ch,dr,side):
 cc,ss=V
 # A known endpoint lies at unit distance from one baseline vertex.
 # The unknown side anchor lies on the other unit circle.
 if side==0: # novel A0: known A3=e^(i beta)
  HH=(sub(cc,I(1)),ss)
 else: # novel A3: known A0=1-e^(-i alpha)
  HH=(sub(I(1),cc),ss)
 KK=half(sub(add(I(1),ch),dr))
 R=sub(ch,sq(KK))
 if R[1]<0:return None
 if ch[0]<=0:return False
 TT=nice_sqrt(R)
 if side==0:
  Z=cmul(HH,(KK,TT))
  return (add(I(1),divid(Z[0],ch)),divid(Z[1],ch))
 Z=cmul(HH,(KK,negI(TT)))
 return divid(Z[0],ch),divid(Z[1],ch)

def reject(C,A,B,p,q,dep,ineq):
 na=angle_box(C,A,B,ineq)
 if na[0]>na[1]:return 24
 @lru_cache(None)
 def b(j):return cs(na if j<0 else interval(C,A,B,j))
 @lru_cache(None)
 def L(j):
  if j==6:return I(1)
  return mul2(sub(I(1),b(j)[0]))
 ca,sa=b(p[0]);cb,sb=b(q[-1]);cd,sd=b(5)
 A0=sub(I(1),ca),sa;A3=cb,sb
 V=sub(cd,I(1)),negI(sd);dr=L(5)
 side=0 if p[0]<0 else 1
 known=(cb,sb) if side==0 else (ca,sa)
 ch=L(q[-1] if side==0 else p[0])
 near=calc_near(known,ch,dr,side)
 if near is None:return 24
 if near:
  if side==0:
   A0=tuple(meet(k,l) for k,l in zip(A0,near))
   if any(k[0]>k[1] for k in A0):return 24
  else:
   A3=tuple(meet(k,l) for k,l in zip(A3,near))
   if any(k[0]>k[1] for k in A3):return 24
 Del=sub(A3[0],A0[0]),sub(A3[1],A0[1])
 if not overlap(cnorm(Del),dr):return 0
 A0V=cmul(A0,V)
 O0=sub(A0V[0],Del[0]),sub(A0V[1],Del[1])
 O1=sub(O0[0],V[0]),sub(O0[1],V[1])
 if not below(cnorm(O0),dr):return 1
 if not below(cnorm(O1),dr):return 2
 if not below(cmul(O0,conj(V))[1],I(0)):return 3
 tags=(p,q)
 z=cnorm(A0) if side==0 else normdiff(A3,(I(1),I(0)))
 z=meet(z,L(-1))
 if z[0]>z[1]:return 24
 unknown=mul(dr,z);internal=[]
 for i,j in enumerate([0,3],start=1):
  ci,si=b(j);E=sub(ci,I(1)),negI(si);M=cadd(A0V,cmul(Del,E));internal.append(M)
  if not below(I(0),cmul(M,conj(V))[1]):return 4
  if not overlap(mul2(cmul(M,conj(V))[0]),mul(dr,add(I(1),sub(L(p[i]),L(q[i]))))):return 5
  ds=(cnorm(M),cnorm((sub(M[0],V[0]),sub(M[1],V[1]))))
  for k,I0 in enumerate(tags):
   assert I0[i]>=0
   if not overlap(ds[k],mul(dr,L(I0[i]))):return 6+2*(i-1)+k
 assert unknown is not None
 vals=[mul(dr,L(j)) for j in range(6)]+[unknown]
 if not any(overlap(cnorm(O0),x) for x in vals):return 11
 if not any(overlap(cnorm(O1),x) for x in vals):return 12
 if dep>=23:return extend(C,A,B,p,q,L,V,dr,O0,A0,A3,internal,unknown)
 return -1

def sqrt_xy(a,b):
 t=half(add(I(1),sub(a,b)))
 z0=sub(a,sq(t));z1=sub(b,sq(sub(I(1),t)))
 z2=half(half(sub(sub(mul2(add(a,b)),I(1)),sq(sub(a,b)))))
 r=meet(meet(z0,z1),z2)
 if r[1]<0:return None
 assert r[0]<=r[1]
 return t,nice_sqrt(r)

OFF=[(0,0,0),D[0],D[3],D[5]]
def shared_signed(p,q,E):
 labels=[l for l in p if l in q]
 W=[]
 for a,b in combinations(labels,2):
  W.append(diff(diff(OFF[p.index(b)],OFF[p.index(a)]),diff(OFF[q.index(a)],OFF[q.index(b)])))
 return poly(list(E)+(W if p[0]<0 else [neg(v) for v in W]))
def complex_diff(a,b):return tuple(sub(v,w) for v,w in zip(a,b))
def sumcheck(N,V,dr,L,p,q):
 if p[0]<0:
  i=q.index(-1)
  expect=add(I(1),L(p[i]))
  NC=cadd(N[0],N[i])
 else:
  i=p.index(-1)
  expect=sub(I(3),L(q[i]))
  NC=cadd(N[3],N[i])
 return overlap(mul2(cmul(NC,conj(V))[0]),mul(dr,expect))
def radial(O0,V,dr,L,U,p):
 O1=complex_diff(O0,V)
 rp,rq=cnorm(O0),cnorm(O1)
 if not below(rp,dr) or not below(rq,dr):return False
 if p[0]<0:
  if not below(rp,rq):return False
 elif not below(rq,rp):return False
 if not below(cmul(O0,conj(V))[1],I(0)):return False
 Ls=[mul(dr,L(j)) for j in range(6)]+[U]
 return all(any(overlap(r,l) for l in Ls) for r in (rp,rq))
def scaleI(a,k):return k*a[0],k*a[1]
def bound_chamber_one_extra(a,b,dr,Del,O1,roQ,p,q):
 if p!=(0,1,-1,6) or q[:3]!=(6,5,4):return False
 Sn=sq(b(4)[1]);D2Sn=mul(sq(dr),Sn);Z=sub(dr,roQ);Z=(max(0,Z[0]),max(0,Z[1]))
 G=add(scaleI(mul(mul(Z,dr),Sn),24),scaleI(sq(Z),9))
 cos4,sin4=cs(half(a(0)))
 X=cmul(cmul((negI(O1[0]),negI(O1[1])),conj(Del)),(cos4,sin4))[0]
 R2=sub(add(roQ,scaleI(mul(sq(cos4),dr),4)),scaleI(mul(cos4,X),4))
 return not below(mul(sub(scaleI(D2Sn,36),G),R2),scaleI(mul(D2Sn,dr),36))


def boundary(C,A,B,L,dr,U,Del,O0,p,q,V):
 @lru_cache(None)
 def a(j):return interval(C,A,B,j)
 @lru_cache(None)
 def b(j):return cs(a(j))
 O1=complex_diff(O0,V);rp,rq=cnorm(O0),cnorm(O1)
 def scaleI(a,k):return k*a[0],k*a[1]
 if p==(0,1,-1,6) and q==(6,5,4,-1):
  Sn=sq(b(4)[1])
  if not below(mul(dr,Sn),scaleI(rq,4)):return 26
  if bound_chamber_one_extra(a,b,dr,Del,O1,rq,p,q):return 27
 if p==(0,2,-1,6) and q==(6,5,4,-1):
  if (all(16*L(j)[0]>=9*S for j in (1,3,4,5)) and
      all(16*L(j)[1]<=S for j in (0,2)) and 16*U[0]>=9*dr[1]):
   return 25
 if p==(-1,4,5,6) and q in ((6,5,-1,1),(6,5,-1,3)):
  if (all(16*L(j)[0]>=9*S for j in (2,4,5)) and
      all(16*L(j)[1]<=S for j in (0,1,3)) and 16*U[0]>=9*dr[1] and
      1000*max(a(0)[1],a(1)[1])<=S and 2*b(4)[1][0]>=S):
   # The novel label is also the far-from-Q chord to A2:
   # ceil/floor interval bound on its length by the small Q--A3 edge.
   low=nice_sqrt(L(2))[0]-nice_sqrt(L(q[-1]))[1]
   # In the O frame Re P >= r_P sin(delta), so
   # r_P * (2 sin(delta)-1) <= 1 - |P-A0|^2.
   dn=2*b(5)[1][0]-S
   if 62500*rp[1]<=dr[0] or (low>0 and dn>0 and 250*(S*S-low*low)<=dn*S):
    return 28
 return -1

def buildN(C,A,B,p,q,dep,ineq,extreme):
 na=angle_box(C,A,B,ineq)
 if na[0]>na[1]:return 24
 @lru_cache(None)
 def b(j):return cs(na if j<0 else interval(C,A,B,j))
 @lru_cache(None)
 def L(j):
  if j==6:return I(1)
  return mul2(sub(I(1),b(j)[0]))
 @lru_cache(None)
 def E(i,j):
  if i==j:return I(0),I(0)
  off=diff(OFF[max(i,j)],OFF[min(i,j)])
  k=D.index(off);a,b0=b(k)
  return sub(a,I(1)),negI(b0) if i>j else b0
 R=[None]*4
 if extreme:
  ca,sa=b(p[0]);cb,sb=b(q[-1]);cd,sd=b(5);dr=L(5)
  R[0]=sub(I(1),ca),sa;R[3]=cb,sb
  V=sub(cd,I(1)),negI(sd)
  side=0 if p[0]<0 else 1
  known=(cb,sb) if side==0 else (ca,sa)
  ch=L(q[-1] if side==0 else p[0])
  near=calc_near(known,ch,dr,side)
  if near is None:return 24
  if near:
   j=0 if side==0 else 3
   R[j]=tuple(meet(a,b) for a,b in zip(R[j],near))
   if any(a[0]>a[1] for a in R[j]):return 24
  bi,bj=0,3
 else:
  bi,bj=[i for i in range(4) if p[i]>=0 and q[i]>=0]
  R[bi]=sqrt_xy(L(p[bi]),L(q[bi]));R[bj]=sqrt_xy(L(p[bj]),L(q[bj]))
  if R[bi] is None or R[bj] is None:return 0
  V=E(bj,bi);dr=L(D.index(diff(OFF[bj],OFF[bi])))
 Del=complex_diff(R[bj],R[bi])
 if not overlap(cnorm(Del),dr):return 1
 bv=cmul(R[bi],V); O0=complex_diff(bv,Del)
 if not below(cnorm(O0),dr) or not below(cnorm(complex_diff(O0,V)),dr):return 2
 if not below(cmul(O0,conj(V))[1],I(0)):return 3
 N=[cadd(bv,cmul(Del,E(k,bi))) for k in range(4)]
 if not sumcheck(N,V,dr,L,p,q):return 4
 U=mul(dr,L(-1))
 for i in range(4):
  if i in (bi,bj):continue
  if not below(I(0),cmul(N[i],conj(V))[1]):return 5
  vp,vq=cnorm(N[i]),cnorm(complex_diff(N[i],V))
  if min(p[i],q[i])>=0:
   if not overlap(mul2(cmul(N[i],conj(V))[0]),mul(dr,add(I(1),sub(L(p[i]),L(q[i]))))):return 6
  for val,l in ((vp,p[i]),(vq,q[i])):
   if l<0:
    U=meet(U,val)
    if U[0]>U[1]:return 7
   elif not overlap(val,mul(dr,L(l))):return 8
 for k,Y in enumerate((p,q)):
  i=Y.index(-1)
  lo,hi=(Y[i-1],Y[i+1]) if k==0 and i>0 else (Y[i+1],Y[i-1]) if k==1 and i<3 else (None,Y[1] if k==0 else Y[2])
  if lo is not None and not below(mul(dr,L(lo)),U):return 9
  if not below(U,mul(dr,L(hi))):return 10
 if not radial(O0,V,dr,L,U,p):return 11
 if extreme:
  ans=boundary(C,A,B,L,dr,U,Del,O0,p,q,V)
  if ans>=0:return ans
 if dep>=22 and dr[0]>0:
  def at(k):return R[k] if R[k] is not None else from_scaled(N[k],V,dr)
  return extend(C,A,B,p,q,L,V,dr,O0,at(0),at(3),N[1:3],U)
 return -1
def subdiv(C,A,B):
 def dist2(i,j):return sum((x-y)**2 for x,y in zip(C[i],C[j]))
 i,j=max(combinations(range(3),2),key=lambda z:dist2(*z))
 if (B-A)**2>=dist2(i,j)*B*B:
  mid=(A+B)/2
  return ((C,A,mid),(C,mid,B))
 mid=tuple((x+y)/2 for x,y in zip(C[i],C[j]));U=list(C);W=list(C);U[i]=mid;W[j]=mid
 return ((tuple(U),A,B),(tuple(W),A,B))
def area(a,b,c):
 return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
def certify(C,p,q,flags,ineq,limit=48):
 stack=[((C[0],C[i],C[i+1]),Q(3,5) if flags==(1,1) else Q(1,2),Q(22,21),0)
        for i in range(1,len(C)-1) if area(C[0],C[i],C[i+1])]
 n=maxd=0;why=Counter()
 while stack:
  U,A,B,d=stack.pop();n+=1;maxd=max(maxd,d)
  k=buildN(U,A,B,p,q,d,ineq,False)
  if k<0:k=buildN(U,A,B,p,q,d,ineq,True)
  if k>=0:why[k]+=1;continue
  if d==limit or n>=80000:return n,maxd,why,(U,A,B)
  stack.extend((*x,d+1) for x in subdiv(U,A,B))
 return n,maxd,why,None



def shared_signed(p,q,E):
 labels=[l for l in p if l in q]
 W=[]
 for a,b in combinations(labels,2):
  W.append(diff(diff(OFF[p.index(b)],OFF[p.index(a)]),diff(OFF[q.index(a)],OFF[q.index(b)])))
 return poly(list(E)+(W if p[0]<0 else [neg(v) for v in W]))
def main():
 H=Counter();B=0;M=0;types=Counter()
 for ii,(j,p,q,C,Z,E) in enumerate(gen(),1):
  if len(sys.argv)>1 and j not in set(map(int,sys.argv[1:])):continue
  X=shared_signed(p,q,E)
  if not X:print('span',ii,j,p,q,flush=True);H[j,'span']+=1;continue
  ans=certify(X,p,q,(1,1),Z)
  assert ans[-1] is None,(ii,ans)
  M=max(M,ans[1]);types.update(ans[2])
  print('row',ii,j,p,q,ans,flush=True)
  H[j,'done' if ans[-1] is None else 'remain']+=1;B+=ans[0]
 if len(sys.argv)==1:
  assert [H[j,'done'] for j in range(5)]==[11,8,0,0,17]
  assert [H[j,'span'] for j in range(5)]==[1,2,0,0,7]
 print('mixed profile outcomes',sorted(H.items()),'cells',B,'depth',M,'exclusions',sorted(types.items()),flush=True)
if __name__=='__main__':main()
