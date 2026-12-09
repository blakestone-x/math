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
from functools import lru_cache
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

def rangediff(C,A,B,form):
 d0=[dot(x,form) for x in C]
 lo=min(d0)*A*S;hi=max(d0)*B*S
 return lo.numerator//lo.denominator,ce(hi.numerator,hi.denominator)
def exclude(C,A,B):
 @lru_cache(None)
 def ang(j):return interval(C,A,B,j)
 @lru_cache(None)
 def b(j):return cs(ang(j))
 @lru_cache(None)
 def L(j):return mul2(sub(I(1),cosI(ang(j))))
 # First use exact difference identities for reflection pairs.
 for c,(j,k) in enumerate([(5,1),(4,3)]):
  # 2 sin(delta/2 - x) or 2 sin(delta/2 - z).
  idx=0 if c==0 else 2
  V=tuple(1-2*int(i==idx) for i in range(3))
  U=half(rangediff(C,A,B,V))
  if not eq2(sub(L(j),L(k)),mul2(cs(U)[1])):return c
 ca,sa=b(5)
 dr=L(5);d=sqrti(dr)
 X=half(add(I(1),d));X0=half(sub(I(1),d))
 rad=sub(I(1),sq(X))
 if rad[1]<0:return 2
 Y=sqrti(rad);A0=(X0,Y);Del=(d,I(0))
 V=sub(ca,I(1)),negI(sa)
 A0V=cmul(A0,V)
 if not below(sub(I(1),d),L(1)):return 3
 for i,j in enumerate((0,2,3,4)):
  ci,si=b(j);E=sub(ci,I(1)),negI(si)
  M=cadd(A0V,cmul(Del,E))
  if not eq2(cnorm(M),mul(dr,L((1,3,4,5)[i]))):return 4+i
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
def certify(C,limit=40):
 stack=[((C[0],C[i],C[i+1]),Q(3,5),Q(22,21),0)
        for i in range(1,len(C)-1) if area(C[0],C[i],C[i+1])]
 n=maxd=0;why=Counter()
 while stack:
  U,A,B,d=stack.pop();n+=1;maxd=max(maxd,d)
  k=exclude(U,A,B)
  if k>=0:why[k]+=1;continue
  if d==limit:return n,maxd,why,(U,A,B)
  stack.extend((*x,d+1) for x in subdiv(U,A,B))
 return n,maxd,why,None

def main():
 nr=0
 for j,ss in enumerate(samples):
  inds=sorted(range(6),key=lambda k:dot(ss,D[k]))
  imp=[diff(D[v],D[u]) for u,v in zip(inds,inds[1:])]
  offs=sorted((0,3,2,4),key=lambda k:dot(ss,D[k]))
  for p in combinations(inds,4):
   E=[diff(diff(D[nb],D[na]),diff(D[pb],D[pa])) for na,nb,pa,pb in zip(offs,offs[1:],p,p[1:])]
   E.append(diff(plus(D[p[-1]],D[0]),D[-1]))
   C=poly(imp+E)
   if not C:continue
   nr+=1
   assert j==4 and offs==[0,2,3,4] and p==(1,3,4,5)
   R=certify(C)
   print('only profile',j,offs,p,'result',R,flush=True)
   assert R[3] is None
 assert nr==1
if __name__=='__main__':main()
