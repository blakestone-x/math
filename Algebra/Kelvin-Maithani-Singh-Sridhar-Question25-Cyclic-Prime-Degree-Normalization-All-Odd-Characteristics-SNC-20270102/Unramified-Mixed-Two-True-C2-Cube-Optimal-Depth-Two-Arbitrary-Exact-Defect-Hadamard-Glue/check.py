#!/usr/bin/env python3
"""Exact finite checks of the binary incidence and conductor-layer matrices."""
from fractions import Fraction
from itertools import product
V=[(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1)]
B=[[sum(x*y for x,y in zip(v,w))%2 for w in V] for v in V]
J=[[1]*7 for _ in V]
I=[[int(i==j) for j in range(7)] for i in range(7)]
def mul(a,b):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*b)] for row in a]
def rank2(rows):
 a=[list(row) for row in rows]; r=0
 for j in range(len(a[0])):
  k=next((i for i in range(r,len(a)) if a[i][j]),None)
  if k is None:continue
  a[r],a[k]=a[k],a[r]
  for i in range(len(a)):
   if i!=r and a[i][j]:a[i]=[x^y for x,y in zip(a[i],a[r])]
  r+=1
  if r==len(a):break
 return r
assert mul(B,B)==[[2*I[i][j]+2 for j in range(7)] for i in range(7)]
inv=[[Fraction(B[i][j],2)-Fraction(1,4) for j in range(7)] for i in range(7)]
assert mul(B,inv)==I
for a in product((0,1),repeat=7):
 b=[16-2*sum(x*y for x,y in zip(row,a))+sum(a) for row in B]
 assert min(b)>=2
 assert [sum(x*y for x,y in zip(row,b)) for row in B]==[64-4*x for x in a]
lin=[[v[j] for v in V] for j in range(3)]
quad=[[v[j]*v[k] for v in V] for j,k in [(0,1),(0,2),(1,2)]]
assert rank2(lin)==3 and rank2(lin+quad)==6
assert all(sum(row)==4 for row in lin) and all(sum(row)==2 for row in quad)
kern=[x for x in product((0,1),repeat=7) if all(sum(a*b for a,b in zip(row,x))%2==0 for row in lin+quad)]
assert kern==[(0,)*7,(1,)*7]
print('PASS Fano B², rational inverse, 128 integer exponent profiles, six-row rank and exact nullspace, 4/2 moment lift.')

