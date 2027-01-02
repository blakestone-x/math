"""Exact diagnostic for the diagonal C_p in C_p^3 orbital example.

For three pair differences, marginal projections on O=C_p^2 have
kernels of size p, and every two distinct kernels span O.
Coherence here is equality of the three integer totals.
This checks the signed rational-lift formula and the binary parity
obstruction, not actual nonrealization at the original degree.
"""
from fractions import Fraction
from itertools import product

def compositions(total, length):
    if length == 1:
        yield (total,)
    else:
        for i in range(total + 1):
            for rest in compositions(total-i, length-1):
                yield (i,) + rest

checks = 0
for p, max_total in [(2,9), (3,5), (5,2)]:
    O = list(product(range(p), repeat=2))
    maps = (lambda u,v:u, lambda u,v:v, lambda u,v:(u-v)%p)
    for t in range(max_total+1):
        arr = list(compositions(t,p))
        for f0,f1,f2 in product(arr,repeat=3):
            f = (f0,f1,f2)
            # Inclusion-exclusion: all pair intersections are the singleton quotient.
            lift = {o:sum(Fraction(f[j][maps[j](*o)],p) for j in range(3))
                         - Fraction(2*t,p*p) for o in O}
            assert all((c*p*p).denominator == 1 for c in lift.values())
            assert sum(lift.values()) == t
            for j in range(3):
                for a in range(p):
                    assert sum(c for o,c in lift.items() if maps[j](*o)==a) == f[j][a]
            checks += 1
# At p=2, equal pair-orbit counts (1,1), each full orbit contributes
# an even number of odd pair differences. The three prescribed odd
# counts sum to 3, so no integer signed full table at degree t=2.
assert all((u+v+((u-v)%2))%2 == 0 for u,v in product(range(2),repeat=2))
assert (1+1+1)%2 == 1
# Amplifying by 2 already works in this example: one copy of each orbit.
for m in (lambda u,v:u, lambda u,v:v, lambda u,v:(u-v)%2):
    assert [sum(m(u,v)==a for u,v in product(range(2),repeat=2)) for a in range(2)] == [2,2]
print(f"PASS {checks:,} exact coherent triple-marginal lifts, denominator, and binary signed parity/amplification diagnostic.")
