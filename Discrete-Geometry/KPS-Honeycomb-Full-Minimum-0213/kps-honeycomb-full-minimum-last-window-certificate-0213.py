#!/usr/bin/env python3
"""Exact full honeycomb last-window local obstruction certificate. Python stdlib only."""
from itertools import combinations
from math import gcd
from collections import Counter
def N(a,b): return a*a+a*b+b*b
# Coordinates of the honeycomb normalized by its period generator and multiplied by 3.
P=[(a,b) for a in range(-12,16) for b in range(-12,16)
   if a%3==b%3 and a%3!=0]
assert len(P)==162
C=set()
def add(x,y,z,p):
    if z<0: x,y,z=-x,-y,-z
    if not (0<=x<3*z and 0<=y<3*z): return
    g=gcd(gcd(x,y),z)
    x,y,z=x//g,y//g,z//g
    r=N(x-z*p[0],y-z*p[1])
    assert 4*r<=261*z*z
    C.add((x,y,z,r))
for p in P: add(*p,1,p)
npair=ntriple=0
for p,q in combinations(P,2):
    if N(q[0]-p[0],q[1]-p[1])<=261:
        npair+=1
        add(p[0]+q[0],p[1]+q[1],2,p)
for p,q,r in combinations(P,3):
    dx,dy=q[0]-p[0],q[1]-p[1]
    ex,ey=r[0]-p[0],r[1]-p[1]
    A,B=2*dx+dy,dx+2*dy
    C1,D=2*ex+ey,ex+2*ey
    U,V=N(*q)-N(*p),N(*r)-N(*p)
    det=A*D-B*C1
    if det==0: continue
    x,y=U*D-B*V,A*V-U*C1
    if 4*N(x-det*p[0],y-det*p[1])>261*det*det: continue
    ntriple+=1
    add(x,y,det,p)

assert len(C)==2551
high=[]
for x,y,z,r in sorted(C):
    Q=[(a,b) for a,b in P if N(x-z*a,y-z*b)<=r]
    if len(Q)>=56: high.append((x,y,z,r,len(Q)))
assert high==[(1,1,1,63,58),(2,2,1,63,58)]
print("MEB points/pairs/triples/candidates:",len(P),npair,ntriple,len(C))
print("High records:",high)
# Relative to p=(1,1)/3, the twelve boundary vectors in cyclic order.
V=[(-6,-3),(-3,-6),(3,-9),(6,-9),(9,-6),(9,-3),
   (6,3),(3,6),(-3,9),(-6,9),(-9,6),(-9,3)]
assert set(V)=={(a-1,b-1) for a,b in P if N(a-1,b-1)==63}
# Verify cyclic order by successive positive determinants and total one turn:
# all vertices listed once in six ordered sign quadrants (Cartesian x=a+b/2, y=b).
# For any retained ten, successive retained vectors are at most three steps apart.
assert all(V[i][0]*V[(i+1)%12][1]-V[i][1]*V[(i+1)%12][0]>0 for i in range(12))
assert sum(V[i][1]<0 and V[(i+1)%12][1]>=0 for i in range(12))==1
for k,cap in [(1,27),(2,63),(3,144)]:
    assert max(N(V[i][0]-V[(i+k)%12][0],V[i][1]-V[(i+k)%12][1]) for i in range(12))==cap
# Local exact incompatibility: no center of norm >= 261/50 can cover both.
from fractions import Fraction as F
def bad(p,q):
    A=F(N(p[0]+q[0],p[1]+q[1]),36)
    B=F(29,4)-F(N(p[0]-q[0],p[1]-q[1]),36)
    E=F(261,50)**2-A-B
    return B<0 or (E>0 and E*E>4*A*B)
A=[(9,0),(0,9),(-9,9),(-9,0),(0,-9),(9,-9)]
B=[(10,-2),(-2,10),(-8,10),(-8,-2),(-2,-8),(10,-8)]
Q0,Q5,Y=(7,4),(7,-11),(10,-5)
allpts=A+B+[Q0,Q5,Y]
assert all((x-y)%3==0 and x%3 in (0,1) and 63<N(x,y)<=93 for x,y in allpts)
assert all(bad(a,b) for i,a in enumerate(A) for b in A[i+1:])
def possible(p):return [k for k,a in enumerate(A) if not bad(a,p)]
assert [possible(p) for p in B]==[[k] for k in range(6)]
assert [possible(p) for p in [Q0,Q5,Y]]==[[0,1],[4,5],[0,5]]
assert all(bad(p,q) for p,q in [(B[1],Q0),(B[4],Q5),(Q0,Y),(Q5,Y)])
print("Anchor compatibility:",[possible(p) for p in B], [possible(p) for p in [Q0,Q5,Y]])
print("All four required cross incompatibilities and all 15 anchor pairs verified.")
