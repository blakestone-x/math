#!/usr/bin/env python3
"""Finite stress tests for the analytic active-set theorem, no third-party packages."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb, gcd, isqrt

def plus(x, y):
    return tuple(a+b for a, b in zip(x, y))

def minus(x, y):
    return tuple(a-b for a, b in zip(x, y))

def rank(rows):
    pivots = {}
    for row in rows:
        while any(row):
            i = next(i for i, x in enumerate(row) if x)
            if i not in pivots:
                pivots[i] = row
                break
            p = pivots[i]
            a, b = row[i], p[i]
            g = gcd(a, b)
            row = tuple((b//g)*x - (a//g)*y for x, y in zip(row, p))
    return len(pivots)

def norm(v, generic):
    if not generic:
        return (sum(x*x for x in v),)
    # Map integer coefficients v to the plane by a sufficiently large
    # transcendental T. Coordinate powers are 3^i and 3^(k+i), k=len(v).
    # Squaring gives two disjoint copies of all unordered quadratic
    # monomial coefficients. Compare via the top block, in decreasing
    # exponent order. The rational rank equals rank of this block.
    k = len(v)
    return tuple(v[i]*v[j]*(1 if i == j else 2)
                 for i in reversed(range(k)) for j in reversed(range(i+1)))

def circuits(P):
    groups = defaultdict(list)
    for x in P:
        groups[plus(x,x)].append((x,x))
    for x, y in combinations(P, 2):
        groups[plus(x,y)].append((x,y))
    C = []
    for g in groups.values():
        for (a,b), (c,d) in combinations(g, 2):
            w = Counter()
            for x, coeff in [(a,1), (b,1), (c,-1), (d,-1)]:
                w[x] += coeff
            assert all(w.values()) and len(w) in (3,4)
            C.append((w, a, c, b, d))
    return C, groups

def balanced_blocks(P, C, label, tally):
    for (w, xa, _, xb, _), (z, ya, _, yb, _) in product(C, C):
        if set(w) & set(z):
            tally['overlapping_blocks'] += 1
        by = defaultdict(list)
        for x, y in product(w,z):
            if x != y:
                by[label(x,y)].append((x,y))
        for L, edges in by.items():
            sx, sy = Counter(), Counter()
            for x, y in edges:
                sx[x] += z[y]
                sy[y] += w[x]
            if any(sx.values()) or any(sy.values()):
                continue
            assert len(w) == len(z) == 4
            links = {x: set() for x in w}
            for x, y in edges:
                links[x].add(y)
            four = False
            for x, xx in combinations(w, 2):
                q = links[x] & links[xx]
                if len(q) >= 2:
                    y, yy = list(q)[:2]
                    assert len({x,xx,y,yy}) == 4
                    assert plus(x,xx) == plus(y,yy)
                    four = True
                    if set(w) & set(z):
                        tally['overlapping_C4'] += 1
                    break
            if four:
                continue
            assert len(edges) == 8 and all(len(X)==2 for X in links.values())
            assert plus(xa,xb) == plus(ya,yb)
            tally['balanced_C8'] += 1
            if rank([minus(x,xa) for x in w]) == 1:
                tally['collinear_C8'] += 1

def check(P, generic, tally, full=False):
    n = len(P)
    def label(x,y):
        return norm(minus(x,y),generic)
    mu = Counter(label(x,y) for x,y in combinations(P,2))
    d = len(mu)
    r = d - rank(mu)
    vec = defaultdict(set)
    for x,y in product(P,P):
        if x != y:
            vec[minus(y,x)].add(x)
    A, S = set(), set()
    B = E = 0
    for v,X in vec.items():
        if len(X) > 1:
            A |= X
            S.add(norm(v,generic))
            B += len(X)
            E += len(X)*(len(X)-1)
            assert len(X) <= (r+1)**2
    C, groups = circuits(P)
    if full:
        balanced_blocks(P,C,label,tally)
    assert A == set().union(*(set(w) for w,*_ in C))
    nbr = defaultdict(set)
    T, H = set(), set()
    for w, a, b, c, d0 in C:
        t, u = label(a,b), label(b,c)
        nbr[t].add(u)
        nbr[u].add(t)
        h = max(label(a,c), label(b,d0))
        assert h > max(t,u)
        H.add(h)
        T.update(label(i,j) for i,j in combinations(w,2))
        for y in P:
            W = Counter()
            for x in w:
                if x != y:
                    W[label(x,y)] += w[x]
            T.update(L for L in W if W[L])
        if len(w)==3:
            tally['progressions'] += 1
        elif rank([minus(x,a) for x in w]) == 1:
            tally['collinear_four'] += 1
    assert S == set(nbr) and len(S) <= 2*r
    assert len(H) <= r and len(T) <= 4*r
    assert all(label(x,y) in T for x,y in combinations(A,2))
    if r == 1 and len(T)==4 and len(S)==2:
        tally['sharp'] += 1
    if len(S) <= 15:
        for j in range(1,len(S)+1):
            for sub in combinations(S,j):
                assert len(set().union(*(nbr[t] for t in sub))) <= r+j-1
                tally['neighborhoods'] += 1
    else:
        raise AssertionError("neighborhood family larger than diagnostic roster")
    a, b = len(A), n-len(A)
    L0 = (1+isqrt(1+8*d))//2
    assert a <= (4*r+1)**2
    assert B <= a*(a-1) and B <= 2*sum(mu[t] for t in S)
    q = n-1-rank([minus(x,P[0]) for x in P])
    assert E <= q*B and E <= ((r+1)**2-1)*B
    assert E <= 2*a*sum(mu[h] for h in H)
    assert E == 4*sum(sum(x!=y for x,y in pairs)*(len(pairs)-1)
                      for pairs in groups.values())
    for x in A:
        row = Counter(label(x,y) for y in P if y!=x and label(x,y) not in T)
        assert sum(row.values()) <= min(b, 2*L0, 2*(d-len(T)))
        assert max(row.values(),default=0) <= 2
    assert sum(mu[t] for t in mu if t not in T) <= comb(b,2)+a*min(b,2*L0)
    if A and len(T)<d:
        tally['proper_T'] += 1
    if A and any(label(x,y) not in T for x in A for y in set(P)-A):
        tally['exceptional_crossing'] += 1
    tally['sets'] += 1

def main():
    tally=Counter()
    e = [tuple(int(i==j) for j in range(6)) for i in range(6)]
    z = (0,)*6
    a,b,c,d,f,g=e
    tests = [
        (list(product(range(4),range(3))),False),
        ([(i,0) for i in range(8)],False),
        ([(1,0),(0,1),(-1,0),(0,-1),(2,2),(2,-2),(-2,-2),(-2,2)],False),
        ([(-4,0),(2,0),(4,0),(-2,0),(-1,1),(1,-1),(3,3),(-3,-3)],False),
        (list(product(range(3),range(3))),True),
        ([z,a,b,plus(a,b),c,plus(c,d),plus(c,f),plus(plus(c,d),f),g],True),
        ([z,a,b,plus(a,b),c,plus(a,c),d,plus(b,d),g],True),
        ([(0,0),(4,0),(0,6),(4,6),(2,9),(7,3),(13,3)],False)
    ]
    for G, generic in tests:
        assert len(set(G)) == len(G)
        for n in range(2,len(G)+1):
            for P in combinations(G,n):
                check(P,generic,tally,n==len(G))
    for k in ['progressions','collinear_four','overlapping_C4','balanced_C8',
              'collinear_C8','sharp','proper_T','exceptional_crossing']:
        assert tally[k]>0, k
    print('rosters', len(tests))
    for k in sorted(tally):
        print(k,tally[k])
    print('PASS')
if __name__=='__main__':
    main()
