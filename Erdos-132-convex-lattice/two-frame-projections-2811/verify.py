#!/usr/bin/env python3
"""Supplementary exact diagnostics.  No imports beyond Python's standard library."""
from collections import Counter, defaultdict
from itertools import combinations, product
from fractions import Fraction as Q

# Integer x cyclic; exhaust every pair in a 3 by 3 board up to exchanging sets.
board = list(product(range(3), repeat=2))
sets = [[v for i, v in enumerate(board) if (mask >> i) & 1]
        for mask in range(1, 1 << len(board))]
maxima = [max(Counter(x for x, _ in a).values()) for a in sets]
tried = equal = 0
for i, A in enumerate(sets):
    for j in range(i + 1):
        B = sets[j]
        r, b = sorted((len(A), len(B)))
        M = max(maxima[i], maxima[j])
        for sign in [-1, 1]:
            nu = Counter((x + sign * z, (y + sign * w) % 3)
                         for x, y in A for z, w in B)
            e2 = sum(v*v for v in nu.values())
            e3 = sum(v**3 for v in nu.values())
            g2 = 3*r*r*b - r*(r*r - M*M) - 3*e2
            g3 = 2*r**3*b - r*r*(r*r - M*M) - 2*e3
            assert min(g2, g3) >= 0 and (g2 == 0) == (g3 == 0)
            equal += g3 == 0
            tried += 1
for r in range(1, 81):
    for v in range(r + 1):
        assert v**3 == (3*r*r-3*r+1)*v-6*sum(j*min(j,v) for j in range(1,r))
    for M in range(1, 6):
        b = r + 2
        # Two full progressions of r and b fibers of order M.
        e = M**4 * sum(x**3 for x in
                       list(range(1, r)) + [r]*(b-r+1) + list(range(r-1, 0, -1)))
        assert 2*e == M**4*(2*r**3*b - r*r*(r*r-1))
print("angular sum/difference tests, equalities", tried, equal)

def plus(P, Q):
    return P[0]+Q[0], P[1]+Q[1]

def sub(P, Q):
    return P[0]-Q[0], P[1]-Q[1]

def rot(P, j):
    x, y = P
    return [(x,y),(-y,x),(-x,-y),(y,-x)][j%4]

def norm2(P):
    return P[0]**2 + P[1]**2

def image(g, P):
    return plus(rot(P, g[0]), g[1])

def preimage(g, P):
    return rot(sub(P, g[1]), -g[0])

def center(g, h):
    # All working coordinates doubled. Inputs below have even translations.
    a, b = sub(rot((1,0), g[0]), rot((1,0), h[0]))
    x, y = sub(h[1], g[1])
    d = a*a+b*b
    assert d and (a*x+b*y) % d == 0 and (a*y-b*x) % d == 0
    Y = ((a*x+b*y)//d, (a*y-b*x)//d)
    assert image(g, Y) == image(h, Y)
    return image(g, Y)

def fiber(Y, W=(0,0)):
    return [(j, sub(W, rot(Y, j))) for j in range(4)]

# Two four-frame fibers and one further map. Include coincident pin/center,
# asymmetric missing sites, distinct template centers, and a translated grid.
stats = Counter()
for Y in [(2,0), (2,2), (-2,2)]:
    for W in [(0,0), (0,2)]:
        F = fiber((0,0)) + fiber(Y,W) + [(1,(4,2))]
        if len(set(F)) < 9:
            continue
        assert len(F) == 9
        must = {preimage(g,P) for g in F for P in [(0,0),(2,0)]}
        grid = set(product(range(-6,7,2), repeat=2))
        for omit in [set(), {(0,2),(-2,-2),(4,0),(4,4)}, grid - must]:
            U = (grid-omit) | must
            u = len(U)
            words = Counter()
            for i, j in combinations(range(len(F)), 2):
                if F[i][0] != F[j][0]:
                    words[center(F[i],F[j])] += 2
            groups = {}
            for W0 in words:
                V = defaultdict(list)
                for g in F:
                    V[preimage(g,W0)].append(g)
                assert sum(len(A)*(len(A)-1) for A in V.values()) == words[W0]
                groups[W0] = V
            assert sum(max(0,len(A)-3) for V in groups.values()
                       for A in V.values()) <= 9
            for a,b in combinations(groups,2):
                actual = Counter((preimage(k,a), preimage(k,b)) for k in F)
                assert all(m == 1 and norm2(sub(x,y)) == norm2(sub(a,b))
                           for (x,y), m in actual.items())
                weights = lambda V,p: min(3,len(V[p]))
                G, H = groups[a], groups[b]
                ip = sum(weights(G,x)*weights(H,y) for x,y in product(G,H)
                         if norm2(sub(x,y)) == norm2(sub(a,b)))
                assert sum(weights(G,x)*weights(H,y) for x,y in actual) <= ip
                assert ip*ip <= 9*(3*ip+2*3*9*9)
                stats["two-center pairs"] += 1
            total = light1 = light2 = heavy = centers = 0
            for V in groups.values():
                cube = first = 0
                for (x,A),(y,B) in product(V.items(), repeat=2):
                    # Each representation key retains the radius exactly.
                    m = Counter(rot(sub(X,x),-k[0]) for X in U if X != x for k in B)
                    n = Counter(rot(sub(X,y),-i[0]) for X in U if X != y for i in A)
                    rec = sum(n[v]**2*c for v,c in m.items())
                    brute = sum(sum(preimage(k,image(i,X)) in U for i in A)**2
                                for X in U if X != x for k in B)
                    assert rec == brute
                    p = Q(max(0,len(A)-3),len(A))
                    q = Q(max(0,len(B)-3),len(B))
                    first += p*q*rec
                    cube += p*q*sum(v**3 for v in n.values())
                    # Now impose i != j and restore the zero-radius inputs.
                    for X in U:
                        for k in B:
                            t0 = sum(preimage(k,image(i,X)) in U for i in A)
                            v = t0*(t0-1)
                            total += v
                            light1 += (1-q)*v
                            light2 += q*(1-p)*v
                            if X == x:
                                centers += p*q*v
                            else:
                                heavy += p*q*v
                    stats["fiber pairs"] += 1
                assert first <= cube
                stats["strict symmetrizations"] += first < cube
            direct = 0
            for k, X in product(F,U):
                Z = Counter(g[0] for g in F if preimage(k,image(g,X)) in U)
                direct += sum(Z.values())**2 - sum(v*v for v in Z.values())
            assert direct == total == light1 + light2 + centers + heavy
            assert light2 <= u*3*9*9 and centers <= 9**3
            stats["positive heavy contribution"] += heavy > 0
            stats["positive center contribution"] += centers > 0
            stats["arrangements"] += 1
assert all(stats[k] > 0 for k in ["strict symmetrizations",
           "positive heavy contribution","positive center contribution"])
for k in sorted(stats):
    print(k, stats[k])
