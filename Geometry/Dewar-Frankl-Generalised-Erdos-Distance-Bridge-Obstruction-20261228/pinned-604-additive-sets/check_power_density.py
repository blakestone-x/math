"""Exact finite diagnostics for power-density.md, standard library Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb, prod


# One coherent split projection at each prime. The square root 7 modulo 25
# restricts to 2 modulo 5. Signs in the last check test both ideal sides.
mods = [(5, 5, 2), (5, 25, 7), (13, 13, 5), (17, 17, 4)]
assert all((a*a + 1) % q == 0 for p, q, a in mods)


def phi(v, item):
    _, q, a = item
    return (v[0]+a*v[1]) % q


def heavy(points):
    n = len(points)
    # Use a larger cutoff exponent 1/2 here to make the finite sets nontrivial.
    hits = {}
    for t in mods:
        cnt = Counter(phi(v,t) for v in points)
        hits[t] = {r for r,v in cnt.items() if t[1]*v*v > n*n}
        assert len(hits[t])**2 <= t[1]
        if hits[t]:
            assert t[1]*sum(v*v for v in cnt.values()) > n*n
    observed = Counter()
    for v in points:
        seen = [t for t in mods if phi(v,t) in hits[t]]
        score = prod(t[0] for t in seen)
        maximal = {}
        for t in seen:
            maximal[t[0]] = max(maximal.get(t[0],1), t[1])
        assert score <= prod(maximal.values())
        observed[score] += 1
    # Simultaneous atom count on complete progressions in the first coordinate.
    for choices in product((None,mods[0],mods[1]),(None,mods[2]),(None,mods[3])):
        select = [t for t in choices if t]
        Q0 = prod(t[1] for t in select)
        for y in (0,5):
            actual = sum(all(phi((x,y),t) in hits[t] for t in select) for x in range(Q0))
            assert actual == prod(len(hits[t]) for t in select)
    print("heavy observations, product of primes with repeats", sorted(observed.items()))


def centered(points):
    # Weights 1,2,3 are finite stand-ins for log p. Compute both independent
    # centered moments and the actual average over a non-periodic rectangle.
    groups = {5:25,13:13,17:17}
    weights = {5:1,13:2,17:3}
    N = len(points)
    laws = {}
    for p,q in groups.items():
        g = [0]*q
        for t in mods:
            if t[0] == p:
                cnt = Counter(phi(v,t) for v in points)
                for i in range(q):
                    a = cnt[i % t[1]]
                    if t[1]*a*a <= N*N:
                        g[i] += weights[p]*a
        laws[p] = [Q(v)-Q(sum(g),q) for v in g]
        assert sum(laws[p]) == 0
    power = [Q(1)] + [Q(0)]*6
    for p,q in groups.items():
        cur = [sum(x**l for x in laws[p])/q for l in range(7)]
        power = [sum(comb(l,i)*power[i]*cur[l-i] for i in range(l+1)) for l in range(7)]
    hist = Counter(sum(t) for t in product(*laws.values()))
    period = prod(groups.values())
    width = 2*period+137
    counts = Counter(sum(laws[t[0]][phi((x,y),t)] for t in mods[1:]) for y in range(3) for x in range(width))
    for l in (2,4,6):
        exact = sum(a**l*b for a,b in hist.items())/period
        actual = sum(a**l*b for a,b in counts.items())/(3*width)
        assert exact == power[l] > 0
        assert abs(actual-exact) <= Q(period,width)*exact
        print("moment", l, "scaled by population, independent", exact, "rectangle", actual)


def middle():
    # Centered products with one large-prime block per support. In a full
    # residue average every singleton prime kills its product.
    primes = (5,13,17)
    shifts = (2,4,5,7)
    tested = zeros = 0
    for supports in product(((5,), (13,), (17,), (5,13), (13,17)), repeat=len(shifts)):
        repetitions = Counter(p for S in supports for p in S)
        value = Q(1)
        for p in primes:
            loc = [y for S,y in zip(supports, shifts) if p in S]
            value *= Q(sum(prod(p*(x == y%p)-1 for y in loc) for x in range(p)),p**(1+len(loc)))
        tested += 1
        if 1 in repetitions.values():
            assert value == 0
            zeros += 1
    print("centered support tuples", tested, "with singleton prime", zeros)


def spread(points):
    # Use all three first-digit tests and the fixed 3/4 exponent of (18).
    # Maximize the fourth power of the objective, avoiding irrational roots.
    vals = list(map(tuple, zip(*(tuple(phi(v,t) for v in points)
                                for t in (mods[0],mods[2],mods[3])))))
    ps = (5,13,17)
    subsets = [s for l in range(4) for s in combinations(range(3),l)]
    modulus = {s: prod(ps[j] for j in s) for s in subsets}
    def res(v,s):
        return tuple(v[j] for j in s)
    remainder = vals[:]
    classes = Counter()
    tests = 0
    while remainder:
        _,s,a = max((modulus[s]**3*cnt**4,s,a) for s in subsets
                    for a,cnt in Counter(res(v,s) for v in remainder).items())
        F = [v for v in remainder if res(v,s) == a]
        remainder = [v for v in remainder if res(v,s) != a]
        classes[modulus[s]] += 1
        for sub in subsets:
            if set(sub) & set(s):
                continue
            freq = Counter(res(v,sub) for v in F)
            q = modulus[sub]
            assert max(freq.values())**4*q**3 <= len(F)**4
            if not sub:
                continue
            for x in set(res(v,sub) for v in vals):
                lhs = sum(prod(abs(ps[j]*(x[i] == v[j])-1) for i,j in enumerate(sub))
                          for v in F)
                assert lhs**4 <= (2**len(sub)*len(F))**4*q
                tests += 1
    print("spread classes by exposed modulus",sorted(classes.items()),"centered majorants",tests)


def orders(P):
    # Recover the rotation from changes of orders up to a Gaussian unit.
    def split(v):
        x,y = v
        a,b = v
        j = 0
        while (2*a+b)%5 == 0 and (2*b-a)%5 == 0:
            a,b = (2*a+b)//5, (2*b-a)//5
            j += 1
        return j
    def val(v):
        x,y = v
        return split(v),split((x,-y))
    count = ties = 0
    energy = Counter()
    for x,y in P:
        radii = defaultdict(list)
        for a,b in P:
            energy[x+a,y+b] += 1
            if (x,y) != (a,b):
                u,v = a-x,b-y
                radii[u*u+v*v].append((u,v))
        count += len(radii)
        for norm, displacements in radii.items():
            for u,v in combinations(displacements,2):
                s,t = val(u)
                a,b = val(v)
                assert s-a == b-t
                num = (v[0]*u[0]+v[1]*u[1], v[1]*u[0]-v[0]*u[1])
                assert tuple(c-d for c,d in zip(val(num),val((norm,0)))) == (a-s,b-t)
                ties += 1
    print("sites",len(P),"pin sum", count,"ties",ties,"energy",sum(v*v for v in energy.values()))


if __name__ == "__main__":
    P = [(x,y) for x in range(24) for y in range(18)
         if (x+2*y)%5 == 0 or (x+5*y)%13 == 1]
    heavy(P)
    centered(P)
    middle()
    spread(P)
    orders(P)
    orders([(x,y) for x in range(20) for y in range(20) if (x*x+x*y+7*y)%11 < 3])
    print("All finite checks passed.")
