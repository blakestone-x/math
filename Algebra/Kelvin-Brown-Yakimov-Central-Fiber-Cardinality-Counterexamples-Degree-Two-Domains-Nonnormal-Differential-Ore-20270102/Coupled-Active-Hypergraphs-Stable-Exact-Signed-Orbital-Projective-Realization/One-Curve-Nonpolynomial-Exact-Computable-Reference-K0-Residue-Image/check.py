#!/usr/bin/env python3
"""Exact arithmetic checks for the finite-field genus-one coupled example."""
from fractions import Fraction
from itertools import product
from math import lcm

q=5
rhs=lambda x:(x**3+x+2)%q
assert (-4-27*4)%q != 0
squares={y*y%q for y in range(q)}
assert rhs(0)==rhs(2)==2 and 2 not in squares
assert rhs(1)==4
assert [y for y in range(q) if y*y%q==rhs(1)]==[2,3]
# Reduced affine zeros: p0,p2 degree 2, two points at x=1 degree 1.
# The remaining divisor point is rational infinity, v(f)=-6.
divisor=[(2,1),(2,1),(1,1),(1,1),(1,-6)]
invariants=[Fraction(deg*val,2)%1 for deg,val in divisor]
assert invariants==[0,0,Fraction(1,2),Fraction(1,2),0]
assert sum(invariants)%1==0
b=1
for u in invariants: b=lcm(b,u.denominator)
assert b==2

mats=(((1,0),(1,2)),((2,1),(0,1)))
for M in mats:
    assert all(sum(row)>0 for row in M)
    assert all(sum(M[i][j] for i in range(2))==2 for j in range(2))
    for a,bshift in product(range(2),repeat=2):
        assert any(M[(i+a)%2][(j+bshift)%2] !=
                   M[(i+a+1)%2][(j+bshift+1)%2]
                   for i,j in product(range(2),repeat=2))
assert all(sum(map(sum,M))==4 for M in mats)

# Exact local patch parameters: two rows at each of the four curve primes.
# Every nonnegative local pair with common rank R is given by (z,R-z).
cases=0
for R in range(7):
    images=set()
    for z in product(range(R+1),repeat=4):
        first=((z[0],z[1]),(R-z[0],R-z[1]))
        second=((z[2],z[3]),(R-z[2],R-z[3]))
        assert all(sum(M[i][j] for i in range(2))==R
                   for M in (first,second) for j in range(2))
        images.add((first,second))
        cases+=1
    assert len(images)==(R+1)**4
print("F5 cubic discriminant, selected residue degrees and local invariants: PASS")
print("common-column-rank local residue vectors:", cases)
print("target widths total 4, positive axis totals, rotational orbit failure: PASS")
print("all diagnostics PASS")
