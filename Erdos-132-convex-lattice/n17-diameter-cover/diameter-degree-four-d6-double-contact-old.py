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
def exclude(C,A,B,p,q):
 @lru_cache(None)
 def a(j):return interval(C,A,B,j)
 @lru_cache(None)
 def b(j):return cs(a(j))
 @lru_cache(None)
 def L(j):return mul2(sub(I(1),cosI(a(j))))
 ca,sa=b(p[0]);cb,sb=b(q[0]);cd,sd=b(5)
 A0=sub(I(1),ca),sa
 Del=sub(cb,A0[0]),sub(sb,A0[1])
 V=sub(cd,I(1)),negI(sd);dr=L(5)
 if not ok(sub(cnorm(Del),dr)):return 0
 A0V=cmul(A0,V)
 for i,j in enumerate([0,3]):
  ci,si=b(j);E=sub(ci,I(1)),negI(si)
  M=cadd(A0V,cmul(Del,E))
  if not ok(sub(cnorm(M),mul(dr,L(p[i+1])))):return 1+2*i
  Qd=sub(M[0],V[0]),sub(M[1],V[1])
  if not ok(sub(cnorm(Qd),mul(dr,L(q[2-i])))):return 2+2*i
 return -1
def subdiv(C,A,B):
 def dist2(i,j):return sum((x-y)**2 for x,y in zip(C[i],C[j]))
 i,j=max(combinations(range(3),2),key=lambda z:dist2(*z))
 if (B-A)**2>=dist2(i,j)*B*B:
  mid=(A+B)/2
  return ((C,A,mid),(C,mid,B))
 mid=tuple((x+y)/2 for x,y in zip(C[i],C[j]));U=list(C);W=list(C);U[i]=mid;W[j]=mid
 return ((tuple(U),A,B),(tuple(W),A,B))
def certify(C,p,q,limit=45):
 assert len(C)==3
 stack=[(tuple(C),Q(3,5),Q(22,21),0)]
 n=maxd=0;why=Counter()
 while stack:
  U,A,B,d=stack.pop();n+=1;maxd=max(maxd,d)
  k=exclude(U,A,B,p,q)
  if k>=0:why[k]+=1;continue
  if d==limit:return n,maxd,why,(U,A,B)
  stack.extend((*x,d+1) for x in subdiv(U,A,B))
 return n,maxd,why,None
def run(skip=None):
 nn=0;results=[];chamber=Counter()
 for j,ss in enumerate(samples):
  inds=sorted(range(6),key=lambda k:dot(ss,D[k]))
  imp=[diff(D[v],D[u]) for u,v in zip(inds,inds[1:])]
  for p in combinations(inds,3):
   for q in combinations(inds,3):
    C=poly(imp+endpoint(p,0)+endpoint(q,1))
    if not C:continue
    nn+=1;chamber[j]+=1
    if skip is not None and nn not in skip:continue
    o=certify(C,p,q)
    print('cert',nn,j,tuple(N[i] for i in p),tuple(N[i] for i in q),o[0],o[1],sorted(o[2].items()),'verified' if o[3] is None else o[3],flush=True)
    results.append(o)
 assert nn==16 and [chamber[j] for j in range(5)]==[4,2,0,0,10] and all(x[3] is None for x in results)
 print('surviving contraction profiles',[chamber[j] for j in range(5)],flush=True)
 if skip is None:assert (sum(x[0] for x in results),max(x[1] for x in results))==(13730,23)
 print('total',len(results),sum(x[0] for x in results),max(x[1] for x in results),flush=True)
if __name__=='__main__':run(set(map(int,sys.argv[1:])) if len(sys.argv)>1 else None)
