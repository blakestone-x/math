#!/usr/bin/env python3
"""Exact honeycomb index 28 certificate. Python stdlib only."""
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
    assert r<=63*z*z
    C.add((x,y,z,r))
for p in P: add(*p,1,p)
npair=ntriple=0
for p,q in combinations(P,2):
    if N(q[0]-p[0],q[1]-p[1])<=252:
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
    if N(x-det*p[0],y-det*p[1])>63*det*det: continue
    ntriple+=1
    add(x,y,det,p)
assert len(C)==2371
generators=[(a,b) for a in range(-7,8) for b in range(-7,8) if N(a,b)==28]
assert len(generators)==12
highcount=0
maxpoints=0
for x,y,z,r in C:
    Q=[(a,b) for a,b in P if N(x-z*a,y-z*b)<=r]
    maxpoints=max(maxpoints,len(Q))
    if len(Q)<56: continue
    highcount+=1
    for a,b in generators:
        classes={(((a+b)*A+b*B)%84,(-b*A+a*B)%84) for A,B in Q}
        assert len(classes)<=55
assert maxpoints==58
print("points",len(P),"pairs",npair,"triples",ntriple,"candidates",len(C),"high",highcount,"maximum",maxpoints)
print("No candidate disk meets all 56 residue classes for any index-28 triangular sublattice.")
