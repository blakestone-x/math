#!/usr/bin/env python3
"""Exact coarse terminal-column upper-count checks for vacant-leg defects."""
for n in (25,26):
    for R in range(8,n+1):
        for h in range(4,n+1):
            for B in range(2,h):
                for b in range(1,B):
                    if b!=1 and R<10:
                        continue
                    # c-q and g-q are nonnegative; use the maximal e across them.
                    e=n-R-4*h+2+2*B-b
                    if e<0:continue
                    k=min(e,h-B-1+2*b,(e+2*b)//2)
                    assert k+b<=R-4
print("PASS one vacant leg or long-path multi-leg population bounds")
