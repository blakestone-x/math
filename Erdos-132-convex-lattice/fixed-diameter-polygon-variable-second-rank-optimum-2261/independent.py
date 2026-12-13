"""Independent radical-sign and singleton-block checks; no floating point."""
from fractions import Fraction as F
def sign(x):
    return (x>0)-(x<0)
def qs(a,b,h): # sign of a+b sqrt(h)
    assert h>0
    if a*b>=0:return sign(a) or sign(b)
    return sign(a)*sign(a*a-h*b*b)
def bs(a,b,c,d,h,k):
    # sign of (a+b sqrt(h))+(c+d sqrt(h))sqrt(k)
    assert k>0
    u,v=qs(a,b,h),qs(c,d,h)
    if u*v>=0:return u or v
    return u*qs(a*a+h*b*b-k*(c*c+h*d*d),2*(a*b-k*c*d),h)
# Coordinates scaled by 3400; D=3400.
P=[(0,1700),(1517,800),(1483,-800),(0,-1700),(-1483,-800),(-1517,800)]
def dot(p,q):return p[0]*q[0]+p[1]*q[1]
def data(i,s):
    x,y=P[i]; u,v=P[(i+1)%6]
    N=(v-y,x-u)
    return (x+u,y+v),N,4*s*s/dot(N,N)-1
def qualifying(i,s):
    A,N,h=data(i,s)
    B,M,k=data(i+3,s)
    C=A[0]-B[0],A[1]-B[1]
    return bs(dot(C,C)+h*dot(N,N)+k*dot(M,M)-4*s*s,2*dot(C,N),-2*dot(C,M),-2*dot(N,M),h,k)
br=[]
for i in range(3):
    a,b=3034,3400
    for _ in range(25):
        s=F(a+b,2)
        sg=qualifying(i,s)
        if sg>=0:b=s
        else:a=s
    assert qualifying(i,F(a))<0<=qualifying(i,F(b))
    br.append((a/3400,b/3400))
assert br[0]==br[2] and F(93,100)<br[0][0]<br[0][1]<F(94,100)<br[1][0]<br[1][1]<F(95,100)
for x,y in br:
    print("event in",x,y)
# Unit circumspokes of angle alpha at a singleton split block:
# h=sin(alpha/2), c=cos(alpha/2), event 1/(sqrt(3)c-h).
# Direct signs against L=2h,R=1/(2c),D=1. 0<alpha<pi/3.
n=0
for r in range(1,268):
    t=F(r,1000)
    h,c=2*t/(1+t*t),(1-t*t)/(1+t*t)
    assert h<1/2 and h*h+c*c==1
    for s in (2*h,1/(2*c)):
        assert qs(1+h*s,-c*s,3)>0
    assert qs(1+h,-c,3)<0
    n+=1
print("singleton-block parameters",n)
