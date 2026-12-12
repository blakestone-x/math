from fractions import Fraction as F
from itertools import product,combinations
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def neg(a):return (-a[0],-a[1])
def ip(a,b):return a[0]*b[0]+a[1]*b[1]
def sq(a):return ip(a,a)
def dist(a,b):return sq(sub(a,b))
one=(F(1),F(0))
def circ(t):return ((1-t*t)/(1+t*t),2*t/(1+t*t))
def chain(z,w):
 a=(F(0),F(0));pts=[a];step=one
 for i in range(5):
  a=add(a,step);pts.append(a);step=neg(mul(step,[z,w][i%2]))
 return pts
def pool(pts):
 a,b,c,e=pts[1:5]
 P={dist(u,v) for u,v in combinations(pts,2)};out=[]
 U=sub(b,a);V=sub(c,a);D=2*(U[0]*V[1]-U[1]*V[0])
 for A,B,C in product(P,repeat=3):
  L=A-B+sq(U);M=A-C+sq(V)
  Y=((L*V[1]-M*U[1])/D,(U[0]*M-V[0]*L)/D)
  x=add(a,Y)
  if sq(Y)==A and dist(x,e) in P:out.append(x)
 return len(P),out
p=chain(circ(F(1,7)),circ(F(1,11)));K,X=pool(p)
print(K,len(X),[i for i,t in enumerate(p) if t in X],len(set(p+X)))
