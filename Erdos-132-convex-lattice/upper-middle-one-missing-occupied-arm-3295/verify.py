#!/usr/bin/env python3
"""Exact original integer population bounds (not a geometry search)."""
for n in (25,26):
    for R in range(8,n+1):
        for h in range(4,n+1):
            for B in range(2,h):
                for q in range(1,h+1):
                    for slack in range(B-1):
                        g=q+slack
                        for f in range(B-1-slack):
                            j=h-q-f
                            if j<0: continue
                            a=R+3*h-3-B
                            c=2*g
                            e=n-a-c-j
                            if e<0: continue
                            assert e<=n-R-4*h+1+2*B-(c-q)-(g-q)
                            k=min(e,h-B,(e+1)//2)
                            assert k<=2 and k+2<=R-4
print("PASS exact one-missing-arm population and column surcharge bounds")
