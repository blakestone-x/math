from itertools import combinations
from random import Random

def clique(n, E, d):
    return any(all((u,v) in E for u,v in combinations(Y,2))
               for Y in combinations(range(n),d))

def ftp(n, edges, d):
    # Enumerate safe outer arc selections. For these chosen sets a feasible
    # selection of middle arcs exists iff enough activated incidences fit
    # the remaining unit-cost budget; this is independent of clique counting.
    m=d*(d-1)//2
    need=2*m
    budget=3*m+d
    for X in range(1<<len(edges)):
        if X.bit_count()+need>budget:
            continue
        for Y in range(1<<n):
            remaining=budget-X.bit_count()-Y.bit_count()
            if remaining<need:
                continue
            activated=sum(((Y>>u)&1)+((Y>>v)&1)
                          for j,(u,v) in enumerate(edges) if X>>j&1)
            if activated>=need:
                return True
    return False

rng=Random(251701)
checks=0
for n in (4,5):
    possible=list(combinations(range(n),2))
    for R in range(1<<len(possible)):
        E=[e for j,e in enumerate(possible) if R>>j&1]
        for d in range(4,n+1):
            assert ftp(n,E,d)==clique(n,set(E),d), (n,E,d)
            checks+=1
for _ in range(75):
    n=6
    E=[e for e in combinations(range(n),2) if rng.random()<.45]
    for d in (4,5,6):
        assert ftp(n,E,d)==clique(n,set(E),d), (n,E,d)
        checks+=1
print("PASS",checks,"graph/target cases")
