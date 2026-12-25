#!/usr/bin/env python3
"""Exact rational audit of the three-neighbor adoption table and angular identity."""
from fractions import Fraction as F
from itertools import product
from math import comb
import sympy as sp
rows=[]
for u in product(range(4),repeat=3):
    if sum(u)!=3: continue
    row=[]
    for i in range(3):
        M=F(1,3) if u==(1,1,1) else F(int(u[i]>=2))
        R=F(comb(u[i],2)+u[i]*u[(i+1)%3],3)
        row.append(M/4+F(17,24)*R+F(1,72))
    assert sum(row)==1 and min(row)>=F(1,72)
    rows.append((u,row))
assert len(rows)==10
a,b,c=sp.symbols("a b c")
y=(a,b,c)
J=(b-c,c-a,a-b)
M=[3*t*t-2*t**3+2*a*b*c-t for t in y]
R=[y[i]*J[i] for i in range(3)]
assert sp.expand((sum(J[i]*M[i] for i in range(3))-(a-b)*(a-c)*(b-c)).subs(c,1-a-b))==0
assert sp.expand(sum(J[i]*R[i] for i in range(3))-sum(y[i]*J[i]**2 for i in range(3)))==0
for u,row in rows: print(u,*row)
print("PASS all 10 exact rational rows; angular identities")
