#!/usr/bin/env python3
"""Exact parameter arithmetic diagnostic; NOT a finite-group order enumeration."""
from fractions import Fraction as F
from math import gcd,lcm
import json
LIMIT=4096
def prime_powers(n):
    prime=[True]*(n+1);prime[0]=prime[1]=False
    for p in range(2,int(n**.5)+1):
        if prime[p]:prime[p*p:n+1:p]=[False]*((n-p*p)//p+1)
    out=[]
    for p in range(2,n+1):
        if prime[p]:
            q=p
            while q<=n:
                out.append((q,p));q*=p
    return sorted(out)
def primes(n):
    ans=set()
    if n%2==0:
        ans.add(2)
        while n%2==0:n//=2
    i=3
    while i*i<=n:
        if n%i==0:
            ans.add(i)
            while n%i==0:n//=i
        i+=2
    if n>1:ans.add(n)
    return ans
count=0;minmargin=None;maxratio=F(0);checks=0;exception=0
for q,p in prime_powers(LIMIT):
  for eps in (1,-1):
    m=q-eps;b=q+eps;d=gcd(4,m);h=q*q+eps*q+1;j=q*q+1
    P=q**6; K=m**3*b*b*h*j//d; N=P*K
    h3=m*h//d;h4=b*j//d;mp=m//gcd(m,2);H0=lcm(mp,h,h4);hstar=max(m,h3,h4)
    E=p
    while E<4:E*=p
    s=E//p
    assert p in (2,3) or s==1
    assert s<=3 and K%p and K%m==K%h3==K%h4==0 and h3%(m//d)==0 and h3//(m//d)==h
    assert gcd(h,h4)==1 and K%H0==0 and hstar>=1
    for ell in primes(m)|primes(b)|primes(h)|primes(j):
      if K%ell:continue
      if ell!=2:
        assert (mp%ell==0) or (h4%ell==0) or (h%ell==0 and m%ell!=0)
      checks+=1
    if p==2:assert K%2
    elif h4%2:assert d==4 and m%4==0;exception+=1
    if q>=4:
      ratio=F(hstar,H0);maxratio=max(maxratio,ratio)
      assert ratio<F(1,10)
      a=F(q**4*d,4*m*m);bc=F(q**6,3);c=F(q*q,4)
      margin=min(a,bc,c)-s*(1+ratio)
      assert margin>0
      minmargin=margin if minmargin is None else min(minmargin,margin)
      if p!=2 and h4%2:assert F(q*q*b*b*h*j,24)>=s
    count+=1
# Four explicit small parameter cases, using their proof constants
assert 3*8319 < 729*8320*F(12,39)
assert 3*8319 < 729*8320*F(4,80)
assert 729*8320*F(3,24*81*4)==2340>=3*127
assert F(81,16)>3*F(6,5) and F(729,3)>3*F(6,5) and F(729,4)>3*F(6,5)
assert F(9*4*7*10,24)==105>=3
assert 20160*F(6,3*7)>2*314
assert 20160*F(4,4*15)==1344>2*314
assert 20160*F(2,4*16*15)==42>=2*8
assert 25920*F(4,4*5)==5184>2*404
assert 25920*F(6,3*9)==5760>=2*80
assert 405*F(16,4*9)*F(2,3)==120>=4
print(json.dumps({"status":"PASS","q_limit":LIMIT,"prime_power_form_cases":count,"prime_coverage_checks":checks,"odd_h4_exception_cases":exception,"generic_min_margin":str(minmargin),"generic_max_ratio":str(maxratio),"small_case_assert_lines":11},indent=2))

