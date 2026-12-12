"""Rational leading Möbius coefficients. Python 3.10+, unoptimized."""
from pathlib import Path
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from functools import lru_cache
from math import log2,prod
import runpy
import sys

if not __debug__: raise RuntimeError("Assertions must be enabled")
leading=runpy.run_path(str(Path(__file__).with_name("trees.py")))["leading"]

@lru_cache(None)
def subboxes(D):
    # Bitset of complete cell choices, by subbox and parity.
    boxes=Counter()
    masks=[[0]*d for d in D]
    for j,T in enumerate(product(*map(range,D))):
        for i,e in enumerate(T): masks[i][e]|=1<<j
    off=(1<<prod(D))-1
    def rec(i,mask,sign):
        if i==len(D):
            boxes[mask]+=sign
            return
        for B in range(1,1<<D[i]):
            part=sum(x for j,x in enumerate(masks[i]) if (B>>j)&1)
            rec(i+1,mask&part,sign*(-1)**(D[i]-B.bit_count()))
    rec(0,off,1)
    assert len(boxes)==prod((1<<d)-1 for d in D)
    return tuple(boxes.items())

def split(d):
    p=2
    while d>1:
        if not d%p:
            yield p
            d//=p
        else:p+=1

def coefficients(b):
    # Slots on an edge can have any names. Combine equal masks with
    # their pre-marking weights before summing the finite differences.
    total=Counter()
    classes=Counter()
    for D,choices,weight in leading(b,detail=True):
        classes[D,choices]+=weight
    for (D,choices),weight in classes.items():
        values=Counter()
        for mask,sgn in subboxes(D):
            q=(choices&mask).bit_count()
            if q>1: values[q]+=sgn*q
        for q,v in values.items():
            if v: total[q]+=v*weight
    primes=Counter()
    for q,v in total.items():
        for p in split(q): primes[p]+=v
    return {p:primes[p] for p in sorted(primes) if primes[p]},len(classes)

def report(b):
    out,n=coefficients(b)
    assert all(v.denominator==1 for v in out.values())
    approx=sum(v*log2(p) for p,v in out.items())
    print("b",b,"distinct size/mask pairs",n,"prime:coefficient",
          ",".join(f"{p}:{v}" for p,v in out.items()),"log2 (diagnostic only)",f"{approx:.5g}",flush=True)
    if b==1: assert out=={2:4}
    if b==2: assert out=={2:-68,3:42}

if __name__=="__main__":
    for b in range(1,1+(int(sys.argv[1]) if len(sys.argv)>1 else 4)): report(b)
