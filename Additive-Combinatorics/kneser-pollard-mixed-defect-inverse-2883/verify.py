"""Exact small examples. Diagnostics only; no enumeration is used in the proof."""
from itertools import combinations, product
from collections import Counter


def normalized(p):
    Q = frozenset(range(p))
    for r in range(1, p):
        for rest in combinations(range(1, p), r-1):
            S = (0,) + rest
            if all(S <= tuple(sorted((x-g) % p for x in S)) for g in S):
                yield frozenset(S)


def conv(p, A, B):
    R = [0]*p
    for x in A:
        for y in B:
            R[(x+y) % p] += 1
    return R


def E(A, B, R, j):
    return sum(min(j, z) for z in R) - j*(len(A)+len(B)-j)


def bases(p):
    # Translate each input independently. A full input would make Gamma
    # full or empty, so neither empty nor full inputs are needed.
    for X, Y in product(normalized(p), repeat=2):
        R = conv(p, X, Y)
        for s in range(min(R), max(R)):
            G = frozenset(z for z in range(p) if R[z] > s)
            assert 0 < len(G) < p
            assert s+1 <= min(len(X), len(Y)) and len(X)+len(Y) <= p+s
            e, f = E(X, Y, R, s), E(X, Y, R, s+1)
            assert min(e, f) >= 0
            yield X, Y, s, G, e, f


def aps(p, S):
    return {(x,d) for x in S for d in range(1,p)
            if all((x+j*d) % p in S for j in range(len(S)))}


def inverse(p):
    Q = frozenset(range(p))
    cases = Counter()
    for X, Y, s, G, e, f in bases(p):
        cases['bases'] += 1
        if e or f:
            continue
        cases['tight'] += 1
        # Direct marginal equality test: delete one quotient residue,
        # add another (each operation alone), and require the pair low.
        dx = {x for x in X if E(X-{x}, Y, conv(p, X-{x}, Y), s) == 0}
        dy = {y for y in Q-Y if E(X, Y|{y}, conv(p, X, Y|{y}), s+1) == 0}
        ok = {(x,y) for x,y in product(dx,dy) if (x+y) % p not in G}
        if len(X) == s+1:
            expected = set(product(X, Q-Y))
        elif s == 0 and len(X)+len(Y) == p:
            g, = Q-G
            assert Y == Q - {(g-x) % p for x in X}
            expected = {(x,(g-x) % p) for x in X}
        else:
            # Reversing the common difference covers the opposite ends.
            expected = {(a,(b-d) % p) for a,d in aps(p,X)
                        for b,j in aps(p,Y) if d == j}
        assert ok == expected
        if len(X) != s+1:
            assert len({x for x,y in ok}) == len({y for x,y in ok}) == len(ok)
        cases['placements'] += len(ok)
    print('quotient', p, dict(sorted(cases.items())))


def actual(p,h):
    # Exhaust all defect placements on canonical quotient interiors in
    # Z/(ph), including both closed endpoints and both input directions.
    n = p*h
    cases = Counter()
    for X,Y,s,G,e,f in bases(p):
        subsets = (X,Y)
        fillers = tuple({z for z in range(n) if z % p in S} for S in subsets)
        interior = [(side,x) for side,F in enumerate(fillers) for x in sorted(F)]
        exterior = [(side,x) for side,F in enumerate(fillers)
                    for x in range(n) if x not in F]
        margin = {}
        for side,x in interior+exterior:
            S,T = subsets[side],subsets[1-side]
            z = x % p
            L,j = (S-{z},s) if z in S else (S|{z},s+1)
            margin[side,x] = E(L,T,conv(p,L,T),j)
            assert margin[side,x] >= 0

        def low(a,b):
            return a[0] != b[0] and (a[1]+b[1]) % p not in G
        for u in range(1,h):
            t = s*h+u
            for rho in range(h-u+1):
                for ell in range(u+1):
                    for H in combinations(interior,rho):
                        for T in combinations(exterior,ell):
                            A,B = (F.symmetric_difference(
                                {x for i,x in H+T if i == side})
                                for side,F in enumerate(fillers))
                            assert min(len(A),len(B)) >= t
                            R = conv(n,A,B)
                            assert all(z >= t if i % p in G else z <= t
                                       for i,z in enumerate(R))
                            if ell < u:
                                assert all((z >= t) == (i % p in G)
                                           for i,z in enumerate(R))
                            D = -E(A,B,R,t)
                            C = h*((h-u-rho)*e+(u-ell)*f+sum(margin[v] for v in H+T))
                            C += sum(low(a,b) for a,b in combinations(H,2))
                            C += sum(low(a,b) for a,b in combinations(T,2))
                            C += rho*ell - sum(low(a,b) for a,b in product(H,T))
                            assert C >= 0 and D == (u-ell)*(h-u-rho) - C
                            cases['tests'] += 1
                            if not C:
                                cases['equality'] += 1
                                if rho*ell and rho < h-u and ell < u:
                                    cases['mixed_strict'] += 1
                            if rho == h-u or ell == u:
                                cases['boundary'] += 1
    print('cyclic lifts', p, h, dict(sorted(cases.items())))


for prime in (2,3,5,7,11):
    inverse(prime)
for prime,height in ((2,2),(2,4),(3,3),(3,4),(5,3)):
    actual(prime,height)
