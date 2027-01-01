#!/usr/bin/env python3
"""Independent exact finite test: CF hit on each final Farey gap vs ordered-denominator formula."""
from fractions import Fraction as F
from math import gcd

def farey(n):
    out = [(0,1)]
    a,b,c,d=0,1,1,n
    while c<=n:
        out.append((c,d))
        if c==d: break
        k=(n+b)//d
        a,b,c,d=c,d,k*c-a,k*d-b
    return out

def cf_denoms(p,q,limit):
    # p/q is an interior rational with reduced denominator > limit.
    # Either terminal CF expansion has exactly the same list below limit.
    p0,q0 = p,q
    r,s=0,1
    out=set()
    while q0:
        a,p0,q0=p0//q0,q0,p0%q0
        if a==0: continue
        for m in range(1,a+1):
            v=m*s+r
            if v>limit: return out
            out.add(v)
        r,s=s,a*s+r
    return out

def independent(N,H):
    fs=farey(N+H)
    z=F()
    for (a,r),(b,s) in zip(fs,fs[1:]):
        assert b*r-a*s==1 and r+s>N+H
        den=cf_denoms(a+b,r+s,N+H)
        if any(N<=q<=N+H for q in den):
            z+=F(1,r*s)
    return z

def formula(N,H):
    return sum((F(1,r*(N+j-r)) for j in range(H+1)
                for r in range(j+1,N)
                if gcd(r,N+j)==1),F())

def main():
    cases=0
    for N in range(3,46):
        for H in range(N-1):
            assert independent(N,H)==formula(N,H),(N,H)
            cases+=1
    print("PASS",cases,"exact Farey/continued-fraction comparisons")
if __name__=="__main__": main()
