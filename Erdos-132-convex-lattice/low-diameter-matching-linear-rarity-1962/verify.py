"""Exact arithmetic and cut-order diagnostics, not replacements for the incidence proof."""
from fractions import Fraction as F
from itertools import combinations
assert 128 < 6**3
assert F(32,3)**4 > (45*F(129,256))**3
margin = F(57,2)*(1-F(278,32768)) - 56*F(129,256)
assert margin > 0 and margin * 32768**4 > 57+150
print('arithmetic PASS; linear coefficient slack',margin)

# Enumerate ordered cut supports by all allowed subsets of a small grid.
# Each point used, disjoint endpoint pairs alternate.
rows=0
for s in range(1,5):
    for t in range(1,5):
        for mask in range(1,1<<(s*t)):
            E=[divmod(z,t) for z in range(s*t) if mask>>z&1]
            if len({x for x,y in E})!=s or len({y for x,y in E})!=t:continue
            if any((x-u)*(y-v)<0 for (x,y),(u,v) in combinations(E,2)):continue
            assert (0,0) in E and (s-1,t-1) in E
            assert max(s-1,t-1)*2>=s+t-2
            rows+=1
print('small ordered cut graphs PASS',rows)
