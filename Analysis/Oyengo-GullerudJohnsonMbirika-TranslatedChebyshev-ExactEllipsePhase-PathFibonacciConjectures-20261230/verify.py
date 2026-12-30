#!/usr/bin/env python3
"""Exact integer replay, no dependencies."""
from fractions import Fraction

def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return trim(c)
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return trim(c)
def neg(a): return [-x for x in a]
def mod(a,b):
    a=a[:]
    assert b[-1]==1
    while len(a)>=len(b):
        a=add(a, [0]*(len(a)-len(b))+[-a[-1]*x for x in b])
    return a
def evalpoly(a,x):
    y=0
    for z in reversed(a): y=y*x+z
    return y

f0,f1=[1],[0,-1]
for n in range(2,9):
    f0,f1=f1,add(mul([0,-1],f1),neg(f0))
f8minus=add(f1,[-34])
C=[-33,23,-8,1]
assert f8minus==[-33,0,-10,0,15,0,-7,0,1]
assert f8minus==mul([1,0,1],[C[i//2] if i%2==0 else 0 for i in range(7)])
assert all(evalpoly(C,r)!=0 for r in [-33,-11,-3,-1,1,3,11,33])
P=add([0,4],mul([-1,1],[8,-1]))
H=add(mul([0,1],mul(P,P)),[-132,-264,-132])
assert H==[-132,-200,-340,185,-26,1]
rem=mod(H,C)
assert rem==[462,-1208,251]
assert 16*Fraction(5,4)**2-20*Fraction(5,4)+5==5
print("PASS f8 factorization, cubic rational-root test, exact H mod C =",rem,"and m=5 threshold")
