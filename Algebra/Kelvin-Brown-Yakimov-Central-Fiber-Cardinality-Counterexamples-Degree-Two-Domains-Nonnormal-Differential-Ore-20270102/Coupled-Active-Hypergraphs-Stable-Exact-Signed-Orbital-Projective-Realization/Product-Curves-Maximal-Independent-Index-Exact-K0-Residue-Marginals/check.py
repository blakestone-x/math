#!/usr/bin/env python3
"""Exact integral sparse-support interaction diagnostic, including signed arrays."""
from itertools import product, combinations
from math import prod
import random

rng=random.Random(20270102)
cases=entries=tests=0
for m in (2,3,4):
    axes=tuple(range(m))
    subsets=[J for s in range(m+1) for J in combinations(axes,s)]
    for trial in range(160):
        b=[rng.randint(1,4) for _ in axes]
        mark_sizes=[[rng.randint(1,3) for _ in range(2)] for i in axes]
        supports=[p for p in product(range(2),repeat=m) if rng.randrange(4)]
        if not supports: supports=[(0,)*m]
        data={p:{j:0 for j in product(*(range(mark_sizes[i][p[i]]) for i in axes))}
              for p in supports}
        def complement(J):
            return tuple(i for i in axes if i not in J)
        def key(p,J):
            return tuple(p[i] for i in J)
        def add_interaction(out,p,J,pJ,a,z):
            if key(p,J)!=pJ: return
            # z times tensor of differences on J, distinguished on omitted axes.
            Jc=complement(J)
            coeff=z*prod(b[i] for i in Jc)
            for mask in range(1<<len(J)):
                j=[0]*m
                sign=1
                for t,i in enumerate(J):
                    if mask&(1<<t): j[i]=a[t]
                    else: sign=-sign
                out[p][tuple(j)]+=sign*coeff
        for J in subsets:
            for pJ in sorted(set(key(p,J) for p in supports)):
                for a in product(*(range(1,mark_sizes[i][p0]) for i,p0 in zip(J,pJ))):
                    z=rng.randint(-5,5)
                    for p in supports: add_interaction(data,p,J,pJ,a,z)
        # Check each necessary marginal and recover pure interaction coefficients.
        recon={p:{j:0 for j in data[p]} for p in supports}
        for J in subsets:
            B=prod(b[i] for i in complement(J))
            groups={}
            for p in supports:
                pJ=key(p,J)
                marg={}
                for j,v in data[p].items():
                    a=tuple(j[i] for i in J)
                    marg[a]=marg.get(a,0)+v
                assert all(v%B==0 for v in marg.values())
                if pJ in groups: assert marg==groups[pJ]
                else: groups[pJ]=marg
                tests+=len(marg)
            for pJ,marg in groups.items():
                for a,z in marg.items():
                    if all(x>0 for x in a): # pure W_J basis coefficients
                        for p in supports: add_interaction(recon,p,J,pJ,a,z//B)
        assert data==recon
        cases+=1; entries+=sum(len(tab) for tab in data.values())

# Independent b1=b2=2 example: total index satisfied, row divisor fails.
for M in (((2,1),(0,1)),((3,2),(1,2))):
    assert sum(map(sum,M))%4==0
    assert any(sum(row)%2 for row in M)
    assert all(sum(row)>0 for row in M)
    assert all(sum(M[i][j] for i in range(2))>0 for j in range(2))
print("signed sparse product systems:",cases)
print("exact array entries reconstructed:",entries)
print("marginal entries checked:",tests)
print("degree-4 and degree-8 crossing index obstructions: PASS")
print("all diagnostics PASS")
