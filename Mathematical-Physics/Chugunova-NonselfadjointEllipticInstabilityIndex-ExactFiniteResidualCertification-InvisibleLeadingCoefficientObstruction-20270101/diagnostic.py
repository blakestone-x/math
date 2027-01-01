#!/usr/bin/env python3
"""Exact finite arithmetic checks accompanying the analytic obstruction."""
from fractions import Fraction as F
tests=0
# Integral/diffeomorphism identity is analytic. Check the rational strict margins.
assert F(49,16)>3
assert (F(7,4)-F(1,100))**2>3
assert F(4)-F(7,4)>F(1,100)
# Explicit Fourier entry formula: every adaptive finite block with K>2N is identical.
def A0(p,q):
    return (F(7,4)-2*p*q) if p==q else F(0)
def AK(p,q,K):
    return A0(p,q)-(F(p*q,2) if abs(p-q)==K else 0)
for N in range(0,20):
    K=max(3,2*N+1)
    for p in range(-N,N+1):
        for q in range(-N,N+1):
            assert AK(p,q,K)==A0(p,q)
            tests+=1
assert F(31,32)-F(23,24)==F(1,96)
assert F(3,2)-F(31,32)>F(1,96)
def fixed_principal_entry(p,q,K):
    # real and imaginary rational parts; b Fourier amplitude 1/4
    return ((F(31,32)-p*p) if p==q else F(0),
            F(p-q,4) if abs(p-q)==K else F(0))
for N in range(0,20):
    K=max(3,2*N+1)
    assert F(1,8)*(1-F(2,K))>=F(1,24)
    for p in range(-N,N+1):
        for q in range(-N,N+1):
            assert fixed_principal_entry(p,q,K)==fixed_principal_entry(p,q,0)
            tests+=1
print(f"PASS exact rational gap margins both families; {tests} identical finite Fourier entries (40 cutoffs).")
