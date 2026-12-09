#!/usr/bin/env python3
"""Exact determinant identities for the three-label ordinary support."""
from itertools import product
import sympy as S

a,b,c,d=S.symbols("a b c d")
x,y,z=S.symbols("x y z")
p,q=S.symbols("p q")
F=-S.Matrix([[2,1+a-b,1+c-d],
             [1+a-b,2*a,a+c-1],
             [1+c-d,a+c-1,2*c]]).det()/2
J=a+d-b-c
def adjacent(r,s,t):
    return r**2+r*(s-t)**2-r*(s+t+2)+s*t-s-t+2
def opposite(r,s,t):
    return (1-r)**2-s*t
def sub(e,L):
    return S.expand(e.subs(dict(zip((a,b,c,d),L)),simultaneous=True))
n=0
for L in product((x,y,z),repeat=4):
    if len(set(L))!=3:continue
    r=next(q0 for q0 in L if L.count(q0)==2)
    s,t=[q0 for q0 in (x,y,z) if q0!=r]
    i,j=[i0 for i0,q0 in enumerate(L) if q0==r]
    if (i,j) in ((0,3),(1,2)):
        fact=(2*r-s-t+2)*opposite(r,s,t)
        jj=(2*r-s-t)**2
    else:
        fact=adjacent(r,s,t)
        jj=(s-t)**2
    assert S.expand(sub(F,L)-fact)==0,(L,fact)
    assert S.expand(sub(J,L)**2-jj)==0,L
    n+=1
assert n==36
print("ordered three-label placements: 36; adjacent/opposite determinant and angle identities verified")
assert S.expand(sub(F,(x,x,y,z))-sub(F,(x,y,z,x))
               +(x-y)*(x-z)*(2*x+y+z-3))==0
print("same repeated label: determinant difference = -(x-y)(x-z)(sum-3)")
assert S.expand(opposite(x,y,z)-opposite(y,x,z)
               -(x-y)*(x+y+z-2))==0
print("two different opposite repeats: determinant difference = (x-y)(x+y+z-2)")
mixed=adjacent(x,y,z).subs({x:p*p,y:1-p*q,z:q*q},simultaneous=True)
assert S.expand(mixed-(p*p+p*q-1)*(p*p-1+p*q*(p*q+q*q-2)))==0
print("different adjacent/opposite repeats: exact factorization and explicit second factor verified")
