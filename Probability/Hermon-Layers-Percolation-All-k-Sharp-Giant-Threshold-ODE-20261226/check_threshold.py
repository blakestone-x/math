#!/usr/bin/env python3
"""Exact rational-interval Euler iterates in Hermon Q5.4 candidate.
Analytic global Euler error <0.000474 proved separately in manuscript.
All arithmetic here uses Python integers only; no external packages."""
from fractions import Fraction
S = 10**18
H = 100000
h = S // H

def ceil_div(a, b):
    return -((-a) // b)

def mul(a, b):
    p = [x*y for x in a for y in b]
    return (min(p)//S, ceil_div(max(p), S))

def add(a, b):
    return (a[0]+b[0], a[1]+b[1])

def neg(a):
    return (-a[1],-a[0])

def exact(a):
    return (a,a)

assert S % H == 0
assert (h*h) % (2*S) == 0
step_hi = S-h+h*h//(2*S)
step_lo = step_hi-ceil_div(h**3,6*S*S)
e_step=(step_lo,step_hi)
e=v=w=exact(S)
results={}
for i in range(153200):
    x=i*h
    assert (x*x) % (2*S)==0
    q=mul(e,exact(x+x*x//(2*S)))
    b=add(exact(S),neg(q))
    v,w=(add(v,neg(mul(exact(h),mul(e,w)))),
         add(w,mul(exact(h),mul(b,v))))
    e=mul(e,e_step)
    if i+1 in (152800,153200):
        results[i+1]=v
        print(i+1, v)
assert results[152800] == (587206610528687,587206622091974)
assert results[153200] == (-649629439535038,-649629427934579)
bound=Fraction(474,10**6)
assert Fraction(results[152800][0],S)>bound
assert Fraction(results[153200][1],S)<-bound
print("PASS: exact first-zero bracket under manuscript analytic bound and angle lemma.")
