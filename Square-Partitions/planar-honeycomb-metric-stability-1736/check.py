#!/usr/bin/env python3
"""Exact arithmetic diagnostics for the marked-curve estimate and merge ledger."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
if not __debug__: raise RuntimeError("Assertions must be enabled")

# a + i sqrt(3) b
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def neg(x):return (-x[0],-x[1])
def conj(x):return x[0],-x[1]
def mul(x,y):return x[0]*y[0]-3*x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def sq(x):return mul(x,conj(x))[0]
def total(a):
    z=(0,0)
    for x in a:z=add(z,x)
    return z
w=[(1,0)]
for _ in range(6):w.append(mul(w[-1],(Q(1,2),Q(1,2))))
assert w[6]==w[0] and sq(w[1])==1
def quadratic(U):
    # Unnormalized coordinates of the first-order vertex displacement.
    dz=[total(mul(U[k-1],w[(j*(k+1))%6]) for k in range(1,5)) for j in range(6)]
    assert total(dz)==(0,0)
    assert total(mul(conj(w[j]),dz[j]) for j in range(6))==(0,0)
    sides=[]
    area=0
    for j in range(6):
        edge=add(w[j+1],neg(w[j]))
        t=mul(conj(edge),add(dz[(j+1)%6],neg(dz[j])))
        sides.append(t)
        area+=mul(conj(dz[j]),dz[(j+1)%6])[1] # normalized twice-area coefficient
    # quadratic term of perimeter squared minus 8 sqrt(3) times signed area
    direct=sum(x[0] for x in sides)**2 + 18*sum(x[1]**2 for x in sides)-12*area
    a,b,c,d=U
    fourier=18*sq(a)+72*sq(b)+54*sq(d)+72*mul(b,d)[0]+90*sq(c)+54*mul(c,c)[0]
    assert direct==fourier and direct>=18*sum(map(sq,U))
    return direct

terms=0
for i,j in combinations_with_replacement(range(8),2):
    z=[0]*8
    z[i]=z[j]=1
    quadratic([(z[k],z[k+1]) for k in range(0,8,2)])
    terms+=1
assert terms==36
print('Hexagonal chord second variation: all',terms,'polarization tests matched')

L,U=Q(333,106),Q(355,113) # pi
r=Q(1862,1000) # upper bound on fourth root of 12
assert r**4>12
assert r**2 < 4*L*(1-Q(47,100))**2
assert Q(505,10000)*(128-6)-2*r>Q(1,100)*128
assert 2*U < 4*Q(1732,1000) and Q(1732,1000)**2<3
assert L**2 > 3*6*Q(8,10)**3
assert r < Q(6,10)*(1+Q(94,100))**2 and Q(94,100)**2<Q(9,10)
assert 4*Q(8,10)>1 and Q(12,10)<4
assert 8*L>2*r**2
print('Truncation, high-degree, unit-box, bowing and loop-payment guards passed')
