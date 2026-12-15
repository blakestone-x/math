#!/usr/bin/env python3
"""Exact populated-column and two-bare/one-pin finite guards."""
for j in range(1,101):
    assert min(j,2)-1==int(j>=2)
exception=set()
for n in (25,26):
    for R in range(8,n+1):
        for h in range(4,n+1):
            for q in range(h+1):
                for c in range(2*q,n+1):
                    if q==0 and c: continue
                    for a in range(R+3*h-5,n+1):
                        e=n-a-c-(h-q)-1
                        if e<0: continue
                        assert e<=n-R-4*h+4-(c-q)<=6
                        if e==6: exception.add((n,R,h,q,c,a))
                        else: assert e//2+2<=R-4
assert exception=={(26,8,4,0,0,15)}
assert 15-8-2-2==3 and 1+2<=8-4
print("PASS original populated-column and pin population guards")
