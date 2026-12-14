#!/usr/bin/env python3
"""Exact polynomial-arc competitor; no numerical root or integration."""
from fractions import Fraction as F
from math import isqrt

if not __debug__:raise RuntimeError("Enable assertions")
a,x,y,d,e,f,s,t=[F(j,10000) for j in (1538,2390,1602,1685,2566,2442,1692,2150)]
half=F(1,2)
assert 0<a<d<t<x<half and 0<y<s<f<e<half
chords=[(x-a,y),(d-x,e-y),(-d,f-e),(half-x,s-y),(t-d,half-e)]
R,C,G,r,b=[X*X+Y*Y for X,Y in chords]
u=F(35,1000);v=F(39,1000)
w=(F(3,10)-3*(a*y+x*e-y*d+d*f)-u*R-v*C)/G
h=(3*(s/2-x*s+y/2-a*y)-u*R-F(3,10))/r
z=(F(3,10)-3*(-d*f+d/2-e*t+t/2)+w*G)/b
assert (w,h,z)==(F(-206905299,2854601000),F(-3808313,113670000),F(1163104701,6140581000))
print("bends",u,v,w,h,z)
corners=[(0,0),(a,0),(x,y),(d,e),(0,f),(half,s),(t,half),(half,0),(0,half),(half,half)]
corners=[tuple(map(F,v)) for v in corners]
edges=[(1,2),(2,3),(3,4),(2,5),(3,6)]
bends=[u,v,w,h,z]
def det(U,V):return U[0]*V[1]-U[1]*V[0]
def area(face):
    q=F(0)
    for i,j in zip(face,face[1:]+face[:1]):
        q+=det(corners[i],corners[j])/2
        if (i,j) in edges or (j,i) in edges:
            sign=1 if (i,j) in edges else -1
            k=edges.index((i,j) if sign==1 else (j,i))
            X,Y=chords[k]
            q+=sign*bends[k]*(X*X+Y*Y)/6
    return q
areas=[area(face) for face in [(0,1,2,3,4),(1,7,5,2),(4,3,6,8),(2,5,9,6,3)]]
assert areas==[F(1,20)]*3+[F(1,10)]
print("quarter areas",*areas)
def sqrtbox(r):
    T=10**15
    n=isqrt((r*T*T)//1)
    assert F(n,T)**2<=r<F(n+1,T)**2
    return F(n,T),F(n+1,T)
lo=hi=2*a
margin=1
for (i,j),(X,Y),m in zip(edges,chords,bends):
    assert (X,Y)==tuple(q-p for p,q in zip(corners[i],corners[j]))
    margin=min(margin,abs(X)-abs(m*Y),abs(Y)-abs(m*X))
    lower,upper=sqrtbox(X*X+Y*Y)
    k=1+m*m/6-m**4/40
    lo+=4*lower*k
    hi+=4*upper*(k+m**6/112)
assert margin>F(18,100000)
print('minimum coordinate derivative magnitude > 18 / 100000')
assert F('4.229705')<lo<hi<F('4.229706')
S,T=sqrtbox(F(10))
assert F('26.02461')<S*(4+lo)<T*(4+hi)<F('26.02462')
print('4.229705 < competitor < 4.229706')
print('26.02461 < exterior-once, unit cells < 26.02462')
