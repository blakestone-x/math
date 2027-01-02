"""Exact integer checks of the anchored interaction reconstruction.

These test the splitting identity and marginal projections on several base sizes,
not the K-theory theorem or necessity for actual orders.
"""
from itertools import product, combinations
from collections import defaultdict
from random import Random

rng = Random(20270102)
checks = 0
for sizes in [(2,3),(3,2,2),(1,3,2),(2,2,2,3)]:
    axes = tuple(range(len(sizes)))
    points = tuple(product(*[range(k) for k in sizes]))
    O=tuple(product(range(2),repeat=2))
    supports = tuple( tuple(i for i in axes if i!=j) for j in axes )
    allJ = [j for r in range(len(axes)+1) for j in combinations(axes,r)]
    for trial in range(20):
        full={(u,o):rng.randrange(-4,5) for u in points for o in O}
        coeff=defaultdict(int)
        for J in allJ:
            for uJ in product(*[range(1,sizes[i]) for i in J]):
                for o in O:
                    coeff[J,uJ,o]=sum(full[u,o] for u in points
                                      if tuple(u[i] for i in J)==uJ)
        reconstructed = defaultdict(int)
        for (J,w,o),value in coeff.items():
            if not any(set(J)<=set(I) for I in supports):
                value += rng.randrange(-5,6)
            Jw=dict(zip(J,w))
            for u in points:
                factor=1
                for i,x in enumerate(u):
                    if i in Jw:
                        factor *= int(x==Jw[i])-int(x==0)
                    else:
                        factor *= int(x==0)
                reconstructed[u,o] += factor*value
        for k,I in enumerate(supports):
            def proj(o): return o[k%2]
            def marg(table):
                a=defaultdict(int)
                for u in points:
                    for o in O:
                        a[tuple(u[i] for i in I),proj(o)] += table[u,o]
                return a
            assert marg(full)==marg(reconstructed)
            checks+=len(marg(full))
print(f"PASS {checks:,} exact base-and-orbit marginal cell comparisons.")
