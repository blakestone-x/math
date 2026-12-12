"""Exact finite checks for the variable-scale scalar theorem. Requires SymPy."""
from math import gcd
from fractions import Fraction as F
from functools import lru_cache
import sympy as S

@lru_cache(None)
def divs(n):
    return tuple(j for j in range(1,n+1) if not n%j)
@lru_cache(None)
def c(n,r):
    return n*int(not r%n)-sum(c(d,r%d) for d in divs(n) if d<n)
def mob(d):
    return S.mobius(d)

count=0
for P in range(1,200,2):
    if not mob(P): continue
    for d in divs(P):
        assert c(d,1)+c(d,1+P)==2*mob(d)
        assert c(2*d,1)+c(2*d,1+P)==0
        count+=1
print("PASS:",count,"odd-divisor terms and even-divisor cancellations.")

count=0
for P in (1,3,15,105,1155,15015):
    ds=divs(P)
    for Y in range(1,100):
        assert sum(int(mob(d))*(Y//d) for d in ds)==sum(gcd(i,P)==1 for i in range(1,Y+1))
        assert abs(sum(F(int(mob(d)),d) for d in ds if d<=Y))<=2
        count+=1
print("PASS:",count,"floor identities and signed partial-sum bounds.")

a,e,t,u,d,s,w,X,h=S.symbols("a e t u d s w X h",positive=True)
pi=S.pi
def check(q): assert S.simplify(q)==0
check(-2*pi*(e*u-2*a)*t/(e*d**2)+2*pi*e*u-
      (4*pi*a*t/(e*d**2)-2*pi*(t/d**2-e)*u))
check(S.limit((1-S.exp(-2*pi*t*u))/(2*pi*t),t,0)-u)
check(S.limit((1-S.exp(-4*pi*h*t))/(2*pi*t),t,0)-2*h)
check(2*pi*s*X*2*pi*(e*u-2*a)/(d**2*w)-4*pi**2*e*X*(u-2*a/e)*s/(d**2*w))
print("PASS: thermal reweighting, one-sided first-moment limits and shifted local kernel.")
