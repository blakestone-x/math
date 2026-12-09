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
    if min(p[0],q[0])<0:continue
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


OFF=[(0,0,0),D[0],D[3],D[5]]
def shared(p,q,E):
 labels=[l for l in p if l in q]
 d=diff(D[-1],plus(OFF[p.index(-1)],OFF[q.index(-1)]))
 s0=current[0]
 SG=1 if dot(s0,d)>0 else -1
 assert dot(s0,d)
 W=[]
 for a,b in combinations(labels,2):
  W.append(diff(diff(OFF[p.index(b)],OFF[p.index(a)]),diff(OFF[q.index(a)],OFF[q.index(b)])))
 return poly(list(E)+(W if SG>0 else [neg(v) for v in W])),SG

def scaleI(a,k):return k*a[0],k*a[1]
def nearband(v,mid):
 return 10**6*v[0]>=(mid-5000)*S and 10**6*v[1]<=(mid+5000)*S
def boundary(a,b,L,D0,U,RP,RQ,p,q):
 if p==(0,2,-1,6) and q in ((6,5,-1,1),(6,5,-1,3)):
  if (all(16*L(j)[0]>=9*S for j in (1,3,4,5)) and
      all(16*L(j)[1]<=S for j in (0,2)) and 16*U[0]>=9*D0[1]):return 25
 if p==(2,4,-1,6) and q==(6,5,-1,3):
  if (all(16*L(j)[0]>=9*S for j in (2,4,5)) and
      all(16*L(j)[1]<=S for j in (0,1,3)) and 16*U[0]>=9*D0[1] and
      1000*max(a(0)[1],a(1)[1])<=S and 2*b(2)[1][0]>=S):
   dn=2*b(5)[1][0]-S
   if 62500*RP[1]<=D0[0] or (dn>0 and 250*(S-L(2)[0])<=dn):return 26
 if current[0]==samples[3] and p==(4,-1,5,6) and q in ((6,-1,4,0),(6,-1,4,3)):
  if not below(mul(D0,sq(b(4)[1])),scaleI(RP,4)):return 27
 if p==(4,-1,5,6) and q in ((6,-1,3,0),(6,-1,1,0)):
  if (16*L(0)[1]<=S and all(nearband(L(j),267949) for j in (1,2,3)) and
      all(nearband(L(j),1000000) for j in (4,5)) and 200*U[0]>=199*D0[1]):
   return 28
 if p==(3,4,-1,6) and q==(6,-1,3,1):
  if (all(16*L(j)[1]<=S for j in (0,2)) and all(nearband(L(j),381966) for j in (1,3,4,5))
      and 200*U[0]>=199*D0[1] and all(20*x[0]>=7*D0[1] and 50*x[1]<=21*D0[0] for x in (RP,RQ))):
   return 29
 return -1

def reject(C,A,B,p,q,sg,dep,ineq):
 na=angle_box(C,A,B,ineq)
 if na[0]>na[1]:return 24
 @lru_cache(None)
 def a(j):return interval(C,A,B,j)
 @lru_cache(None)
 def b(j): return cs(na if j<0 else a(j))
 @lru_cache(None)
 def L(j):return I(1) if j==6 else mul2(sub(I(1),b(j)[0]))
 ca,sa=b(p[0]);cb,sb=b(q[-1]);cd,sd=b(5)
 A0=sub(I(1),ca),sa
 Del=sub(cb,A0[0]),sub(sb,A0[1]);A3=(cb,sb)
 V=sub(cd,I(1)),negI(sd);D0=L(5)
 if not overlap(cnorm(Del),D0):return 0
 A0V=cmul(A0,V)
 O0=(sub(A0V[0],Del[0]),sub(A0V[1],Del[1]))
 O1=(sub(O0[0],V[0]),sub(O0[1],V[1]))
 RP,RQ=cnorm(O0),cnorm(O1)
 if not below(RP,D0) or not below(RQ,D0):return 1
 if sg>0 and not below(RP,RQ):return 2
 if sg<0 and not below(RQ,RP):return 2
 if not below(cmul(O0,conj(V))[1],I(0)):return 3
 N=[];U=mul(D0,L(-1))
 for k,j in enumerate((0,3),start=1):
  ci,si=b(j)
  M=cadd(A0V,cmul(Del,(sub(ci,I(1)),negI(si))));N.append(M)
  if not below(I(0),cmul(M,conj(V))[1]):return 4
  if min(p[k],q[k])>=0:
   if not overlap(mul2(cmul(M,conj(V))[0]),mul(D0,add(I(1),sub(L(p[k]),L(q[k]))))):return 5
  for val,tag in ((cnorm(M),p[k]),(cnorm((sub(M[0],V[0]),sub(M[1],V[1]))),q[k])):
   if tag<0:
    U=meet(U,val)
    if U[0]>U[1]:return 6
   elif not overlap(val,mul(D0,L(tag))):return 7
 i,j=p.index(-1),q.index(-1)
 if i==j:
  if not overlap(mul2(cmul(N[i-1],conj(V))[0]),D0):return 8
 else:
  M=cadd(N[i-1],N[j-1])
  if not overlap(mul2(cmul(M,conj(V))[0]),mul(D0,add(I(2),sub(L(p[j]),L(q[i]))))):return 8
 for u,w in ((p[i-1],p[i+1]),(q[j+1],q[j-1])):
  if not below(mul(D0,L(u)),U) or not below(U,mul(D0,L(w))):return 9
 palette=[mul(D0,L(j)) for j in range(6)]+[U]
 if not all(any(overlap(R,f) for f in palette) for R in (RP,RQ)):return 10
 a0=boundary(a,b,L,D0,U,RP,RQ,p,q)
 if a0>=0:return a0
 if dep>=23:return extend(C,A,B,p,q,L,V,D0,O0,A0,A3,N,U)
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
def certify(C,p,q,sg,ineq,limit=46):
 stack=[((C[0],C[i],C[i+1]),Q(3,5),Q(22,21),0)
        for i in range(1,len(C)-1) if area(C[0],C[i],C[i+1])]
 n=maxd=0;why=Counter()
 while stack:
  U,A,B,d=stack.pop();n+=1;maxd=max(maxd,d)
  k=reject(U,A,B,p,q,sg,d,ineq)
  if k>=0:why[k]+=1;continue
  if d==limit or n>=80000:return n,maxd,why,(U,A,B)
  stack.extend((*x,d+1) for x in subdiv(U,A,B))
 return n,maxd,why,None




current=[None]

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
 for mid,count in ((267949,28),(381966,21)):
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
 assert 1-Q(4,3)*Q(13,40)-Q(13,40)**2/(1-Q(21,40)**2)>Q(2,5)
 assert 1-2*Q(29,100)/(1+Q(21,40))-Q(29,100)**2<Q(3,5)

def main():
 band_cluster_certificates()
 H=Counter();B=0;depth=0;types=Counter()
 for ii,(j,p,q,C,Z,E) in enumerate(gen(),1):
  if len(sys.argv)>1 and j not in set(map(int,sys.argv[1:])):continue
  if p[0]==q[-1]:
   print('sym',ii,j,p,q,flush=True);H[j,'sym']+=1;continue
  current[0]=samples[j]
  X,sg=shared(p,q,E)
  if not X:print('span',ii,j,p,q,flush=True);H[j,'span']+=1;continue
  ans=certify(X,p,q,sg,Z)
  print('row',ii,j,p,q,ans,flush=True)
  assert ans[-1] is None,(ii,ans)
  H[j,'done']+=1;B+=ans[0];depth=max(depth,ans[1]);types.update(ans[2])
 if len(sys.argv)==1:
  assert [H[j,'done'] for j in range(5)]==[22,1,32,5,23]
  assert sum(H[j,'sym'] for j in range(5))==45 and sum(H[j,'span'] for j in range(5))==63
 print('both-interior profile outcomes',sorted(H.items()),'cells',B,'depth',depth,'exclusions',sorted(types.items()),flush=True)
if __name__=='__main__':main()
