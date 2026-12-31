#!/usr/bin/env python3
"""Finite diagnostic for the sharp disjoint-terminal SDR count.
Not used in the analytic proof. Enumerates all exact-L clique lists up to
row order, terminal sizes sorted and relabeled as disjoint consecutive sets.
"""
from itertools import combinations, combinations_with_replacement
from math import comb, prod

def masks(n,k):
    return [sum(1<<i for i in t) for t in combinations(range(n),k)]

def count(rows):
    seen={0}
    for row in rows:
        nxt=set()
        for s in seen:
            u=row & ~s
            while u:
                b=u & -u
                nxt.add(s|b)
                u-=b
        seen=nxt
    return len(seen)

cases=0
systems=0
equal=0
for L in range(1,4):
    for m in range(1,4):
        for sizes in combinations_with_replacement(range(L,5),m):
            for outside in (0,1):
                n=sum(sizes)+outside
                if n>8:continue
                terms=[]
                j=0
                for d in sizes:
                    terms.append(((1<<d)-1)<<j)
                    j+=d
                lists=masks(n,L)
                for r in range(L+1):
                    bound=(comb(L,r+1)+(sizes[0]-L)*comb(L,r))*prod(sizes[1:])
                    assert count([((1<<L)-1)]*r+terms)==bound
                    cases+=1
                    for rows in combinations_with_replacement(lists,r):
                        got=count([*rows,*terms])
                        assert got>=bound,(L,sizes,outside,r,rows,got,bound)
                        systems+=1
                        equal+=(got==bound)
print(f'PASS parameter_cases={cases} row_systems={systems} equality_systems={equal}')

