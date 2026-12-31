#!/usr/bin/env python3
"""Exact finite diagnostics: complement incidence cosets, weighted character
cancellation with private uniform labels, and Abel coordinate interval algebra.
These test finite identities, not the asymptotic arithmetic estimates."""
from fractions import Fraction
from itertools import product
from math import gcd
count=0
for q in range(2,8):
 for u,v in product(range(q),repeat=2):
  # One active generator (u,v), one prime-self column (v,u).
  H={(a*u%q,a*v%q) for a in range(q)}
  for c in product(range(q),repeat=2):
   base=[((c[0]+v+x)%q,(c[1]+u+y)%q) for x,y in H]
   comp=[((c[0]+v-x)%q,(c[1]+u-y)%q) for x,y in H]
   assert set(base)==set(comp)
   for a,b in product(range(q),repeat=2):
    residues={ (a*x+b*y)%q for x,y in comp}
    annih=(a*u+b*v)%q==0
    assert (len(residues)==1)==annih
    if annih: assert residues=={(a*(c[0]+v)+b*(c[1]+u))%q}
    count+=1
print("PASS complement coset / annihilator",count)
count=0
for q in range(2,9):
 for a in range(1,q):
  for W in product(range(-2,3),repeat=2):
   # Equal draws of uniform private label imply balanced projected residue law.
   # All baseline rotations and signed rational deterministic weights preserve it.
   for c,d in product(range(q),repeat=2):
    sums=[Fraction(0) for _ in range(q)]
    for x,y in product(range(q),repeat=2):
     sums[(a*x+c)%q]+=W[0]
     sums[(a*y+d)%q]+=W[1]
    active=[sums[i] for i in range(q) if i%gcd(a,q)==0]
    # For nonprimitive a, baseline rotations can shift support; test each separately.
    for z in (c,d):
     f=[sum((a*x+z)%q==r for x in range(q)) for r in range(q)]
     assert set(f)==({gcd(a,q)} if gcd(a,q)==1 else {0,gcd(a,q)})
    if gcd(a,q)==1: assert len(set(sums))==1
    count+=1
print("PASS weighted finite private character rotations",count)
# Abstract tower-coordinate identity and exact integral with tau(s)=s.
count=0
for m in range(1,251):
 for j in range(1,101):
  h=Fraction(m+1)+Fraction(j,101)
  lo=h-1
  assert (h*h-lo*lo)/2==h-Fraction(1,2)
  assert (m+1)+Fraction(j,101)- (m+Fraction(j,101))==1
  count+=1
print("PASS Abel-unit interval and squared-profile mass identity",count)
