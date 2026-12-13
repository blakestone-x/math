#!/usr/bin/env python3
"""Exact low/bridge/high synthesis arithmetic for the candidate unit gap."""
from fractions import Fraction as Q

A_LOWER, ALPHA = Q(37973,10000), Q(1)
LOW_END, HIGH_START = A_LOWER, Q(344)
TAU, SIGMA = Q(324), Q(274)
assert A_LOWER/LOW_END == ALPHA

margin = HIGH_START-TAU*ALPHA-25*SIGMA/HIGH_START
assert margin == Q(15,172) > 0
assert 1+25*SIGMA/HIGH_START**2 > 0

c,d = Q(16,3),Q(160,3)
M = [[TAU*Q(11,400)-1,-c,-d],
     [-c,3*TAU-SIGMA-c*c-576,-c*d],
     [-d,-c*d,16*SIGMA-d*d]]
d1=M[0][0]; d2=M[0][0]*M[1][1]-M[0][1]**2
det=(M[0][0]*(M[1][1]*M[2][2]-M[1][2]**2)
     -M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])
     +M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]))
assert (d1,d2,det)==(Q(791,100),Q(35579,50),Q(689968,25))
assert min(d1,d2,det)>0
print("PASS low exact cutoff",LOW_END)
print("PASS high margin at t=344",margin)
print("PASS optimized PSD principal minors",d1,d2,det)
