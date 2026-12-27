"""Finite checks for sparse-pins.md. Python 3.10+, standard library.

Checks combinatorial identities, not asymptotic estimates.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import prod

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def add(z, w):
    return z[0]+w[0], z[1]+w[1]


def sub(z, w):
    return z[0]-w[0], z[1]-w[1]


def norm(z):
    return z[0]**2+z[1]**2


def turn(z, u):
    a, b, c = u
    x, y = z
    return Q(a*x-b*y, c), Q(b*x+a*y, c)


def quotient(z, w):
    return Q(z[0]*w[0]+z[1]*w[1], norm(w)), Q(z[1]*w[0]-z[0]*w[1], norm(w))


def local_moments():
    # Arbitrary surjective kernels with one chosen side per rational prime.
    primes = [(3, 1, 2), (5, 2, 2), (7, 4, 1)]
    width = prod(p**h for p, _, h in primes)
    pts = [(0, 1), (1, 8), (3, 10), (8, 12), (9, 1), (14, 3), (20, 5)]
    scores = []
    tables = []
    for p, root, h in primes:
        mapped = [x+root*y for x, y in pts]
        counts = [Counter(x % p**j for x in mapped) for j in range(1, h+1)]
        score = [sum(c[x % p**j] for j, c in enumerate(counts, 1)) for x in range(p**h)]
        assert Q(sum(score), p**h) == len(pts)*sum(Q(1, p**j) for j in range(1, h+1))
        assert sum(score[x % p**h] for x in mapped) == sum(v*v for c in counts for v in c.values())
        assert all(c[t] <= counts[0][t % p] for c in counts for t in c)
        scores.append(score)
        tables.append(Counter(score))
    expected = Counter({0: 1})
    for table in tables:
        temp = Counter()
        for a, b in product(expected, table):
            temp[a+b] += expected[a]*table[b]
        expected = temp
    actual = Counter(sum(s[(x+i*y) % len(s)] for s, (_, i, _) in zip(scores, primes))
                     for x, y in product(range(width), repeat=2))
    assert actual == Counter({a: width*b for a, b in expected.items()})
    print("CRT moment grid", width**2, "scores", len(actual))


def block():
    # Toy block with a degree-two upper Bonferroni polynomial.
    primes = (2, 3, 5)
    n = prod(primes)
    U = []
    for x in range(n):
        r = sum(x % p == 0 for p in primes)
        U.append(1-r+r*(r-1)//2)
        assert U[-1] >= (r == 0)
    mu = Q(sum(U), n)
    ideal = 1-sum(Q(1,p) for p in primes)+sum(Q(1,p*q) for p,q in combinations(primes, 2))
    assert ideal == mu
    for p in primes:
        count = Counter()
        for x, a, b, c in product(range(p), repeat=4):
            v = [x, x+a, x+b, x+c, x+a+b, x+a+c, x+b+c, x+a+b+c]
            count.update((i,j) for i,j in combinations(range(8), 2) if v[i] % p == v[j] % p == 0)
        assert len(count) == 28 and set(count.values()) == {p**2}
    # Centered cubes versus the derivative autocorrelation identity.
    F = [n*q-sum(U) for q in U]
    total = squares = 0
    for h in range(n):
        D = [F[x]*F[(x+h)%n] for x in range(n)]
        for k in range(n):
            C = [D[x]*D[(x+k)%n] for x in range(n)]
            squares += sum(C)**2
            total += sum(C[x]*C[(x+l)%n] for x, l in product(range(n), repeat=2))
    assert total == squares > 0
    print("toy block mean", mu, "vertex pairs", 28*len(primes), "centered cubes", n**4,
          "U3^8", Q(total,n**12))


def derivative(P, u, F, G, cube):
    # P is Gaussian. The rational rotation need not descend to G.
    n = len(P)
    D = Counter(sub(y,x) for x,y in product(P, repeat=2))
    energy = sum(q*q for q in D.values())
    by_target = Counter()
    triples = 0
    for x, y in product(P, repeat=2):
        d = sub(y,x)
        target = add(x, turn(d,u))
        by_target[target] += F[d]
        triples += target in P
    S = sum(by_target[x] for x in P)
    square = sum(x*x for x in by_target.values())
    assert S*S <= n*square
    assert triples**2 <= n*energy
    expanded = 0
    for h in {sub(x,y) for x,y in product(D,repeat=2)}:
        uh = turn(h,u)
        if uh not in D:
            continue
        for x,y in product(P, repeat=2):
            if sub(x,uh) in P and add(y,sub(h,uh)) in P:
                d = sub(y,x)
                expanded += F[d]*F[add(d,h)]
    assert square == expanded
    assert S**8 <= n**4*G**8*cube
    return triples, square


def correlation():
    R = list(product(range(5), range(4)))
    D = set(sub(y,x) for x,y in product(R, repeat=2))
    P = {x for x in R if (x[0]*x[1]+x[0]+2*x[1])%5 in (0,1,3)}
    # The centered local exclusion on G has U3^8 equal to the integer
    # cube sum divided by |G|^4.
    F = {d: 1-5*((d[0]+2*d[1])%5 == 0) for d in D}
    H = set(sub(y,x) for x,y in product(D, repeat=2))
    cube = 0
    for h in H:
        deriv = {x:F[x]*F[add(x,h)] for x in D if add(x,h) in D}
        auto = Counter()
        for x,y in product(deriv, repeat=2):
            auto[sub(y,x)] += deriv[x]*deriv[y]
        cube += sum(v*v for v in auto.values())
    assert cube > 0
    rotations = [(a,b,c) for c in (1,5,13,17) for a,b in product(range(-c,c+1), repeat=2)
                 if a*a+b*b == c*c and a != c and (c == 1 or a*b)]
    results = [derivative(P,u,F,32**2*len(R),cube) for u in rotations]
    print("correlation pins",len(P),"rotations",len(results),"triples",sum(t for t,_ in results),
          "CS expansions",sum(q for _,q in results),"cube numerator",cube)


def allocations():
    # Above five use grouping by the displacement after stripping both
    # factors above five, modulo Gaussian units.
    prim = ((2,1),(2,-1))
    def strip(z):
        orders = []
        for p in prim:
            j = 0
            while True:
                a,b = quotient(z,p)
                if a.denominator != 1 or b.denominator != 1:
                    break
                z = (int(a),int(b))
                j += 1
            orders.append(j)
        return tuple(orders), min(turn(z,u) for u in [(1,0,1),(-1,0,1),(0,1,1),(0,-1,1)])
    groups = defaultdict(list)
    for z in product(range(-40,41), repeat=2):
        if norm(z):
            v, g = strip(z)
            groups[norm(z),g].append((z,v))
    ratios = defaultdict(set)
    pairs = 0
    for g in groups.values():
        for (z,v),(w,t) in product(g,repeat=2):
            assert sum(v)==sum(t)
            ratios[v,t].add(quotient(z,w))
            pairs += 1
    assert max(map(len,ratios.values())) == 4
    print("Gaussian arms",sum(map(len,groups.values())),"pairs",pairs,"list pairs",len(ratios),
          "max ratios per list pair",max(map(len,ratios.values())))


if __name__ == "__main__":
    local_moments()
    block()
    correlation()
    allocations()
    print("PASS")
