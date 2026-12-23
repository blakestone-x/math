#!/usr/bin/env python3
"""Exact square first and second minimum-spacing window obstruction."""
from itertools import combinations
from fractions import Fraction as F
from math import gcd, factorial
def N(a,b):return a*a+b*b
P=[(a,b) for a in range(-5,7) for b in range(-5,7)]
def scan(Rmax,threshold):
 C=set()
 def add(x,y,z,p):
  if z<0:x,y,z=-x,-y,-z
  if not(0<=x<z and 0<=y<z):return
  g=gcd(gcd(x,y),z);x,y,z=x//g,y//g,z//g
  r=N(x-z*p[0],y-z*p[1])
  if F(r,z*z)<=Rmax:C.add((x,y,z,r))
 for p in P:add(*p,1,p)
 for p,q in combinations(P,2):add(p[0]+q[0],p[1]+q[1],2,p)
 for p,q,r in combinations(P,3):
  dx,dy=2*(q[0]-p[0]),2*(q[1]-p[1]);ex,ey=2*(r[0]-p[0]),2*(r[1]-p[1])
  U,V=N(*q)-N(*p),N(*r)-N(*p)
  det=dx*ey-dy*ex
  if det:add(U*ey-dy*V,dx*V-U*ex,det,p)
 hi=[]
 for x,y,z,r in C:
  cnt=sum(N(x-z*a,y-z*b)<=r for a,b in P)
  if cnt>=threshold:hi.append((x,y,z,r,cnt))
 return len(C),sorted(hi)
assert scan(F(15012,1000),51)==(952,[(1,1,2,58,52)])
assert scan(F(12702,1000),44)==(608,[(1,1,2,50,44)])
def bad(p,q,Rmax,S):
 A=F(N(p[0]+q[0],p[1]+q[1]),16)
 B=Rmax-F(N(p[0]-q[0],p[1]-q[1]),16)
 C=S*S-A-B
 return B<0 or C>0 and C*C>4*A*B
# Window 1: 28 exterior points at norms through 49/2.
Q=[(x,y) for x in range(-13,14,2) for y in range(-13,14,2)
   if F(15012,1000)<F(N(x,y),4)<=F(49,2)]
assert len(Q)==28 and sum(N(*p)==98 for p in Q)==4
E=[set(j for j,q in enumerate(Q) if i!=j and bad(p,q,F(15012,1000),F(751,100)))
   for i,p in enumerate(Q)]
# Enumerate all proper colourings up to global permutation of colours.
# Choose next vertex by DSATUR; allow any existing colour or one new colour.
col=[-1]*len(Q);nodes=0
def colour(n):
 global nodes
 nodes+=1
 if n==len(Q):return True
 i=max((i for i,c in enumerate(col) if c<0),
       key=lambda i:(len(set(col[j] for j in E[i] if col[j]>=0)),len(E[i])))
 used={col[j] for j in E[i] if col[j]>=0}
 for c in range(min(6,max(col)+2)):
  if c not in used:
   col[i]=c
   if colour(n+1):return True
   col[i]=-1
 return False
assert not colour(0)
# Exact angular inequalities from rational pi upper bound and alternating Taylor.
def coslower(deg):
 x=F(deg)*F(355,113)/180
 return sum((-1)**k*x**(2*k)/factorial(2*k) for k in range(6))
for a,b,c,d in [(F(8825,1000),F(8825,1000),F(629,1000),F(51)),
                 (F(8825,1000),F(8619,1000),F(6197,10000),F(517,10)),
                 (F(8619,1000),F(8619,1000),F(6101,10000),F(524,10))]:
 assert coslower(d)>c
 assert max(x*x+y*y-2*c*x*y for x in [F(751,100),a] for y in [F(751,100),b])<58
# Window 2: 8 outer anchor points, all pair incompatible.
U=[(x,y) for x in [-7,-3,3,7] for y in [-7,-3,3,7] if N(x,y)==58]
assert len(U)==8
assert all(bad(p,q,F(12702,1000),F(703,100)) for p,q in combinations(U,2))
print("MEB counts 952,608; high records unique: (1/2,1/2), counts52,44")
print("Window1 exterior graph:",len(Q),"vertices,",sum(map(len,E))//2,"edges;",nodes,"exact search nodes; no 6-colouring")
print("Window2 eight mutually incompatible targets")
