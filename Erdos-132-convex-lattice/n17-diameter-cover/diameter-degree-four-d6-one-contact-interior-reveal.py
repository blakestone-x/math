#!/usr/bin/env python3
import sys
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
from math import gcd
from functools import lru_cache
O=[v+(0,) for v in D];U=(0,0,0,1)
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

OFF=[(0,0,0),D[0],D[3],D[5]]
def gen(rotor=True):
 for j,s in enumerate(samples):
  order=sorted(range(6),key=lambda k:dot(s,D[k]))
  imp=[diff(O[v],O[u]) for u,v in zip(order,order[1:])]
  B=imp+bounded
  for a,b in ((0,1),(1,0)):
   pa=[(x,bounds(x,0,a)) for x in tags(order,a)]
   qb=[(x,bounds(x,1,b)) for x in tags(order,b)]
   pa=[(x,C) for x,C in pa if haspoly(proj(list(C)+B))]
   qb=[(x,C) for x,C in qb if haspoly(proj(list(C)+B))]
   for x,C in pa:
    for y,H in qb:
     if a==1:
      if -1 in x or -1 not in y[1:3]:continue
     else:
      if -1 in y or -1 not in x[1:3]:continue
     Z=list(C)+list(H)+B
     pp=x+((6,) if a else ());qq=(y+((6,) if b else ()))[::-1]
     st=[(0,0,0,0),O[0],O[3],O[5]]
     if rotor:
      for i in (1,2):
       if b and pp[i]>=0 and dot(s,diff(D[pp[i]],st[i][:3]))<=0:Z.append(diff(plus(O[pp[0]],st[i]),O[-1]))
       if a and qq[i]>=0 and dot(s,diff(D[qq[i]],diff(D[-1],st[i][:3])))<=0:Z.append(diff(O[qq[-1]],st[i]))
     E=proj(Z)
     P=poly(E)
     if P:yield j,a,b,x+((6,) if a else ()),(y+((6,) if b else ()))[::-1],P,Z,E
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


def weak_contact_order(j,ap,aq,p,q,sg):
 # contact-radius <= noncontact-radius enforces dominance at equal offsets.
 if not ((ap and sg>=0) or (aq and sg<=0)):return []
 T=[]
 for i,k in product(range(4),repeat=2):
  if min(p[i],q[k])<0:continue
  def rank(v):return dot(samples[j],D[v]) if v<6 else 1+dot(samples[j],D[-1])
  delta=diff(D[-1],plus(OFF[i],OFF[k]))
  if ap and rank(p[i])<=rank(q[k]):T.append(delta)
  if aq and rank(q[k])<=rank(p[i]):T.append(neg(delta))
 return T

def branches(j,ap,aq,p,q,C,E):
 labels=[l for l in p if l>=0 and l in q]
 W=[diff(diff(OFF[p.index(m)],OFF[p.index(l)]),diff(OFF[q.index(l)],OFF[q.index(m)]))
       for l,m in combinations(labels,2)]
 near=dot(samples[j],diff(D[p[0]],D[q[-1]]))
 allow=(1,) if aq and near>=0 else (-1,) if ap and near<=0 else (1,-1,0)
 if 0 in allow and not W:
  return [(None,C)]
 ans=[]
 for sg in allow:
  if not sg:continue
  T=poly(list(E)+[w if sg>0 else neg(w) for w in W]+weak_contact_order(j,ap,aq,p,q,sg))
  if T:ans.append((sg,T))
 if not ans and 0 in allow:
  H=weak_contact_order(j,ap,aq,p,q,0)
  D0=poly(list(E)+H)
  T=eqpoly(D0,list(E)+H,W) if D0 else []
  if T:ans.append((0,T))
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
def bound_chamber_one_extra(a,b,dr,Del,O1,roQ,p,q):
 if p!=(0,1,-1,6) or q[:3]!=(6,5,4):return False
 Sn=sq(b(4)[1]);D2Sn=mul(sq(dr),Sn);Z=sub(dr,roQ);Z=(max(0,Z[0]),max(0,Z[1]))
 G=add(scaleI(mul(mul(Z,dr),Sn),24),scaleI(sq(Z),9))
 cos4,sin4=cs(half(a(0)))
 X=cmul(cmul((negI(O1[0]),negI(O1[1])),conj(Del)),(cos4,sin4))[0]
 R2=sub(add(roQ,scaleI(mul(sq(cos4),dr),4)),scaleI(mul(cos4,X),4))
 return not below(mul(sub(scaleI(D2Sn,36),G),R2),scaleI(mul(D2Sn,dr),36))


def reconstruct(C,A,B,p,q,sg,dep,ineq,ext,region):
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
  a,e=b(D.index(diff(OFF[max(i,j)],OFF[min(i,j)])))
  return sub(a,I(1)),negI(e) if i>j else e
 P=[None]*4
 mi=p.index(-1) if -1 in p else q.index(-1)



 if (p[:2]==(0,1) and q[:3]==(6,5,4) and q[-1] in (2,3) and
     a(5)[0]>=S and 100*max(a(0)[1],a(1)[1])<=S):
  return 28
 if ext:
  for i in (0,3):
   P[i]=sqrt_xy(L(p[i]),L(q[i]))
   if P[i] is None:return 0
  bi,b0=0,3
 else:
  bi,b0=0,3
  for i in range(4):
   if i==mi:continue
   P[i]=sqrt_xy(L(p[i]),L(q[i]))
   if P[i] is None:return 0
 V=E(b0,bi);dr=L(D.index(diff(OFF[b0],OFF[bi])));Del=tuple(sub(x,y) for x,y in zip(P[b0],P[bi]))
 if not overlap(cnorm(Del),dr):return 1
 AV=cmul(P[bi],V);O0=tuple(sub(x,y) for x,y in zip(AV,Del))
 if not below(cmul(O0,conj(V))[1],I(0)):return 2
 if sg==0 and not overlap(mul2(cmul(O0,conj(V))[0]),dr):return 3
 N=[cadd(AV,cmul(Del,E(i,bi))) for i in range(4)]
 U=mul(dr,L(-1))
 for i in range(4):
  if i in (bi,b0):continue
  if not below(I(0),cmul(N[i],conj(V))[1]):return 4
  if P[i] is not None:
   if not all(overlap(x,y) for x,y in zip(N[i],cmul(P[i],V))):return 5
  elif i!=mi:
   F=cmul(N[i],conj(V))
   if not overlap(mul2(F[0]),mul(dr,add(I(1),sub(L(p[i]),L(q[i]))))):return 5
  vp,vq=cnorm(N[i]),cnorm((sub(N[i][0],V[0]),sub(N[i][1],V[1])))
  for d,l in [(vp,p[i]),(vq,q[i])]:
   if l<0:
    U=meet(U,d)
    if U[0]>U[1]:return 6
   elif not overlap(d,mul(dr,L(l))):return 7
 if not rtest(O0,V,dr,L,U,sg):return 8
 if all(16*L(j)[0]>=9*S for j in (1,3,4,5)) and all(16*L(j)[1]<=S for j in (0,2)) and 16*U[0]>=9*dr[1]:return 25
 if ext and p[:2]==(0,1) and q[:3]==(6,5,4):
  aq=cnorm((sub(O0[0],V[0]),sub(O0[1],V[1])))
  Sn=sq(b(4)[1])
  if not below(mul(dr,Sn),scaleI(aq,4)):return 26
  if bound_chamber_one_extra(a,b,dr,Del,(sub(O0[0],V[0]),sub(O0[1],V[1])),aq,p,q):return 27

 if region==1 and p[:3]==(2,-1,4) and q[:3]==(6,5,4):
  if not below(mul(dr,sq(b(2)[1])),scaleI(cnorm(O0),4)):return 26
 if (p[:2] in ((0,-1),(2,-1)) and q[:2]==(6,5) and q[2:] in ((3,1),(4,3))):
  if (all(16*L(j)[0]>=9*S for j in (1,3,4,5)) and max(16*L(0)[1],16*L(2)[1])<=S and
      16*U[1]<=dr[0] and 1000*max(a(0)[1],a(2)[1])<=S and 2*b(1)[1][0]>=S):
   Qr=cnorm((sub(O0[0],V[0]),sub(O0[1],V[1])))
   if 4000000*Qr[1]<=dr[0] or (a(5)[0]>=S and 4000*(S-L(q[-1])[0])<=S):
    return 29
 if dep>=24 and dr[0]>0:
  def rect(k):return P[k] if P[k] is not None else from_scaled(N[k],V,dr)
  return extend(C,A,B,p,q,L,V,dr,O0,rect(0),rect(3),N[1:3],U)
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

def certify(C,p,q,sg,ineq,region,limit=44):
 stack=[(T,Q(1,2),Q(22,21),0) for T in parts(C)]
 n=maxd=0;why=Counter()
 while stack:
  U,A,B,d=stack.pop();n+=1;maxd=max(maxd,d)
  k=reconstruct(U,A,B,p,q,sg,d,ineq,False,region)
  if k<0:k=reconstruct(U,A,B,p,q,sg,d,ineq,True,region)
  if k>=0:why[k]+=1;continue
  if d==limit or n>=50000:return n,maxd,why,(U,A,B)
  stack.extend((*r,d+1) for r in subdiv(U,A,B))
 return n,maxd,why,None
def main():
 pre=Counter(j for j,*_ in gen(False));post=Counter(j for j,*_ in gen(True))
 print('rotor profile counts',sorted(pre.items()),sorted(post.items()),flush=True)
 assert [post[j] for j in range(5)]==[56,31,20,4,97]
 v=Q(49,50);assert 1-v*v/2+v**4/24<Q(9,16)
 v=Q(99,100);assert v-v**3/6>Q(4,5)
 v=Q(199,200);assert 1-v*v/2+v**4/24<Q(3,5)
 assert 1-Q(4,3)*Q(1,50)-Q(1,50)**2/Q(4,5)**2>Q(4,9)
 H=Counter();B0=0;DEP=0;types=Counter();branches0=Counter()
 for i,(j,ap,aq,p,q,C,Z,E) in enumerate(gen(),1):
  if len(sys.argv)>1 and j not in set(map(int,sys.argv[1:])):continue

  BR=branches(j,ap,aq,p,q,C,E)
  if not BR:print('order',i,j,ap,aq,p,q,flush=True);H[j,'order']+=1;continue
  a=[]
  for sg,B in BR:
   u=certify(B,p,q,sg,Z,j)
   assert u[-1] is None,(i,sg,u)
   B0+=u[0];DEP=max(DEP,u[1]);types.update(u[2]);branches0[sg]+=1
   a.append((sg,u))
  print('row',i,j,ap,aq,p,q,a,flush=True)
  H[j,'done' if all(x[-1] is None for sg,x in a) else 'remain']+=1
 if len(sys.argv)==1:
  assert [H[j,'done'] for j in range(5)]==[53,29,18,4,95]
  assert [H[j,'order'] for j in range(5)]==[3,2,2,0,2]
 print('outcomes',sorted(H.items()),'radius-branch covers',sorted(branches0.items(),key=str),'cells',B0,'depth',DEP,'exclusions',sorted(types.items()),flush=True)
if __name__=='__main__':main()
