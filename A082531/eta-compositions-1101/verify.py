"""Exact integer and rational replay; no third-party packages needed."""
from fractions import Fraction as Q
from math import isqrt
from itertools import count
def coefficients(d):
    c=[0]*(d+1)
    for k in count(1):
        if k*(3*k-1)//2>d+1: break
        for g in (k*(3*k-1)//2,k*(3*k+1)//2):
            if g<=d+1: c[g-1]=(-1)**(k+g)
    return c
c=coefficients(501)
pref=0
J=[]
for n,x in enumerate(c):
    pref+=x
    J.append(pref+(J[n-4] if n>=4 else 0))
assert J[:7]==[1,0,0,0,0,-1,-2] and max(J[1:])==0
f=[1]; u=[1]
for n in range(1,501):
    f.append(-sum(c[j]*f[n-j] for j in range(1,n+1)))
    u.append(n//4+1-sum(J[j]*u[n-j] for j in range(1,n+1)))
assert u==f
published=[1,1,1,2,3,5,7,10,14,21,32,48,70,101,148,219,325,479,704,1033,1519,2238,3300,4860,7149,10516,15478,22792,33560,49404,72713,107022,157536,231914,341405,502561,739758,1088915,1602917,2359580,3473411,5112955]
assert f[1:43]==published
print('PASS 42 published coefficients; 500 nonconstant weighted-composition coefficients.')
# Real leading constants: certify every digit printed in the conjecture.
def interval_sum(c,l,h):
    L=sum((a*(l if a>=0 else h)**j for j,a in enumerate(c) if a),Q(0))
    U=sum((a*(h if a>=0 else l)**j for j,a in enumerate(c) if a),Q(0))
    return L,U
s='67933436998999272416578901698478357993644125641201'
l=Q(int(s),10**len(s)); h=l+Q(1,10**len(s)); r=Q(7,10)
assert h<r
D=len(c)-1
err=r**(D+1)/(1-r)
assert interval_sum(c,l,l)[0]>err and interval_sum(c,h,h)[1]<-err
dr=[(j+1)*c[j+1] for j in range(D)]
dL,dH=interval_sum(dr,l,h)
E=r**D*((D+1)/(1-r)+r/(1-r)**2)
dL-=E;dH+=E
assert dH<0
Al=1/(h*h*(-dL));Ah=1/(l*l*(-dH))
for v,b,L,H in [('0.666953457161016631166386',10**24,Al,Ah),('1.47202915703312788636092648',10**26,1/h,1/l)]:
    assert Q(v)<L<=H<Q(v)+Q(1,b)
print('PASS rational isolation of the printed A and B decimal prefixes.')
# Polygon/argument principle check: S-scaled Gaussian integers for polynomials.
S=10**16
trunc=c[:181]
R=Q(9,10)
eps=Q(1,10**6)
assert R**181/(1-R)+Q(1000,S)<eps
def gval(x,y):
    a=b=0
    for v in reversed(trunc):
        a,b=(a*x-b*y)//S+v*S,(b*x+a*y)//S
    return a,b
def wind(X,Y,r,N,expect):
    assert X*X+Y*Y<=(R-r)**2
    pts=[]
    for k in range(4):
        for j in range(N):
            u,v,den=N*N-j*j,2*N*j,N*N+j*j
            for _ in range(k):u,v=-v,u
            x=(X+r*Q(u,den))*S; y=(Y+r*Q(v,den))*S
            pts.append(gval(x//1,y//1))
    bound=200*r/N+2*eps
    mn=min(x*x+y*y for x,y in pts)
    assert mn>bound**2*S**2, (X,Y,r,float(isqrt(mn)/S),float(bound))
    w=0
    for (x,y),(a,b) in zip(pts,pts[1:]+pts[:1]):
        det=x*b-y*a
        w+=int(y<=0<b and det>0)-int(b<=0<y and det<0)
    print('winding',X,Y,r,len(pts),w,'; vertex margin >',Q(isqrt(mn)*10000//S,10000))
    assert w==expect
wind(0,0,R,2048,3)
wind(Q(679,1000),0,Q(1,200),256,1)
wind(Q(422,1000),Q(774,1000),Q(1,200),256,1)
# Reflection supplies the conjugate disk.
print('PASS three simple poles, no others through |z|=9/10.')
