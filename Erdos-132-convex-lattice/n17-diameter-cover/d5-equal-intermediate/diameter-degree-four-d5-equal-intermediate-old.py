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

R0=(Q(1,4),Q(1,4),Q(1,2))
R1=(Q(1,3),Q(1,3),Q(1,3))
samples=[(2,2,3)]
LO=(-1,0,1)
UP=(1,1,-1)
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

def tags(order,contact):
 for w in combinations(order,4-contact):yield w+((6,) if contact else ())
def bounds(w,side,contact):
 a=w[:-1] if contact else w
 G=D[:3] if side==0 else D[:3][::-1]
 E=[]
 for k in range(len(a)-1):
  f=diff(D[a[k+1]],D[a[k]])
  E.extend((f,diff(G[k],f)))
 if contact:
  E.append(diff(plus(D[a[-1]],G[-1]),D[5]))
 return E
def gen():
 for j,s in enumerate(samples):
  order=sorted((0,2,3,4,5),key=lambda k:dot(s,D[k]))
  B=[D[0],LO,UP]
  for cp,cq in ((0,0),(0,1),(1,0),(1,1)):
   for p in tags(order,cp):
    for qq in tags(order,cq):
     q=qq[::-1]
     E=B+bounds(p,0,cp)+bounds(qq,1,cq)
     if phase(E):yield j,cp,cq,p,q,E
def branches(p,q,E):
 labels=[l for l in p if l in q]
 W=[diff(diff(OFF[p.index(m)],OFF[p.index(l)]),diff(OFF[q.index(l)],OFF[q.index(m)])) for l,m in combinations(labels,2)]
 ans=[]
 for sg in (1,-1,0):
  if not sg:T=phase(E,W)
  else:T=phase(E+[w if sg>0 else neg(w) for w in W])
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





def baseline(C,A,B,p,q,sg):
 @lru_cache(None)
 def b(k):return cs(interval(C,A,B,k))
 @lru_cache(None)
 def L(k):return I(1) if k==6 else mul2(sub(I(1),b(k)[0]))
 @lru_cache(None)
 def E(i,j):
  if i==j:return I(0),I(0)
  cs0,e=b(D.index(diff(OFF[max(i,j)],OFF[min(i,j)])))
  return sub(cs0,I(1)),negI(e) if i>j else e
 P=[sqrt_xy(L(u),L(v)) for u,v in zip(p,q)]
 if None in P:return 0
 V=E(3,0);dr=L(5);Del=tuple(sub(x,y) for x,y in zip(P[3],P[0]))
 if not overlap(cnorm(Del),dr):return 1
 AV=cmul(P[0],V);O=tuple(sub(x,y) for x,y in zip(AV,Del))
 if not below(cmul(O,conj(V))[1],I(0)):return 2
 rp,rq=cnorm(O),cnorm((sub(O[0],V[0]),sub(O[1],V[1])))
 if not below(rp,dr) or not below(rq,dr):return 3
 if sg>0 and not below(rp,rq):return 4
 if sg<0 and not below(rq,rp):return 4
 if sg==0 and not overlap(rp,rq):return 4
 for i in (1,2):
  N=cadd(AV,cmul(Del,E(i,0)))
  if not all(overlap(x,y) for x,y in zip(N,cmul(P[i],V))):return 5
  vp,vq=cnorm(N),cnorm((sub(N[0],V[0]),sub(N[1],V[1])))
  if not overlap(vp,mul(dr,L(p[i]))) or not overlap(vq,mul(dr,L(q[i]))):return 6
 return -1
def cert(C,p,q,sg,limit=36):
 stack=[(C,Q(1,2),Q(22,21),0)]
 n=0;depth=0;tags=Counter()
 while stack:
  T,A,B,d=stack.pop();n+=1;depth=max(depth,d)
  k=baseline(T,A,B,p,q,sg)
  if k>=0:tags[k]+=1;continue
  if d==limit or n>=30000:return n,depth,tags,(T,A,B)
  x,y=T[0],T[1]
  if (B-A)**2>=sum((a-b)**2 for a,b in zip(x,y))*B*B:
   m=(A+B)/2;stack.extend(((T,A,m,d+1),(T,m,B,d+1)))
  else:
   m=tuple((a+b)/2 for a,b in zip(x,y))
   stack.extend((((x,m,m),A,B,d+1),((m,y,y),A,B,d+1)))
 return n,depth,tags,None


def main():
 C=Counter();N=0;D=0
 for i,(j,cp,cq,p,q,E) in enumerate(gen(),1):
  B=branches(p,q,E)
  if not B:C['order']+=1;print('order',i,cp,cq,p,q,flush=True);continue
  for sg,T in B:
   r=cert(T,p,q,sg)
   assert r[-1] is None,(i,sg,r)
   print('closed',i,cp,cq,p,q,sg,r,flush=True)
   N+=r[0];D=max(D,r[1])
  C['closed']+=1
 assert C=={'order':1,'closed':2} and (N,D)==(10,2)
 print('strict profiles 3; order 1; exact 2; cells',N,'depth',D,flush=True)
if __name__=='__main__':main()
