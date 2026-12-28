"""Finite checks for exceptional-pins.md, using only the standard library."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import comb, exp, log, prod, sqrt


def norm(v):
    x, y = v
    return x*x + y*y


def sub(v, z):
    return v[0] - z[0], v[1] - z[1]


def grid(lo, hi):
    return product(range(lo, hi+1), repeat=2)


def roots(p):
    return [j for j in range(p) if (j*j + 1) % p == 0]


def hits(v, primes):
    return sum(norm(v) % p == 0 for p in primes)


def sides(v, primes):
    x, y = v
    return sum((x-r*y) % p == 0 for p in primes for r in roots(p))


def local_counts():
    # A complete pair of CRT tiles. Compare the two-pin law with the
    # independently sampled residue at each side, shared by both pins.
    primes = (5, 13)
    sites = [(p, r) for p in primes for r in roots(p)]
    modulus = prod(primes)
    assert len(sites) == 4
    points = list(grid(0, modulus-1))
    for z in ((0, 0), (1, 0), (2, 1), (5, 0), (7, 4)):
        law = Counter()
        for u in product(*(range(p) for p, _ in sites)):
            a = sum(x == 0 for x in u)
            b = sum((x-z[0]+r*z[1]) % p == 0
                    for x, (p, r) in zip(u, sites))
            law[a, b] += 1
        actual = Counter((sides(x, primes), sides(sub(x, z), primes))
                         for x in points)
        assert actual == law
        # Cap total hits at 3, allow 1 or more. Test factorization of
        # the weighted two-pin law up to the exact variation union bound.
        weights = {j: F(1, 2**j) if 1 <= j <= 3 else F(0) for j in range(5)}
        p1 = sum(weights[i]*v for (i, j), v in law.items()) / len(points)
        p2 = sum(weights[i]*weights[j]*v
                 for (i, j), v in law.items()) / len(points)
        error = sum(2*F(1, p)*(1-F(1, p)) if (z[0]-r*z[1]) % p == 0
                    else 2*F(1, p*p) for p, r in sites)
        assert abs(p2-p1*p1) <= error
    for u in (F(1, 2), F(2, 3), F(1)):
        lhs = sum(u**hits(x, primes) for x in points) / len(points)
        rhs = prod(1+(u-1)*F(2*p-1, p*p) for p in primes)
        assert lhs == rhs
    print("CRT paired laws: 5 x 4225 points; tilted local products: 3")


def bonferroni():
    # Number of failed avoidance tests in each block.
    checked = 0
    for blocks in product(range(12), repeat=3):
        upper = [sum((-1)**i * comb(b, i) for i in range(2*k+1))
                 for k, b in enumerate(blocks, 1)]
        error = [comb(b, 2*k+1) for k, b in enumerate(blocks, 1)]
        lower = prod(upper) - sum(e * prod(upper[:i]+upper[i+1:])
                                  for i, e in enumerate(error))
        assert lower <= int(not any(blocks)) <= prod(upper)
        checked += 1
    print("Bonferroni bounds on three blocks:", checked)


def exponential_moment():
    # Fixed pin at zero. Compare the exponential moment with its
    # subset expansion and the divisibility counts indexed by subsets.
    sites = [(p, roots(p)[0]) for p in (5, 13, 17, 29, 37)]
    y = 4
    points = [v for v in grid(-23, 23) if norm(v)]
    direct = 0.0
    expansion = 0.0
    maximum = 0.0
    for x1, x2 in points:
        s = sum(1/p for p, r in sites if (x1-r*x2) % p == 0)
        direct += exp(y*s)
    for k in range(len(sites)+1):
        for group in combinations(sites, k):
            count = sum(all((x1-r*x2) % p == 0 for p, r in group)
                        for x1, x2 in points)
            expansion += count * prod(exp(y/p)-1 for p, r in group)
            maximum = max(maximum, count*prod(p for p, _ in group)/len(points))
    assert abs(direct-expansion) < 1e-9
    print(f"Exponential moment on {len(points)} differences: "
          f"{direct/len(points):.8f}; largest normalized count {maximum:.8f}")


def witnesses(m, centers, small, medium, k0, k):
    # Keep points by small prime tests at the origin, and the medium
    # prime tests simultaneously at all specified centers.
    assert not set(small).intersection(medium)
    assert all(x % p == y % p == 0 for x, y in centers for p in small)
    targets = {v for v in grid(0, m-1)
               if hits(v, small) >= k0
               and all(hits(sub(v, z), medium) >= k for z in centers)}
    assert targets and set(centers) <= targets
    representations = defaultdict(list)
    for v in grid(-2*m, 2*m):
        if 0 < norm(v) <= 2*(m-1)**2:
            representations[norm(v)].append(v)
    radii = [{norm(sub(v, z)) for v in targets if v != z} for z in centers]
    all_radii = set.union(*radii)
    for r in all_radii:
        reps = representations[r]
        a, b = hits(reps[0], small), hits(reps[0], medium)
        assert a >= k0 and b >= k and len(reps) >= 4 * 2**(a+b)
        for v in reps:
            assert (hits(v, small), hits(v, medium)) == (a, b)
    weight = sum(F(1, 2**hits(v, medium)) for v in grid(-2*m, 2*m)
                 if hits(v, medium) >= k)
    assert 4 * 2**k0 * len(all_radii) <= weight
    sizes = [len(s) for s in radii]
    print(f"Grid m={m} small={small} medium={medium}: "
          f"{len(targets)} targets, {len(centers)} pins, "
          f"per-pin radii {min(sizes)}..{max(sizes)}, union {len(all_radii)}")


def allocations():
    # A norm determines the valuation sums. On the active middle range
    # every retained valuation is 0 or 1. The factor 2^-N covers the
    # number of distinct allocations of the fixed sums.
    for pairs in range(1, 7):
        counts = Counter(tuple(a+b for a, b in zip(state[::2], state[1::2]))
                         for state in product(range(2), repeat=2*pairs))
        for totals, count in counts.items():
            assert count == 2**totals.count(1) <= 2**sum(totals)
    print("Active valuation allocations: 1..6 split pairs")


def graph_records():
    # Path, star, and triangle with a leaf. In each case separate the
    # bridges and the rooted endpoint count from the internal records.
    points = list(grid(0, 2))
    root = (0, 0)
    arms = {norm(sub(x, root)) for x in points if x != root}
    lengths = {norm(sub(x, y)) for x, y in permutations(points, 2)}
    graphs = [
        ([(0, 1), (1, 2), (2, 3)], [], 1),
        ([(0, 1), (0, 2), (0, 3)], [], 3),
        ([(0, 3)], [(0, 1), (1, 2), (2, 0)], 1),
        ([(1, 3)], [(0, 1), (1, 2), (2, 0)], 0),
    ]
    for bridges, internal, j in graphs:
        records = set()
        component = set()
        assert j == sum(0 in e for e in bridges)
        for tail in permutations([x for x in points if x != root], 3):
            drawing = (root,) + tail
            rec = tuple(norm(sub(drawing[a], drawing[b]))
                        for a, b in bridges + internal)
            records.add(rec)
            component.add(rec[len(bridges):])
        cap = len(component) * len(arms)**j * len(lengths)**(len(bridges)-j)
        assert len(records) <= cap
        print(f"Graph k={len(bridges)} j={j}: {len(records)} records "
              f"under product bound {cap}")


def quantiles():
    # For a fixed pin, the exact minimum number of radii over subsets
    # of specified size follows by taking the largest circle classes.
    # Compare with exhaustive enumeration and test the two deterministic
    # quantile bounds using distinct and repeated split factors.
    primes = (5, 13, 17, 29)
    checked = 0
    for root in ((0, 0), (1, 1)):
        others = [x for x in grid(0, 3) if x != root]
        r = [norm(sub(x, root)) for x in others]
        counts = sorted(Counter(r).values(), reverse=True)
        for size in range(1, len(r)+1):
            exact = min(len(set(choice)) for choice in combinations(r, size))
            predicted = next(j for j in range(1, len(counts)+1)
                             if sum(counts[:j]) >= size)
            assert predicted == exact
            for k in range(3):
                def order(t):
                    total = 0
                    for p in primes:
                        while t % p == 0:
                            t //= p
                            total += 1
                    return total
                unrestricted = sum(order(a) > k for a in r)
                assert size-unrestricted <= 4*2**k * exact
                many = [a for a in r if sum(a % p == 0 for p in primes) >= k]
                if len(many) >= size:
                    assert exact * 4*2**k <= 13**2
            checked += 1
    print("Exact density minima and split factor quantile bounds:", checked)


def rates():
    h = log(2)
    for t in (.5, .6, .7, .8, .9, 1.):
        j = 1-t+t*log(t)
        i = j+h*t
        assert abs(i-(1-t+t*log(2*t))) < 1e-14
        assert .5 <= i <= h and 0 <= j <= (1-h)/2 + 1e-14
        print(f"t={t:.1f}  radius exponent={i:.8f}  pin exponent={j:.8f}")
    for w in (10**4, 10**6, 10**8):
        scale = sqrt(w)*log(w)**.25
        t = .5 + scale/w
        pin_shift = ((1-h)/2-(1-t+t*log(t)))*w/scale
        cost = (1-t+t*log(2*t)-.5)*w/sqrt(log(w))
        assert abs(pin_shift-h) < .02 and abs(cost-1) < .02
        print(f"W={w}: normalized pin shift {pin_shift:.7f}, "
              f"normalized radius cost {cost:.7f}")


if __name__ == "__main__":
    local_counts()
    bonferroni()
    exponential_moment()
    allocations()
    witnesses(48, [(0, 0), (2, 1), (5, 0)], (), (5, 13, 17, 29), 0, 1)
    witnesses(82, [(0, 0), (65, 0), (0, 65), (65, 65)], (5, 13), (17, 29), 2, 0)
    graph_records()
    quantiles()
    rates()
