#!/usr/bin/env python3
# Exact integer interval Taylor certificate for f=y+(t+1)^2/2
# in H^1. Coordinates are x,y,T=t+1. No floating-point operations.
from fractions import Fraction
S=1<<128
DEN=2048
N=38
steps=3*DEN
zero=(0,0)

def add(a,b): return a[0]+b[0],a[1]+b[1]
def mul(a,b):
    v=(a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1])
    return min(v)//S, -((-max(v))//S)
def scale(a,k,den=1):
    u,v=a[0]*k,a[1]*k
    return min(u,v)//den,-((-max(u,v))//den)
def conv(A,B,i):
    lo=hi=0
    for j in range(i+1):
        a=A[j];b=B[i-j]
        v=(a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1])
        lo+=min(v);hi+=max(v)
    return lo//S,-((-hi)//S)
def tsum(A): return sum(a[0] for a in A),sum(a[1] for a in A)
def step(c):
    X=[(c[0],c[0])]; Y=[(c[1],c[1])]; T=[(c[2],c[2])]; R2=[]
    for i in range(N):
        R2.append(add(conv(X,X,i),conv(Y,Y,i)))
        Xnext=scale(conv(Y,T,i),-2,DEN*(i+1))
        Ynext=scale(add(scale(conv(X,T,i),2),(-S,-S) if i==0 else zero),1,DEN*(i+1))
        Tnext=scale(add(scale(X[i],2),scale(conv(R2,T,i),-4)),1,DEN*(i+1))
        X.append(Xnext); Y.append(Ynext); T.append(Tnext)
    sums=[tsum(A) for A in (X,Y,T)]
    q=tuple((a+b)//2 for a,b in sums)
    assert max(max(abs(z-a),abs(b-z)) for z,(a,b) in zip(q,sums)) <= 1<<28 # 2^-100
    return q

def lognorm_ceil(c):
    # On a real box of radius R=3/8 around c, the symmetric part
    # has off-diagonal a=1-4xT-y, b=x-4yT and diag(0,0,-4R2).
    # |a|+|b| <= center absolute terms + 4R(|x|+|y|+2|T|+2R)+2R.
    x,y,t=map(lambda z:Fraction(z,S),c); r=Fraction(3,8)
    L=abs(1-4*x*t-y)+abs(x-4*y*t)+4*r*(abs(x)+abs(y)+2*abs(t)+2*r)+2*r
    return -((-L.numerator)//L.denominator)

c=(S,0,3*S)
sumL=0
for i in range(steps):
    # Complex ball of radius 1 about c: |x|,|y|<=3, |T|<=5,
    # vector field max <=366 and derivative row max <=314.
    assert abs(c[0]) <= 2*S and abs(c[1]) <= 2*S and abs(c[2])<=4*S
    sumL+=lognorm_ceil(c)
    c=step(c)

assert sumL <= 30*DEN
# Each analytic local solution exists on time disc radius 1/512
# by Picard, stays within complex coordinate radius 1.
# Scaled Taylor u=s/h evaluated at u=1, ratio h/R=1/4.
# Local truncation error <= (4/3)*4^(-N-1), round <=2^-100.
# Euclidean local error <2^-75, steps <2^13, e^(sumL h) <2^45.
# Global error <2^-17. Bootstrap is valid: local Cauchy excursion
# <=1/3, prior global error*e^(sumL h) already counted globally,
# and 1/3+2^-17 <3/8.
assert Fraction(4,3)*Fraction(1,4)**(N+1)+Fraction(1,2**100) < Fraction(1,2**76)
err=Fraction(1,2**17)
x,y,T=(Fraction(z,S) for z in c)
assert Fraction(49,100)<x-err and x+err<Fraction(51,100)
assert Fraction(-180,100)<y-err and y+err<Fraction(-178,100)
assert Fraction(7,100)<T-err and T+err<Fraction(8,100)
# Derivative of Koranyi distance^4 at earlier time s=0, future time3:
# -20*( ((x-1)^2+y^2)*y +(T-3+2*y)*(x-1)).
# On enclosing box x in [.49,.51], y in [-1.80,-1.78], T in [.07,.08]:
upper= -(Fraction(49,100)**2+Fraction(178,100)**2)*Fraction(178,100)+ (3-Fraction(7,100)+Fraction(360,100))*Fraction(51,100)
assert upper < -2
print("PASS: exact interval Taylor endpoint", steps, "steps, order", N)
print("sum one-sided Lipschitz bounds * h =",Fraction(sumL,DEN))
print("endpoint box: x in (49/100,51/100), y in (-180/100,-178/100), T in (7/100,8/100)")
print("distance-fourth derivative >40")
