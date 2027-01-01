#!/usr/bin/env python3
"""Finite residual checks after the analytic classification; no external packages."""
from math import gcd

def orbit(n,a,b):
    start=(a,b); x,y=start; terms=set(); length=0
    while True:
        terms.add(x); length+=1
        x,y=y,(x+y)%n
        if (x,y)==start: return terms,length
        assert length<=n*n

def rank(n):
    x,y=0,1
    for k in range(1,n*n+1):
        x,y=y,(x+y)%n
        if x==0: return k
    raise AssertionError(n)

print('Finite composite residuals: modulus, normalized seeds, zero-free seeds, maximum zero-free coverage')
# Every reduced sequence visits 1; reindex there. Including b=0 is harmless.
for n in (4,6,8,12,14,18,21,28):
    records=[(b,*orbit(n,1,b)) for b in range(n)]
    zf=[(b,s,l) for b,s,l in records if 0 not in s]
    mx=max((len(s) for b,s,l in zf),default=0)
    assert mx<n-1
    print(n,len(records),len(zf),mx)
print('Rank base fixtures (p, z(p), z(p^2), F_z mod p^2)')
for p,z in ((2,3),(3,4),(5,5),(7,8)):
    assert rank(p)==z and rank(p*p)==p*z
    x,y=0,1
    for i in range(z): x,y=y,(x+y)%(p*p)
    assert x%p==0 and x%(p*p)!=0
    print(p,z,rank(p*p),x)
print('Small prime prior synthesis: normalized reduced seeds, periods')
for p in (2,3,5,7,13,17):
    reduced=[]
    for b in range(p):
        s,l=orbit(p,1,b)
        if s==set(range(1,p)):reduced.append((b,l))
    assert bool(reduced)==(p in (5,13,17))
    print(p,reduced)
print('PASS: finite residual checks only; main theorem is the analytic reduction')
