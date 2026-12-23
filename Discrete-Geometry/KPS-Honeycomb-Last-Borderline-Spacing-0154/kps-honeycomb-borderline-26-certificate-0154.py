#!/usr/bin/env python3
"""Exact honeycomb borderline e26 certificate. Python stdlib only."""
from itertools import combinations
from math import gcd
from collections import Counter
def N(a,b): return a*a+a*b+b*b
# Coordinates of the honeycomb normalized by its period generator and multiplied by 3.
P=[(a,b) for a in range(-9,13) for b in range(-9,13)
   if a%3==b%3 and a%3!=0]
assert len(P)==98
C=set()
def add(x,y,z,p):
    if z<0: x,y,z=-x,-y,-z
    if not (0<=x<3*z and 0<=y<3*z): return
    g=gcd(gcd(x,y),z)
    x,y,z=x//g,y//g,z//g
    r=N(x-z*p[0],y-z*p[1])
    assert 4*r<=117*z*z
    C.add((x,y,z,r))
for p in P: add(*p,1,p)
npair=ntriple=0
for p,q in combinations(P,2):
    if N(q[0]-p[0],q[1]-p[1])<=117:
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
    if 4*N(x-det*p[0],y-det*p[1])>117*det*det: continue
    ntriple+=1
    add(x,y,det,p)
assert (npair,ntriple,len(C))==(2704,22366,402)
hist=Counter()
hi=set()
for x,y,z,r in C:
    n=sum(N(x-z*a,y-z*b)<=r for a,b in P)
    hist[n]+=1
    if n>=26: hi.add((x,y,z,r,n))
want={(a,b,2,117,26) for a,b in [(1,1),(1,4),(2,5),(4,1),(5,2),(5,5)]}
assert hi==want
assert sum(hist.values())==402
print("Candidates:",len(C),"max count:",max(hist),"high centers:",sorted(hi))
# Independently verify the last finite residue classification directly.
generators=[(a,b) for a in range(-5,6) for b in range(-5,6) if N(a,b)==13]
assert len(generators)==12
for A,B,z,r,n in hi:
    assert z==2 and r==117
    Q=[(2*a,2*b) for a,b in P if N(2*a-A,2*b-B)<=117]
    assert len(Q)==26
    for a,b in generators:
        # period lattice basis v=(a,b), R_60 v=(-b,a+b), determinant13.
        # Q coordinates are numerator over6, so reduce adjugate images mod 6*13.
        classes={(((a+b)*x+b*y)%78,(-b*x+a*y)%78) for x,y in Q}
        assert len(classes)==25
print("All six offsets and twelve generators: 25 distinct classes, not 26.")
