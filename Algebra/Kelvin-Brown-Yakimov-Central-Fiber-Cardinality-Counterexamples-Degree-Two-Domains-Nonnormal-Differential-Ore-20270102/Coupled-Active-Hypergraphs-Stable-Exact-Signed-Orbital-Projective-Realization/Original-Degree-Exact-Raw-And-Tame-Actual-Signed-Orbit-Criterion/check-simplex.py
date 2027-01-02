"""Exact finite check of denominator and all quotient marginals.
The theorem uses the symbolic incidence/Fourier proof, not enumeration.
"""
from fractions import Fraction
from itertools import product
from collections import defaultdict

checks = 0
for p, d in [(2,2),(2,3),(2,4),(2,5),(3,2),(3,3),(3,4),(5,2),(5,3)]:
    V = list(product(range(p), repeat=d))
    def normal(v):
        for a in v:
            if a:
                u = pow(a,-1,p)
                return tuple((u*x)%p for x in v)
        return None
    lines = list(sorted({normal(v) for v in V if any(v)}))
    assert len(lines)==(p**d-1)//(p-1)
    def dot(v,w): return sum(x*y for x,y in zip(v,w))%p
    supports = [tuple(i for i,w in enumerate(lines) if dot(v,w)) for v in lines]
    assert len(set(supports))==len(lines)
    assert all(len(s)==p**(d-1) for s in supports)
    for a,b in product(range(p), repeat=2):
        m = {}
        for v in V:
            den=p**(d-1)
            m[v]=Fraction(-1+p*((dot(v,lines[0])==a)+(dot(v,lines[1])==b)),den)
            assert m[v].denominator==den
        assert sum(m.values())==p
        for i,w in enumerate(lines):
            marg=defaultdict(Fraction)
            for v,x in m.items(): marg[dot(v,w)] += x
            expected={j:((p if j==a else 0) if i==0 else
                         (p if j==b else 0) if i==1 else 1)
                      for j in range(p)}
            assert marg==expected
            checks+=1
print(f"PASS {checks:,} exact rotated quotient-marginal comparisons; all denominators p^(d-1).")
