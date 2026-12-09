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
  k=reject(U,A,B,p,q,flags[0])
  if k>=0:why[k]+=1;continue
  if d==limit:return n,maxd,why,(U,A,B)
  stack.extend((*x,d+1) for x in subdiv(U,A,B))
 return n,maxd,why,None

D7=[(0,0,0)]+D
def gen():
 for c in (0,1):
  for j,ss in enumerate(samples):
   inds=sorted(range(6),key=lambda k:dot(ss,D[k]))
   imp=[diff(D[v],D[u]) for u,v in zip(inds,inds[1:])]
   offs=[0]+[i+1 for i in sorted((0,3,2,4),key=lambda k:dot(ss,D[k]))]+[6]
   k0=6-c
   for miss in range(k0):
    for LL in combinations(inds,k0-1):
     labels=LL[:miss]+(-1,)+LL[miss:]+((6,) if c else ())
     known=[(ofs,l) for ofs,l in zip(offs,labels) if 0<=l<6]
     E=[diff(diff(D7[v],D7[u]),diff(D[b],D[a])) for (u,a),(v,b) in zip(known,known[1:])]
     if c:E.append(diff(D[LL[-1]],D7[known[-1][0]]))
     C=poly(imp+E)
     if C:yield c,j,miss,tuple(offs),labels,C
def rangediff(C,A,B,form):
 d0=[dot(x,form) for x in C]
 lo=min(d0)*A*S;hi=max(d0)*B*S
 return lo.numerator//lo.denominator,ce(hi.numerator,hi.denominator)
def reject(C,A,B,p,labels,c):
 @lru_cache(None)
 def b(j):return cs(interval(C,A,B,j))
 @lru_cache(None)
 def L(j):
  if j==6:return I(1)
  return mul2(sub(I(1),b(j)[0]))
 cd,sd=b(5);dr=L(5);V=sub(cd,I(1)),negI(sd)
 # Reflection identity at each complementary pair entirely in the known labels.
 for i in range(3):
  j=5-i
  if min(labels[i],labels[j])<0:continue
  coeff=diff(D[-1],plus(D7[p[i]],D7[p[i]]))
  U=half(rangediff(C,A,B,coeff))
  if not eq2(sub(L(labels[j]),L(labels[i])),mul2(cs(U)[1])):return i
 d=sqrti(dr);Xm=half(sub(I(1),d));Xp=half(add(I(1),d))
 if labels[-1]>=0:rad=sub(L(labels[-1]),sq(Xp))
 else:rad=sub(L(labels[0]),sq(Xm))
 if rad[1]<0:return 3
 Y=sqrti(rad)
 B0V=cmul((Xm,Y),V)
 C0=cs(half(interval(C,A,B,5)))[0]
 Ov=sub(Y,C0)
 if not below(add(I(0),Ov),I(0)):return 4
 if not below(sq(Ov),half(half(I(3)))):return 5
 for i,k in enumerate(p):
  E=I(0),I(0)
  if k:
   ci,si=b(k-1);E=sub(ci,I(1)),negI(si)
  Nn=cadd(B0V,cmul((d,I(0)),E))
  dist=cnorm(Nn)
  if labels[i]>=0:
   if not eq2(dist,mul(dr,L(labels[i]))):return 6+i
  else:
   lo=mul(dr,L(labels[i-1])) if i else I(0)
   hi=mul(dr,L(labels[i+1])) if i<5 else dr
   if not below(lo,dist) or not below(dist,hi):return 12+i
 return -1

from itertools import combinations,product
from sympy import Poly,Dummy,QQ,Rational
def extension():
 from fractions import Fraction as Fr
 u=Dummy('cos_z');f=Poly(-32*u**5+16*u**4+40*u**3-20*u*u-8*u+3,u,domain=QQ)
 assert f.is_irreducible
 f=f.monic();K=QQ.algebraic_field((f,u));assert K.mod.to_list()==f.rep.to_list()
 lo,hi=Fr(9433048,10**7),Fr(9433049,10**7)
 assert f.count_roots(Rational(86,100),1)==1
 assert f.count_roots(Rational(lo.numerator,lo.denominator),Rational(hi.numerator,hi.denominator))==1
 def pos(a):
  l=u0=Fr(0)
  for b in a.to_list():
   v=(l*lo,l*hi,u0*lo,u0*hi);l,u0=min(v)+Fr(int(b.numerator),int(b.denominator)),max(v)+Fr(int(b.numerator),int(b.denominator))
  return l>0
 c=K.unit;one=K.one;zero=K.zero;half=K(QQ(1,2))
 k=one-c*c;g=c-half
 sw=c*(4*c*c-3)/(2*(2*c-1))
 ws=sw/k
 assert k*ws*ws==1-g*g
 def dot(a,b):return a[0]*b[0]+k*a[1]*b[1]
 def diff(a,b):return (a[0]-b[0],a[1]-b[1])
 def sq(A,B):return dot(diff(A,B),diff(A,B))
 def norm(a):return dot(a,a)
 O=(half,one-ws);P=(zero,zero);Q=(one,zero)
 A0=(one-c,one);A3=(c,one)
 Bx=half+sw-c*g;By=one+g+(c-one)*ws
 B=(Bx,By);A2=(one-Bx,By)
 assert norm(B)==sq(A3,B)
 N=diff(A3,O)
 Cn=norm(A2);On=norm(O)
 co1,co2=2*A2[0],2*k*A2[1]
 co3,co4=2*N[0],2*k*N[1]
 det=co1*co4-co2*co3;assert det
 a0,a1=Cn,2-On-Cn
 A1=((a0*co4-a1*co2)/det,(co1*a1-co3*a0)/det)
 assert sq(O,A1)==sq(O,A2)==sq(O,A0)==sq(O,A3)==one
 assert norm(A1)==sq(A1,A2) and Cn==sq(A3,A1)
 assert sq(A0,P)==sq(A3,Q)==sq(A2,A3)
 C=(A0,A1,A2,A3)
 old={sq(a,b) for a,b in combinations(C,2)}|{one}
 L=old|{sq(Q,A1)}
 A=(P,Q,O)+C
 assert len(old)==7 and len(L)==8 and zero not in L
 assert all(sq(a,b) in L for a,b in combinations(A,2))
 assert all(pos(d) and (d==one or pos(one-d)) for d in L)
 assert pos(-O[1]) and pos(one-On)
 assert all(pos(a[0]) and pos(one-a[0]) and pos(a[1]) for a in C)
 assert all(pos(b[0]-a[0]) for a,b in zip(C,C[1:]))
 assert pos(sq(A2,A3)-sq(A0,A1)) and pos(sq(A1,A2)-sq(A2,A3))
 assert sq(P,A3)==sq(Q,A0)==one
 co3,co4=2*O[0],2*k*O[1];assert co4
 rest=set()
 for y0,y1,y2 in product(L,repeat=3):
  X=(y0-y1+one)/2
  Y=(y0-y2+On-co3*X)/co4
  if all(sq((X,Y),a) in L for a in A):rest.add((X,Y))
 print('fixed symmetric support: rational field degree',f.degree(),'palette',len(L),'additional points',len(rest),flush=True)
 return len(rest)

def main():
 H=Counter();B=0;DEP=0
 for ii,(c,j,m,p,l,C) in enumerate(gen(),1):
  H[c]+=1
  if c==1 and j==4 and m==4 and l==(2,1,3,4,-1,6):
   assert p==(0,1,3,4,5,6)
   print('algebraic profile',ii,c,j,m,p,l,flush=True)
   assert extension()==0
   H['algebraic']+=1
   continue
  ans=certify(C,p,l,(c,c),0)
  assert ans[-1] is None
  print('interval profile',ii,c,j,m,p,l,ans[0],ans[1],sorted(ans[2].items()),flush=True)
  B+=ans[0];DEP=max(DEP,ans[1])
 assert H[0]==H[1]==10 and H['algebraic']==1
 print('complete:',H[0]+H[1],'profiles,',B,'cells, depth',DEP,flush=True)
if __name__=='__main__':main()
