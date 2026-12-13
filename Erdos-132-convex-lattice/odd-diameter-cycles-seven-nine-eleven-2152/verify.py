#!/usr/bin/env python3
"""Exact auxiliary guards and cyclic bookkeeping for the analytic proof."""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter

def constants():
    H=F(35,100)
    D=F(114,100)
    assert F(22,7)/9<H
    assert 1-D**2*(H/2)**2 > F(97,100)**2
    assert (D-1)/F(97,100)<F(15,100)
    assert F(1,2)-H**2/24>F(49,100)
    assert 1-H**2/2>F(93,100)
    assert 1-H**2/8>F(98,100)
    assert 2*F(98,100)*F(93,100)>1
    assert H/2<F(3,12)
    assert F(925,1000)*(1-H**2/6)>F(90,100)
    assert F(90,100)>(D+F(1,2))*H
    assert 1-F(925,2000)<F(54,100)
    assert 1-H**2/6>F(97,100)
    assert 1-(3*H/2)**2/2>F(85,100)
    assert F(85,100)**2*F(97,100)>F(54,100)

def words():
    total=Counter()
    tight=Counter()
    for h in (7,9,11):
        for k in range(4,h+1):
            for cuts in combinations(range(h),k):
                lengths=[(cuts[(i+1)%k]-cuts[i])%h for i in range(k)]
                assert sum(lengths)==h
                assert sum(l>=5 for l in lengths)<=1
                for i,l in enumerate(lengths):
                    if l<6:continue
                    # Relabel so the positive block starts at 0. Edge j
                    # joins j to j+1 modulo h.
                    cut={(j-cuts[i]-1)%h for j in cuts}
                    exterior_joins={h-1,l-1}
                    exterior_sites={h-1,l}
                    assert len(exterior_joins)==len(exterior_sites)==2
                    assert exterior_joins<=cut
                    assert not (set(range(l)) & exterior_sites)
                    assert h-l>=3
                    total[h]+=1
                    if l-6<2:continue
                    tight[h]+=1
                    assert (h,k,l)==(11,4,8)
                    assert cut-exterior_joins=={l,l+1}
    print('Labeled cut masks permitting a block of length >= 6:',
          [total[h] for h in (7,9,11)])
    print('After two exterior debits:',
          [tight[h] for h in (7,9,11)])
    print('All remaining masks have two separate inner cuts.')

if __name__=='__main__':
    constants()
    words()
