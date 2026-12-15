"""Finite ledger cross-check for 3141 D, not a geometric search."""
from collections import Counter
from itertools import product

if not __debug__:
    raise RuntimeError('Enable assertions.')

def route(u,i,A,both):
    assert u+i<=3
    if i==0 and u<=2:
        return 'pin-free'
    if both:
        return 'C'
    assert i>=1 and 3+u<=A<=4
    if u==0:
        return 'B'
    assert u==1 and A==4
    return 'A'

def summary(word,c):
    print(word,'total',sum(c.values()),
          *[k+'='+str(c[k]) for k in ('pin-free','A','B','C')])

no_cut = Counter()
for u,i,A,L,t in product(range(4),range(4),range(5),range(3),range(3)):
    if A+L+t < 5+u+i:
        continue
    no_cut[route(u,i,A,L==t==2)] += 1
summary('no-cut',no_cut)

cut = Counter()
for u,i,A,g,k_C,j_E in product(range(4),range(4),range(5),range(1,4),
                                range(4),range(4)):
    k = (4-A)+k_C
    if j_E < g+i+u+k:
        continue
    assert u+i<=2
    cut[route(u,i,A,False)] += 1
summary('cut',cut)
