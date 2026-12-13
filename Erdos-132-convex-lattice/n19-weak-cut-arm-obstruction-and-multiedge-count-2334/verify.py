"""Exact cut scale and disjoint checks of the last structural rows."""
from fractions import Fraction as F
from itertools import product
from collections import Counter

p = F(159,1000)
lo,hi = F(10765,10000),F(10766,10000)
assert lo**2 < 1+p < hi**2
assert F(3987,10000)**2 < p
assert (2-p)*(hi+1) < F(38231,10000)
assert p*(8-p)*(3*lo+1)*(lo-1) > F(635,1000)**2
assert F(38231,10000)-F(635,1000) < 8*F(3987,10000)
print('p=159/1000 cosine comparison: strict')

# f=1. Every vacant at the K2 is F1 or A2. The triple rule
# excludes A2 next to either vacancy; TWO excludes F1/F1.
states = ('F','A','C')     # C is occupied
def apply(left,right):
    if 'C' not in (left,right):
        return '2291' if 'A' in (left,right) else 'TWO'
    if 'F' in (left,right):
        return 'Cut-F'
    return 'allowed'
print('K2 pairs', sorted(Counter(apply(x,y) for x,y in product(states, repeat=2)).items()))

# beta>=3 and f>=1. Count all integer pairs with the basic
# 4*beta+2*f+r<=18, with r>=1. For beta=3,f=2 the
# indispensable non-star, non-bare-P4 block costs at least two more.
feasible = {(beta,f) for beta in range(3,10) for f in range(1,10)
            if 4*beta+2*f+1 <= 18}
assert feasible == {(3,1),(3,2)}
assert 4*3+2*2+1+2>18
# Fix the K2 at block zero. t is in edges, not vertices.
# Extra vertices have already been excluded by the f=1 identity.
rows = Counter()
for t in product(range(2,6),repeat=3):
    if max(t)<4:
        continue
    excess = sum(k-2 for k in t)
    for word in product(states,repeat=4):
        r = word.count('C')
        if not r or excess + r + word.count('A') > 4:
            continue
        if any(k>=3 and 'F' in (word[j],word[j+1]) for j,k in enumerate(t)):
            continue
        assert sorted(t)==[2,2,4] and r in (1,2)
        gate = apply(word[-1],word[0])
        assert gate!='allowed'
        rows[r,gate] += 1
print('beta=3 terminal rows by occupied count and last test',sorted(rows.items()))
