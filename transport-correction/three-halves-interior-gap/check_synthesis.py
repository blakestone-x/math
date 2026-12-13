#!/usr/bin/env python3
"""Exact low/high synthesis arithmetic for alpha=3/2."""
from fractions import Fraction as Q

ALPHA=Q(3,2); A=Q(37973,10000); T=Q(499); RHO=Q(323); SIGMA=Q(276)
assert A/ALPHA==Q(37973,15000)
margin=T-RHO*ALPHA-25*SIGMA/T
assert margin==Q(671,998)>0
c,d=Q(16,3),Q(160,3)
M=[[RHO*Q(11,400)-1,-c,-d],[-c,3*RHO-SIGMA-c*c-576,-c*d],[-d,-c*d,16*SIGMA-d*d]]
d1=M[0][0]; d2=M[0][0]*M[1][1]-M[0][1]**2
det=(M[0][0]*(M[1][1]*M[2][2]-M[1][2]**2)
     -M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])
     +M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]))
assert (d1,d2,det)==(Q(3153,400),Q(2410541,3600),Q(62572,75))
assert min(d1,d2,det)>0
print("PASS alpha=3/2 low endpoint",A/ALPHA)
print("PASS alpha=3/2 high margin",margin)
print("PASS alpha=3/2 multiplier minors",d1,d2,det)
