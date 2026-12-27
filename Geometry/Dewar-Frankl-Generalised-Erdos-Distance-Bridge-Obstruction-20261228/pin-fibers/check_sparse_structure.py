"""Exact finite checks for sparse-structure.md. Run with assertions enabled.

Uses only the standard library and the sibling check_sparse_pins.py.
Tests identities, not asymptotic bounds.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import gcd, lcm, prod

from check_sparse_pins import add, norm, quotient, sub, turn


ONE = (1, 0)
ZERO = (0, 0)


def mul(z, w):
    return (z[0]*w[0] - z[1]*w[1], z[0]*w[1] + z[1]*w[0])


def conjugate(z):
    return (z[0], -z[1])


def rotations():
    return [(a,b,c) for c in (1,5,13,17,25,29) for a,b in product(range(-c,c+1), repeat=2)
            if a*a+b*b == c*c and b and gcd(a,b,c)==1]


def reconstruction():
    loc = set()
    for u0,v0 in combinations(rotations(), 2):
        u,v = turn(ONE,u0),turn(ONE,v0)
        lam,nu = quotient(u,sub(u,ONE)),quotient(v,sub(v,ONE))
        assert lam[0] == nu[0] == Q(1,2)
        t = quotient(lam,nu)
        assert t[1] and t not in loc
        loc.add(t)
        a = lcm(t[0].denominator,t[1].denominator)
        alpha = mul((a,0),t)
        r = sub((a,0),alpha)
        s = mul(alpha,conjugate(r))
        assert quotient(conjugate(r),r) == v
        assert quotient(s,conjugate(s)) == u
        assert all(x.denominator==1 for x in mul(v,(norm(r),0))+mul(u,(norm(s),0)))
    print("rotations",len(rotations()),"reconstructed pairs",len(loc))


def cube_and_derivative():
    # Pairwise independence at each vertex pair in a four-dimensional cube.
    checks = 0
    for p in (2,3,5):
        counts = Counter()
        for d, *h in product(range(p), repeat=5):
            hits = [i for i in range(16) if (d+sum(v for j,v in enumerate(h) if i>>j & 1))%p==0]
            counts.update(combinations(hits,2))
        assert len(counts)==120 and set(counts.values())=={p**3}
        checks += len(counts)

    # Compare two direct evaluations of a signed U4 cube sum on a torus.
    n = 12
    U = [1-((i%2==0) or (i%3==0)) for i in range(n)]
    F = [n*v-sum(U) for v in U]
    cubes = squares = 0
    for i,j,k in product(range(n), repeat=3):
        offsets = [0,i,j,k,i+j,i+k,j+k,i+j+k]
        C = [prod(F[(x+o)%n] for o in offsets) for x in range(n)]
        squares += sum(C)**2
        cubes += sum(C[x]*C[(x+r)%n] for x,r in product(range(n), repeat=2))
    assert cubes == squares > 0
    print("vertex pairs",checks,"centered cubes",n**5,"U4^16",Q(cubes,n**21))

    # Compare the repeated Cauchy expansion with a direct sum of squares
    # in the plane for two rational rotations, with no torus arithmetic.
    P = set(product(range(4),range(3)))
    D = {sub(y,x) for x,y in product(P, repeat=2)}
    F = {d:1-5*((d[0]+2*d[1])%5 == 0) for d in D}
    H = {sub(e,d) for d,e in product(D, repeat=2)}
    pairs = total = walks = 0
    for u,v in combinations(rotations()[:10], 2):
        by_last = Counter()
        arms = {}
        for x,y in product(P, repeat=2):
            d = sub(y,x)
            b = add(x,turn(d,u))
            if b in P:
                by_last[add(x,turn(d,v))] += F[d]
                arms[x,y] = b
        expanded = 0
        for k in H:
            vk,uk = turn(k,v),turn(k,u)
            if vk not in D or sub(uk,vk) not in D:
                continue
            for (x,y),b in arms.items():
                if sub(x,vk) in P and add(y,sub(k,vk)) in P and add(b,sub(uk,vk)) in P:
                    d = sub(y,x)
                    expanded += F[d]*F[add(d,k)]
        assert expanded == sum(q*q for q in by_last.values())
        assert sum(by_last[x] for x in P)**2 <= len(P)*expanded

        # Every three-edge walk gives the alternating sum in section 4.
        edges = {(x,y):z for (x,y),z in arms.items() if add(x,turn(sub(y,x),v)) in P}
        paths = defaultdict(set)
        for (x,s),(r,y) in product(edges,repeat=2):
            if (r,s) not in edges:
                continue
            triple = (edges[x,s],edges[r,s],edges[r,y])
            assert triple not in paths[x,y]
            paths[x,y].add(triple)
            assert add(sub(triple[0],triple[1]),triple[2]) == add(x,turn(sub(y,x),u))
            walks += 1
        total += expanded
        pairs += 1
    print("rotation pairs",pairs,"sum of CS expansions",total,"three-edge walks",walks)


def ideal_digits():
    # In Z[i], choose higher-level digits by taking a coset of (alpha)^2
    # and picking representatives of its occupied children modulo (alpha)^3.
    tests = strings = 0
    for alpha,denom in [((2,1),(2,-1)),((3,0),(2,1)),((3,1),(2,3)),((4,3),(1,-2))]:
        # The last pair is coprime in Z[i] despite sharing norm factors.
        t = quotient(alpha,denom)
        for j in range(3):
            stride = ONE
            for _ in range(j):
                stride = mul(stride,alpha)
            reps = {}
            for z in product(range(9),range(8)):
                residue = tuple(a%1 for a in quotient(z,alpha))
                reps.setdefault(residue,mul(z,stride))
                if len(reps) >= 10:
                    break
            digits = list(reps.values())
            S = {ZERO}
            for r in range(1,5):
                S = {add(d,mul(t,s)) for s,d in product(S,digits)}
                assert len(S)==len(digits)**r
                strings += len(S)
            tests += 1
    print("Gaussian ideal fibers",tests,"distinct digit strings checked",strings)


def cosets():
    # Lambda=Z+FiZ, a=Z[i]. Here the index is exactly F.
    cases = hits = 0
    for F in (2,3,5,6,9,10):
        D = {(x,F*y) for x,y in product(range(-16,17),range(-3,4))}
        for z in D:
            assert (mul(z,(0,1))[1]%F == 0) == (z[0]%F == 0)
        for u in rotations():
            ell = u[1]
            for z in D-{ZERO}:
                if turn(z,u) in D:
                    assert all(q%F==0 for q in mul(z,(ell,0)))
                    hits += 1
            cases += 1
    assert hits > 0
    print("sublattice cases",cases,"annihilated differences",hits)


if __name__ == "__main__":
    reconstruction()
    cube_and_derivative()
    ideal_digits()
    cosets()
    print("PASS")
