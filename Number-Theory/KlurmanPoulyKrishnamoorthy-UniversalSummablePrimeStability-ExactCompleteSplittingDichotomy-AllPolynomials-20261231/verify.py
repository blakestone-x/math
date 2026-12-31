#!/usr/bin/env python3
"""Exact finite tests of modular subset averaging and large-prime count bounds."""
from itertools import product
from fractions import Fraction
from math import gcd
N=0
for q in range(2,13):
 for k in range(1,13):
  for b in range(q):
   nzero=sum((b+sum(bits))%q==0 for bits in product((0,1),repeat=k))
   assert nzero<=2**(k-1)
   N+=1
print("PASS fair subset nonzero bound with arbitrary previous residue",N)
N=0
for d in range(2,30):
 for e in range(1,30):
  for q in range(2,100):
   if q//gcd(q,e)>=d:
    assert all(e*k%q!=0 for k in range(1,d))
    N+=1
print("PASS multiplicity order criterion",N)
# Given eta<delta/(32D), active fraction > inactive fraction.
N=0
for d in range(2,40):
 for D in range(d,80):
  delta=Fraction(d-1,d);eta=delta/(64*D)
  assert (delta-D*eta)/2>2*D*eta
  N+=1
print("PASS exact active/inactive separation",N)
