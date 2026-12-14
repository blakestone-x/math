#!/usr/bin/env python3
"""Exact population and disjoint pair-ledger diagnostics for 2765."""
from collections import Counter
from itertools import combinations_with_replacement, product

count=Counter(); extreme={}; before={}
for B in (4,5):
  for a in range(5):
    for R in range(1,5):
      for L in combinations_with_replacement(range(4,22),R):
        t=2*B+3*a+sum(L);k=B+a+R
        if t>=21:continue
        M=4*a+sum(l+1 for l in L)
        A1=sum(l-1 for l in L); A2=sum(l-2 for l in L)
        assert M-1+A1==4*a+2*sum(L)-1
        for z,b,u,i in product(range(B),repeat=4):
          if not 2<=z+b+u or z+b+u+i>=B:continue  # nonpin-terminal criterion
          if max(L)==4 and not u:continue       # genuine hinges already dispatched
          j=k-z;e=21-t-u-i-j
          if e<0:continue
          assert i<=B-3
          assert e==21-3*B-M+z-u-i
          count[B]+=1
          b0=max(0,B-e)
          pre=z+u+2*i-A1
          raw=pre-b0; eq=z+u+2*i-A2-k
          assert raw<=0 and eq<0
          before[B]=max(before.get(B,-100),pre)
          extreme[B]=(max(extreme.get(B,(-100,-100))[0],raw),
                      max(extreme.get(B,(-100,-100))[1],eq))
          if B==4 and pre>0:
            assert A1==3 and i==1 and z+u==2 and (z,u) in [(1,1),(0,2)]
          if B==5:
            assert B-e==M-1-z+u+i>=0
            if M==5:assert u>=1 and z+i<=3
            else:assert M-1+A1>=9
assert set(count)=={4,5} and all(before[b]>0 for b in (4,5))
print("exact original roster counts:",sorted(count.items()))
print("strict m>w bound maxima before B0 and after, equality bound after:",before,extreme)

words=0; shares=0; pairs=0
for k in range(5,10):
    for sel in product((-1,0,1),repeat=k):  # absent, or chosen current-side endpoint
        used={};words+=1
        for g,b in enumerate(sel):
            if b<0:continue
            h=(g+1)%k
            # A local match uses the actual opposite diameter leaf from the
            # selected support. Half-period exchange is at the wrap only.
            for comp,end in ((g,b),(h,b^(h==0))):
                key=(g,comp,1-end) # actual double name, actual active leaf name
                assert key not in used
                used[key]=comp
        for a in range(k):
            bucket={p for p,c in used.items() if c==a}
            assert len(bucket)<=2
        shares+=sum({c for p,c in used.items() if p[0]==g}=={g,(g+1)%k}
                    for g in range(k) if sel[g]>=0)
        pairs+=len(used)
assert words==29403 and shares>0 and pairs==2*shares
print("two-jump no-group role test: words / shared double sites / distinct mixed pairs",words,shares,pairs)
print("PASS analytic debit diagnostics")
