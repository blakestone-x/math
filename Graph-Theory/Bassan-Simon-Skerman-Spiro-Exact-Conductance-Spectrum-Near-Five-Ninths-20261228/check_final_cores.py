#!/usr/bin/env python3
"""Independent exact final-core conductance checker.

For each labeled hub graph, every allowed final core (0,1,2 bad
vertices; one bad-bad edge permitted only when t=2), and each residue
of g modulo 3, enumerate every cut up to complement. Integer comparison
only. Uses no floor-minimizer shortcut; confirms table, not the
analytic theorem that reduces arbitrary large graphs to these cores.
"""
from itertools import product
from collections import Counter
from fractions import Fraction

def conductance(edges, t, g):
    ncore = 3 + t
    deg = [sum(v in edge for edge in edges) for v in range(ncore)]
    m = len(edges) + 3*g
    best_num, best_den = 1, 1
    for hub in (-1, 0, 1, 2):
        for mask in range(1 << t):
            side = {3+j for j in range(t) if (mask >> j) & 1}
            if hub >= 0:
                side.add(hub)
            base_vol = sum(deg[v] for v in side) + (g if hub >= 0 else 0)
            base_internal = sum(u in side and v in side for u,v in edges)
            for j in range(g+1):
                vol = base_vol + 3*j
                if vol == 0 or vol == 2*m:
                    continue
                internal = base_internal + (j if hub >= 0 else 0)
                num, den = vol - 2*internal, min(vol,2*m-vol)
                if num*best_den < best_num*den:
                    best_num, best_den = num, den
    return best_num, best_den

def popcount(i):
    return bin(i).count("1")

def expected(a, t, b, masks, hubedges, s):
    if t == 0:
        return {
            (0,1):(2,2), (0,2):(1,1), (1,2):(1,2),
            (2,0):(2,1), (2,1):(1,0), (2,2):(3,2),
            (3,0):(4,1), (3,1):(3,0), (3,2):(5,2)
        }.get((a,s))
    if t == 1:
        d = popcount(masks[0])
        if a == 2 and d == 1:
            center = next(v for v in range(3) if sum(v in e for e in hubedges)==2)
            if not ((masks[0]>>center)&1):
                return None
            return {0:(2,2),1:(1,1)}.get(s)
        if (a,d,s) in ((2,2,1),(3,1,1)):
            return (1,2)
        if (a,d)==(3,2):
            return {0:(1,0),1:(3,2),2:(2,1)}[s]
        return None
    if t == 2 and a == 3:
        if not b and all(popcount(x)==2 for x in masks) and s==0:
            return (1,2)
        if b and masks[0]^masks[1]==7 and masks[0]&masks[1]==0 and s==0:
            return (1,2)
        if b and masks==(7,7) and s==2:
            return (1,2)
    return None

def main():
    survivors = Counter()
    families = Counter()
    tests=0
    for hb in range(8):
        hubedges = [e for i,e in enumerate(((0,1),(0,2),(1,2))) if (hb>>i)&1]
        a=len(hubedges)
        for t in range(3):
            for b in range(2 if t==2 else 1):
                allowed = range(8) if b else range(1,7)
                for masks in product(allowed, repeat=t):
                    edges = list(hubedges)
                    edges += [(u,3+j) for j,mask in enumerate(masks) for u in range(3) if (mask>>u)&1]
                    if b:
                        edges.append((3,4))
                    M=len(edges)
                    for s in range(3):
                        g=99+s
                        m=3*g+M
                        num,den=conductance(edges,t,g)
                        tests+=1
                        want=expected(a,t,b,masks,hubedges,s)
                        if num*9<=den*5:
                            assert want is None, (a,t,b,masks,s,num,den,want)
                            continue
                        A,r=(9*num-5*den)//2, m-den
                        assert (9*num-5*den)%2==0
                        assert want==(A,r), (a,t,b,masks,s,A,r,want)
                        assert Fraction(num,den)==Fraction(5,9)+Fraction(2*A,9*(m-r))
                        key=(a,t,b,tuple(sorted(map(popcount,masks))),s,A,r,M)
                        survivors[key]+=1
                        families[(A,(3*s+M-r)%9)]+=1
    assert sum(survivors.values())==62
    assert set(families)=={(1,5),(2,1),(3,6),(4,2),(5,7)}
    print("PASS",tests,"all-core/residue cases; 62 ordered-mask survivors")
    for k,v in sorted(survivors.items()):
        print(k,v)
    print("Value families:",sorted(families.items()))

if __name__=="__main__":
    main()
