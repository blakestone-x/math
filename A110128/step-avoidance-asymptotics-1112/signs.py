"""Literal verification of the oriented first and mixed second moments."""
from fractions import Fraction as Q
from itertools import permutations
from math import factorial,prod

checks=0
for n in range(4,9):
    z=factorial(n)
    for r in range(1,n+2):
        for s in range(1,n+2):
            m,p=0,0
            for perm in permutations(range(n)):
                gaps=[perm[i+r]-perm[i] for i in range(n-r)]
                plus=gaps.count(s)
                minus=gaps.count(-s)
                m+=plus; p+=plus*minus
            def pairs(t):
                u=max(n-t,0)
                return u*(u-1)-2*max(n-2*t,0)
            assert Q(m,z)==Q(max(n-r,0)*max(n-s,0),n*(n-1))
            assert Q(p,z)==Q(pairs(r)*pairs(s),prod(range(n-3,n+1)))
            checks+=2
print(checks,'exact signed-moment comparisons against literal permutations')
