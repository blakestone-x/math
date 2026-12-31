#!/usr/bin/env python3
"""Supplementary exhaustive periodic-table and exact modular/subcube checks."""
from math import comb, factorial
from itertools import product

for m in range(1,5):
    good=best=attaining=rowchecks=0
    for z in range(1<<(m*m)):
        def f(a,b): return (z >> ((a%m)*m+(b%m))) & 1
        if any(f(a,h+b) and f(a,h+b+1) and f(a+h,b) and f(a+h+1,b)
               for a,h,b in product(range(m),repeat=3)):
            continue
        good+=1
        rows=[sum(f(a,t-a) for a in range(m)) for t in range(m)]
        for t in range(m):
            assert rows[t]+rows[(t+1)%m]<=m
            rowchecks+=1
        count=z.bit_count()
        assert count==sum(rows)
        if count>best:
            best,attaining=count,1
        elif count==best:
            attaining+=1
    print(f"M={m} tables={1<<(m*m)} valid={good} max_ones={best} maximizers={attaining} row_checks={rowchecks}")

period_checks=0
for modulus in range(2,17):
    for d in range(0,7):
        M=modulus*factorial(d)
        for u in range(21):
            for a in range(d+1):
                assert (comb(u+M,a)-comb(u,a))%modulus==0
                period_checks+=1
print(f"modular_period_checks={period_checks}")

incidence_checks=0
for n in range(2,31):
    for k in range(2,n+1):
        cubes=comb(n,k)*2**(n-k)
        edge_count=n*2**(n-1)
        square_count=comb(n,2)*2**(n-2)
        assert cubes*k*2**(k-1)==edge_count*comb(n-1,k-1)
        assert cubes*comb(k,2)*2**(k-2)==square_count*comb(n-2,k-2)
        incidence_checks+=2
print(f"subcube_incidence_checks={incidence_checks}")
print("PASS")

