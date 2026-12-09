from functools import lru_cache
from math import isqrt
from itertools import product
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
def half(a):return a[0]//2,ce(a[1],2)
def sqrti(a):
 lo=isqrt(max(a[0],0)*S);u=max(a[1],0)*S;r=isqrt(u)
 return lo,r+(r*r<u)
def divid(a,b):
 assert b[0]*b[1]>0
 if b[0]<0:return divid(negI(a),negI(b))
 N=[(a1*S,b1) for a1 in a for b1 in b]
 return min(x//y for x,y in N),max(ce(x,y) for x,y in N)

def meet(a,b):
 return max(a[0],b[0])<=min(a[1],b[1])
one=I(1);zero=I(0);hp=half(one)
def trig(U,n,sign):
 R=tuple(n*k for k in U);c,s=cs(R)
 return c, s if sign else negI(s)
def d_sq(x,y,Q):
 return add(sq(sub(x,Q[0])),sq(sub(y,Q[1])))
def support(U,i,a):
 A=[trig(U,n,sgn) for n,sgn in ((3,0),(1,0),(1,1),(3,1))]
 L=[mul2(sub(one,cosI(tuple(2*n*k for k in U)))) for n in (1,2,3)]
 if L[2][0]>=S:return None
 c,s=A[i]
 val=sub(L[a],sq(add(s,hp)))
 if val[1]<0:return None
 h=sub(c,sqrti(val))
 if h[1]<=0 or h[0]*h[0]*4>=3*S*S and h[0]>=0:return None
 h=max(0,h[0]),min(h[1],sqrti(half(add(one,hp)))[1])
 if h[0]>h[1]:return None
 rho=add(sq(h),sq(hp))
 P,Q=(h,negI(hp)),(h,hp)
 F=[d_sq(*V,P) for V in A]
 if F[-1][0]>=S:return None
 V=[*L,one,rho]+[v for j,v in enumerate(F) if j!=i]
 return A,(P,Q),rho,V,h
def row(U,i,a,cluster=False):
 B=support(U,i,a)
 if B is None:return 0
 A,(P,Q),rho,V,h=B
 c,s=A[2];den=mul2(sub(c,h))
 if den[0]<=0:return 1000
 # dP minus dQ = 2y. dP minus dA = 2(c-h)x+2(s+1/2)y+rho-1.
 small=[v for v in V if v[1]<=S//16]
 large=[v for v in V if v[0]>S//16]
 if cluster and not (len(small)==1 and len(large)==7):return 10
 groups=[]
 delta_min=min(v[0] for v in (large if cluster else V))
 def insert(x,y):
  for j,(X,Y) in enumerate(groups):
   XX=(min(X[0],x[0]),max(X[1],x[1]))
   YY=(min(Y[0],y[0]),max(Y[1],y[1]))
   if (XX[1]-XX[0])**2+(YY[1]-YY[0])**2 < delta_min*S:
    groups[j]=(XX,YY);return
  groups.append((x,y))
 if cluster:
  for x,y in [*A,P,Q,(zero,zero)]:insert(x,y)
 for rP,rQ in product(V,repeat=2):
  y=half(sub(rP,rQ))
  if y[1]<-S or y[0]>S:continue
  delta=mul(mul2(add(s,hp)),y)
  cons=sub(add(rP,one),add(delta,rho))
  for rA in V:
   x=divid(sub(cons,rA),den)
   if not meet(d_sq(x,y,P),rP):continue
   if not meet(d_sq(x,y,Q),rQ):continue
   if not meet(d_sq(x,y,A[2]),rA):continue
   if any(not any(meet(d_sq(x,y,W),v) for v in V) for W in (A[0],A[1],A[3],(zero,zero))):continue
   insert(x,y)
   if len(groups)>=(6 if cluster else 10):return 10
 return (0 if cluster else len(groups))
def go(i,a):
 U=(0,ce(22*S,126)) # pi/18<22/126
 Q=[(U,0)];bad=[];total=0;clus=0;deep=0
 while Q:
  U,d=Q.pop();total+=1
  n=row(U,i,a)
  deep=max(deep,d)
  if n<10:continue
  if d>=8 and row(U,i,a,True)<10:
   clus+=1;continue
  if d>=25:
   bad.append(U)
   if len(bad)>=10:break
  else:
   l,r=U;m=(l+r)//2
   Q.extend((((l,m),d+1),((m,r),d+1)))
 assert not bad,(i,a,bad)
 print(i+1,a+1,total,'cell count; clustering',clus,'depth',deep,flush=True)

if __name__=='__main__':
 for i,a in product(range(4),range(3)):go(i,a)
