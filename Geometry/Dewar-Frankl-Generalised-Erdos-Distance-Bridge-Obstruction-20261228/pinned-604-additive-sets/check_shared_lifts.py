"""Exact finite checks for shared-lifts.md. Python 3.10+, standard library."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product


def horizontal():
    def solve(a, b, g, h, limit):
        differences = {w*w-v*v for w, v in product(range(16), repeat=2)}
        hits = [(u, v, (a+g*u)**2-(b+h*v)**2)
                for u, v in product(range(limit), repeat=2)
                if (a+g*u)**2-(b+h*v)**2 in differences]
        n = 0
        for (u0, v0, d0), (u, v, d), (x, y, z) in combinations(hits, 3):
            A, B, C, D = u-u0, v0-v, x-u0, v0-y
            det = A*D-B*C
            if not det:
                continue
            f = d-d0-g*g*(u*u-u0*u0)+h*h*(v*v-v0*v0)
            t = z-d0-g*g*(x*x-u0*u0)+h*h*(y*y-v0*v0)
            assert (D*f-B*t)/det == 2*g*a
            assert (A*t-C*f)/det == 2*h*b
            n += 1
        return len(hits), n
    low = solve(Q(1), Q(2), 2, 1, 6)
    H = 10**40
    high = solve((H+Q(1, H))/2, (H-Q(1, H))/2, 1, 1, 6)
    assert low[1] and high == (1, 0)
    print("Horizontal pairs and noncollinear triples, small and large offsets", low, high)


def val5(z):
    if not z:
        return 10**6
    z = Q(z)

    def power(n):
        j = 0
        while n % 5 == 0:
            j += 1
            n //= 5
        return j

    return power(z.numerator) - power(z.denominator)


def orders(x, y):
    assert x or y
    c = min(val5(x), val5(y))
    scale = Q(5)**c
    x, y = x/scale, y/scale

    def split(x, y):
        j = c
        while val5(2*x+y) >= 1 and val5(2*y-x) >= 1:
            x, y = (2*x+y)/5, (2*y-x)/5
            j += 1
        return j
    s, t = split(x, y), split(x, -y)
    assert s+t == val5(x*x+y*y)+2*c
    return s, t


def prediction():
    pieces = [(Q(0), 1), (Q(0), 5), (Q(5), 25),
              (Q(0), 125), (Q(1, 5), 1), (Q(1), 25)]
    for b in [0, 1]:
        stats = Counter()
        for a, g in pieces:
            for u, v in product(range(2), repeat=2):
                x, y = a+u*g, v*g
                groups = defaultdict(list)
                for d, h in pieces:
                    t = min(val5(g), val5(h), val5(d-a))
                    at_pin = val5(g) > b
                    at_target = val5(h) > b
                    for i, j in product(range(6), repeat=2):
                        z, w = d+h*i-x, h*j-y
                        if not (z or w):
                            continue
                        s = orders(z, w)
                        if min(s) < 0:
                            assert s[0] == s[1]
                            stats["negative"] += 1
                        if at_pin or at_target:
                            if s != (t, t):
                                stats["pruned"] += 1
                                continue
                            if at_pin and at_target:
                                stats["shared"] += 1
                        groups[z*z+w*w].append((s, at_target))
                for group in groups.values():
                    for (s, res1), (t, res2) in combinations(group, 2):
                        if s == t:
                            continue
                        assert not at_pin and min(s+t) >= 0
                        stats["changes"] += 1
                        if res1 or res2:
                            assert b > 0
                            stats["residual target changes"] += 1
        assert all(stats[k] for k in ["pruned", "shared", "negative", "changes"])
        assert bool(stats["residual target changes"]) == bool(b)
        print("Prediction at layer", b, sorted(stats.items()))


def lifts():
    # Project after dividing by the common coarse precision.
    # The index increments are independent. 7 is a root of -1 mod 25.
    b, k, J = 1, 2, 2
    mod = 5**J
    laws = {}
    for s in range(5):
        depth = max(0, b-s)+k*J
        step = 5**(s+depth)//5**(b+k*J)
        law = Counter((step*(u+7*v)) % mod
                      for u, v in product(range(mod), repeat=2))
        assert (len(law) == mod) == (s <= b)
        laws[s] = law
    good = bad = 0
    for i, j in product(laws, repeat=2):
        diff = Counter()
        for u, n in laws[i].items():
            for v, m in laws[j].items():
                diff[(u-v) % mod] += n*m
        if min(i, j) <= b:
            assert len(diff) == mod and set(diff.values()) == {mod**3}
            good += 1
        else:
            assert len(diff) < mod
            bad += 1
    print("Uniform and nonuniform lift differences", good, bad)


def directions():
    forced = changes = 0
    for a, b in [(2, 1), (3, 4), (2, 11)]:
        nu = val5(a*a+b*b)
        assert nu > 0
        by_sum = defaultdict(set)
        for j, x, y in product(range(5), range(-4, 5), range(-4, 5)):
            t = Q(1, 5**j)
            X, Y = a*t+x, b*t+y
            if X or Y:
                pair = orders(X, Y)
                if min(pair) < -nu:
                    assert sum(pair) < -nu
                by_sum[sum(pair)].add(pair)
        for total, options in by_sum.items():
            if total < -nu:
                assert len(options) == 1
                forced += 1
            if len(options) > 1:
                assert min(min(pair) for pair in options) >= -nu
                changes += 1
    assert forced and changes
    print("Forced and variable allocations on tilted directions", forced, changes)


def scales():
    checked = 0
    for a, b in product(range(1, 31), range(1, 100)):
        r, eps = Q(a, 100), Q(b, 100)
        if eps <= 2*r:
            continue
        xi = (eps-2*r)/5
        beta = max(Q(675, 1000), 1-eps+r+2*xi)
        assert beta+r < 1
        assert 1-eps+r+xi+beta*xi/2 < beta
        assert 1-eps-beta*(1-xi/2) <= -r-xi
        assert r+Q(54, 100)*beta < beta
        assert Q(3,10)*Q(223,100) < beta
        assert beta*Q(19,80) < Q(3,10)
        checked += 1
    print("Exponent pairs checked", checked)


if __name__ == "__main__":
    horizontal()
    prediction()
    lifts()
    directions()
    scales()
    print("Finite checks passed.")
