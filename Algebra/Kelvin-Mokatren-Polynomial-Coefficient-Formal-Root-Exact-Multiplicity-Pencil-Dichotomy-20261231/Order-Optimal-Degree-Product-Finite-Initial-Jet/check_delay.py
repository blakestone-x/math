"""Exact independent-of-floating arithmetic corroboration of the lower family."""
from fractions import Fraction
from math import comb

def binom(a,j):
    c=Fraction(1)
    for h in range(j):
        c*=Fraction(a-h,h+1)
    return c

def coeff(k,r,L,n):
    out={}
    if n==0: out[1]=Fraction(1)
    if n==r: out[0]=Fraction(1)
    for ell in range(1,n+1):
        if (n-ell)%r: continue
        j=(n-ell)//r
        exp=1+(L-k)*ell-j
        c=binom(Fraction(1,k),ell)*binom(1-k*ell,j)
        out[exp]=out.get(exp,Fraction(0))+c
    return {e:c for e,c in out.items() if c}

cases=coefficients=0
for k in range(2,6):
  for r in range(1,8):
    for L in range(k,k+7):
      first=1+r*(L-k+2)
      for n in range(first+1):
        c=coeff(k,r,L,n)
        assert any(e<0 for e in c)==(n==first),(k,r,L,n,c)
        coefficients+=1
      cases+=1
print(f"PASS {cases} lower-family inputs; {coefficients} exact Laurent coefficients; first failure matches in every case")
