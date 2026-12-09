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
def exclude(C,A,B,p,q,case):
 @lru_cache(None)
 def a(j):return interval(C,A,B,j)
 @lru_cache(None)
 def b(j):return cs(a(j))
 @lru_cache(None)
 def L(j):
  if j==6:return I(1)
  return mul2(sub(I(1),cosI(a(j))))
 A0=getxy(L(p[0]),L(q[0]))
 A3=getxy(L(p[3]),L(q[3]))
 if A0 is None or A3 is None:return 0
 cd,sd=b(5)
 Del=sub(A3[0],A0[0]),sub(A3[1],A0[1])
 V=sub(cd,I(1)),negI(sd);dr=L(5)
 if not eq2(cnorm(Del),dr):return 1
 A0V=cmul(A0,V)
 O0=sub(A0V[0],Del[0]),sub(A0V[1],Del[1])
 if not below(cnorm(O0),dr):return 2
 O1=sub(O0[0],V[0]),sub(O0[1],V[1])
 if not below(cnorm(O1),dr):return 3
 if not below(cmul(O0,conj(V))[1],I(0)):return 4
 if case in (2,3):
  n1=cnorm(O1)
  def scale(a,k):return k*a[0],k*a[1]
  if case==2:
   Sn=sq(b(4)[1])
   if not below(mul(dr,Sn),scale(n1,4)):return 11
   Z=sub(dr,n1)
   Z=(max(0,Z[0]),max(0,Z[1]))
   big=add(scale(mul(mul(Z,dr),Sn),24),scale(sq(Z),9))
   if not below(scale(mul(sq(dr),Sn),11),big):return 12
  else:
   Sn=sq(b(1)[1])
   if not below(dr,scale(n1,16)) and not below(mul(dr,Sn),scale(n1,9)):return 13
 for i,j in enumerate([0,3],start=1):
  ci,si=b(j);E=sub(ci,I(1)),negI(si)
  M=cadd(A0V,cmul(Del,E))
  a0,a1=L(p[i]),L(q[i])
  if not eq2(mul2(cmul(M,conj(V))[0]),mul(dr,add(I(1),sub(a0,a1)))):return 5+3*(i-1)
  if not eq2(cnorm(M),mul(dr,a0)):return 6+3*(i-1)
  Qd=sub(M[0],V[0]),sub(M[1],V[1])
  if not eq2(cnorm(Qd),mul(dr,a1)):return 7+3*(i-1)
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
def certify(C,p,q,flags,case,limit=40):
 stack=[((C[0],C[i],C[i+1]),Q(3,5) if flags==(1,1) else Q(1,2),Q(22,21),0)
        for i in range(1,len(C)-1) if area(C[0],C[i],C[i+1])]
 n=maxd=0;why=Counter()
 while stack:
  U,A,B,d=stack.pop();n+=1;maxd=max(maxd,d)
  k=exclude(U,A,B,p,q,case)
  if k>=0:why[k]+=1;continue
  if d==limit:return n,maxd,why,(U,A,B)
  stack.extend((*x,d+1) for x in subdiv(U,A,B))
 return n,maxd,why,None
def epid(I,side,c):
 gaps=tuple(D[:3]) if side==0 else tuple(D[:3][::-1])
 E=[diff(g,diff(D[v],D[u])) for u,v,g in zip(I,I[1:],gaps)]
 if c:E.append(diff(plus(D[I[-1]],gaps[-1]),D[-1]))
 return E
def run(fskip=None,selec=None):
 nn=0;chamber=Counter();fin=Counter();box=Counter();depth=Counter();analytic=Counter()
 for flags in product(range(2),repeat=2):
  for j,ss in enumerate(samples):
   inds=sorted(range(6),key=lambda k:dot(ss,D[k]))
   imp=[diff(D[v],D[u]) for u,v in zip(inds,inds[1:])]
   for P in combinations(inds,4-flags[0]):
    for Q0 in combinations(inds,4-flags[1]):
     C=poly(imp+epid(P,0,flags[0])+epid(Q0,1,flags[1]))
     if not C:continue
     nn+=1;chamber[flags,j]+=1
     if fskip is not None and flags!=fskip:continue
     if selec is not None and nn not in selec:continue
     p=P+((6,) if flags[0] else ())
     q=(Q0+((6,) if flags[1] else ()))[::-1]
     case=0
     if q==(4,3,2,0) and flags[1]==0:
      print('reflection profile',nn,flags,j,flush=True)
      fin[flags,True]+=1;analytic[flags]+=1;continue
     if p[:3]==(0,1,3) and q[:3]==(6,5,4) and flags==(0,1) and j==1:
      case=2
     if p[:2]==(0,2) and q[:2]==(6,5) and q[2:] in ((3,1),(4,3)) and flags==(0,1) and j==4:
      case=3
     ans=certify(C,p,q,flags,case)
     print('cert',nn,flags,j,tuple(N[i] if i<6 else 'unit' for i in p),tuple(N[i] if i<6 else 'unit' for i in q),ans[0],ans[1],sorted(ans[2].items()),'verified' if ans[3] is None else ans[3],flush=True)
     fin[flags,ans[3] is None]+=1;box[flags]+=ans[0];depth[flags]=max(depth[flags],ans[1])
 print('profiles',sorted(chamber.items()),'outcomes',sorted(fin.items()),'analytic',sorted(analytic.items()),'cells',sorted(box.items()),'depth',sorted(depth.items()),flush=True)
 assert nn==158 and not any(not flag for (cs,flag) in fin)
if __name__=='__main__':
 run(tuple(map(int,sys.argv[1:3])) if len(sys.argv)>2 else None,
     set(map(int,sys.argv[3:])) if len(sys.argv)>3 else None)
