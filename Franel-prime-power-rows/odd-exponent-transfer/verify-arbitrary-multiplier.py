#!/usr/bin/env python3
"""Verify the arbitrary-multiplier block congruence directly on odd powers."""
from math import comb


def v_p(a,p):
    v=0
    while a%p==0:
        a//=p
        v+=1
    return v


def row(n):
    b=1
    for k in range(n+1):
        yield b
        if k < n:
            b=b*(n-k)//(k+1)


checks = powerchecks = 0
for p in (5,7,11,13):
    for a in (p-1,p,p+1,p+2,2*p-1,2*p,2*p+3,p*p,p*p+1):
        h = v_p(a,p)
        for q in (1,2,3) if p==5 and a<=2*p else (1,2):
            P=p**q
            child=list(row(a*P-1))
            parent=list(row(a*(P//p)-1))
            total_mod=p**(3*(q+h))
            for r in (3,5,11):
                ratio=pow(2,a*r*(P-P//p),total_mod)
                assert (sum(pow(y,r,total_mod) for y in child)
                       -ratio*sum(pow(y,r,total_mod) for y in parent))%total_mod==0
                powerchecks += 1
                for b in range(a):
                    w=v_p(comb(a-1,b),p)
                    mod=p**(3*q+h+r*w)
                    ratio=pow(2,a*r*(P-P//p),mod)
                    s=sum(pow(y,r,mod) for y in child[b*P:(b+1)*P])
                    t=sum(pow(y,r,mod) for y in parent[b*(P//p):(b+1)*(P//p)])
                    assert (s-ratio*t)%mod==0, (p,a,q,r,b,w)
                    checks+=1
print(f"PASS: {checks} arbitrary-multiplier block comparisons; "
      f"{powerchecks} full-row comparisons.")
