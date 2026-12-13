#!/usr/bin/env python3
"""Independent common-denominator correction transfer for alpha=2."""
from fractions import Fraction as Q
from math import isqrt

N=65536; ROOT_SCALE=10**9; TERM_SCALE=10**18; ALPHA=Q(2)
B0=Q(77984921,50000000); A0=(2-B0)/8; D0=1+Q(5,2)*B0

def root_up(value):
    target=value.numerator*ROOT_SCALE*ROOT_SCALE; den=value.denominator
    lo=isqrt(target//den); hi=lo+1
    while lo*lo*den>target: lo-=1
    while hi*hi*den<=target: hi+=1
    assert lo*lo*den<=target<hi*hi*den
    return hi

total=0; previous=None
for j in range(N,0,-1):
    delta=Q(j,6*N); z=delta*delta
    potential=(A0+D0*z)/(Q(1,4)-z)**2
    if previous is not None: assert potential<previous
    previous=potential
    q=root_up(potential); s=root_up(Q(q*q,ROOT_SCALE*ROOT_SCALE)+ALPHA)
    term=(2*ROOT_SCALE*TERM_SCALE)//(q+s)
    assert Q(term,TERM_SCALE)<=ALPHA/Q(q+s,ROOT_SCALE)
    total+=term

gain=Q(total,TERM_SCALE*12*N)
endpoint=-Q(2581853,10**6)+gain
assert total==41517578042670183505794
assert gain>Q(52792330,10**9)
assert endpoint>-Q(2529060670,10**9)
print("PASS exact total",total)
print("PASS gain > 0.052792330")
print("PASS conditional c_* > -2.529060670")

