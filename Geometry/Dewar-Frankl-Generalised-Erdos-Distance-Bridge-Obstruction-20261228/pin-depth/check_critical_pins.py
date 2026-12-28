"""Exact finite diagnostics for critical-pins.md. Run with python3 -I."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, prod, isqrt, factorial


def grid(m):
    return list(product(range(m), repeat=2))


def distance_numerator(x, pin):
    a, b, d = pin
    return (d*x[0]-a)**2 + (d*x[1]-b)**2


def direction_checks():
    pins = [(a, b, d) for d in range(1, 9)
            for a, b in product(range(-3, 7), repeat=2) if gcd(a, b, d) == 1]
    pts = grid(7)
    pairs = dets = 0
    for a, b, d in pins:
        groups = defaultdict(list)
        for x in pts:
            groups[distance_numerator(x, (a, b, d))].append(x)
        directions = set()
        index = d // gcd(2, d)
        for group in groups.values():
            for x, y in combinations(group, 2):
                dx, dy = x[0]-y[0], x[1]-y[1]
                k = gcd(dx, dy)
                u, v = dx//k, dy//k
                assert gcd(u, v) == 1
                assert 2*(a*u+b*v) == d*(2*(y[0]*u+y[1]*v)+k*(u*u+v*v))
                assert (a*u+b*v) % index == 0
                directions.add((u, v))
                pairs += 1
        for (u, v), (s, t) in combinations(directions, 2):
            det = u*t-v*s
            assert det and det % index == 0
            dets += 1
    print(f"Rational pins {len(pins)}, equal-radius pairs {pairs}, determinants {dets}")


def side_hits(x, y, p):
    return tuple(int((x-r*y) % p == 0)
                 for r in range(p) if (r*r+1) % p == 0)


def truncated_orders(x, y):
    # Both split sides over 5, to exponent two. 7^2 = -1 mod 25.
    return tuple(int((x-r*y) % 5 == 0)+int((x-r*y) % 25 == 0)
                 for r in (7, -7))


def simultaneous_tiles():
    # Two pins with different residues on just one side over 13.
    # Compare the exact count with the independent law of the side residues.
    m = 25*13
    observed = Counter()
    small, middle = Counter(), Counter()
    for x, y in grid(25):
        small[truncated_orders(x, y)] += 1
    for x, y in grid(13):
        middle[side_hits(x, y, 13), side_hits(x-3, y-2, 13)] += 1
    assert sum(small.values()) == 25**2
    assert len(middle) == 6
    for x, y in grid(m):
        observed[truncated_orders(x, y), side_hits(x, y, 13),
                 side_hits(x-3, y-2, 13)] += 1
    assert observed == Counter({(a, b, c): r*s
                                for a, r in small.items()
                                for (b, c), s in middle.items()})
    for cutoff in range(5):
        for cap in range(3):
            both = sum(count * F(1, 2**(sum(b)+sum(c)))
                       for (a, b, c), count in observed.items()
                       if sum(a) >= cutoff and max(sum(b), sum(c)) <= cap)
            left = sum(n for a, n in small.items() if sum(a) >= cutoff)
            right = sum(count * F(1, 2**(sum(b)+sum(c)))
                        for (b, c), count in middle.items()
                        if max(sum(b), sum(c)) <= cap)
            assert both == left*right
    print(f"Joint tile {m*m} residues, {len(observed)} patterns, 15 weighted comparisons")


def separate_strips():
    # The small class c modulo 5 and the pin determine the index j.
    # For j=0 test one side over 13, for j=1 the other, and for j=2
    # neither. Verify conditional moments, also on unequal pin subsets.
    pins = [(0, 0), (5, 0), (1, 3), (3, 2), (2, 1), (1, 0)]
    moments = 0
    for c in grid(5):
        subgroups = defaultdict(list)
        for u, v in pins:
            index = 2 - sum(side_hits(c[0]-u, c[1]-v, 5))
            subgroups[index].append((u, v))
        for j, group in subgroups.items():
            def weight(x, y, u, v):
                if j == 2:
                    return F(1)
                return F(13, 12) * (1-side_hits(x-u, y-v, 13)[j])

            avgs = [sum(weight(c[0]+5*i, c[1]+5*l, u, v)
                        for u, v in group)/len(group) for i, l in grid(13)]
            assert sum(avgs) == 169
            predicted = F(0)
            for (x, y), (u, v) in product(group, repeat=2):
                if j == 2:
                    predicted += 1
                else:
                    same = side_hits(x-u, y-v, 13)[j]
                    predicted += F(13*(11+same), 12**2)
            assert sum(a*a for a in avgs)/169 == predicted/(len(group)**2)
            moments += 1
    print("Conditional pin subsets with exact first and second moments:", moments)


def tilted_tails():
    primes = [5, 13, 17, 29, 37, 41, 53]
    probs = [F(2*p-1, p*p) for p in primes]
    subsets = list(product((0, 1), repeat=len(primes)))

    def probability(bits, ps):
        return prod(p if bit else 1-p for bit, p in zip(bits, ps))

    checks = 0
    for t in (F(1, 2), F(5, 9), F(2, 3), F(3, 4), F(1)):
        z = prod(1+(t-1)*p for p in probs)
        tilted = [t*p/(1+(t-1)*p) for p in probs]
        base = {s: probability(s, probs) for s in subsets}
        after = {s: probability(s, tilted) for s in subsets}
        assert sum(after.values()) == 1
        for s in subsets:
            assert after[s]*z == base[s]*t**sum(s)
        for cap in range(1, 5):
            good = [s for s in subsets if sum(s[:3]) <= cap and sum(s[3:]) <= cap]
            failures = 1-sum(after[s] for s in good)
            bound = sum(prod(group) for block in (tilted[:3], tilted[3:])
                        for group in combinations(block, cap+1))
            assert 0 <= failures <= bound
            masses = [sum(after[s] for s in good if sum(s) == j)
                      for j in range(len(primes)+1)]
            for k in range(len(primes)+1):
                direct = sum(base[s]*F(1, 2**sum(s))
                             for s in good if sum(s) >= k)
                via_tilt = z*sum(masses[j]/(2*t)**j for j in range(k, len(masses)))
                assert direct == via_tilt
                if t > F(1, 2):
                    assert direct <= z*max(masses)/(2*t)**k/(1-1/(2*t))
                checks += 1
    print(f"Tilt identities and cap bounds {checks}, with {len(subsets)} hit subsets")


def inversion():
    # Exhaustive E(T) and F(r) for each pin family size r. Integer thresholds
    # test the strict inequality and the need to permit exterior pins.
    pts = grid(3)
    extra = [(1, 1, 2), (3, 1, 2), (3, 3, 2), (1, 3, 2)]
    for internal in (True, False):
        size = 6
        cap = size if internal else len(pts) + len(extra)
        f = [99]*cap
        e = [0]*(size+2)
        for u in combinations(pts, size):
            pins = [(x, y, 1) for x, y in (u if internal else pts)]
            if not internal:
                pins.extend(extra)
            ds = sorted(len({distance_numerator(x, z) for x in u}-{0})
                        for z in pins)
            for j, value in enumerate(ds):
                f[j] = min(f[j], value)
            for threshold in range(size+2):
                e[threshold] = max(e[threshold], sum(v < threshold for v in ds))
        for j in range(cap):
            for threshold in range(size+2):
                assert (e[threshold] >= j+1) == (f[j] < threshold)
        print(f"Grid inversion internal={internal} F={f} E={e}")


def representable_transfer():
    x = 30000
    sums = sorted({i*i + j*j for i in range(1, isqrt(x)+1)
                   for j in range(isqrt(x - i*i)+1)})
    primes = [5, 13, 17, 29]
    observed = Counter(tuple(int(y % p == 0) for p in primes) for y in sums)
    expected = {}
    error = F(0)
    normalizer = prod(F(p+1, p) for p in primes)
    for bits in product((0, 1), repeat=len(primes)):
        d = prod(p for p, b in zip(primes, bits) if b)
        count = sum(y % d == 0 for y in sums)
        assert count == sum(y <= x//d for y in sums)
        error += 2**sum(bits) * abs(F(count, len(sums)) - F(1, d))
        expected[bits] = prod(F(1 if b else p-1, p) for p, b in zip(primes, bits))
        tilted = prod(F(2 if b else p-1, p+1) for p, b in zip(primes, bits))
        assert expected[bits] * 2**sum(bits) == tilted * normalizer
    assert sum(expected.values()) == 1
    actual_error = sum(abs(F(observed[key], len(sums)) - expected[key])
                       for key in expected)
    assert actual_error <= error
    print(f"Representable transfer through {x}: {len(sums)} positive sums, "
          f"{len(expected)} divisibility patterns")


def boundary_constant():
    # Use only rational bounds on exponentials to certify the strict margin
    # in (22). For 0 < x < 1, bound the Taylor remainder by a geometric sum.
    def exp_bounds(x):
        assert 0 < x < 1
        lo = sum(x**j / factorial(j) for j in range(16))
        hi = lo + x**16 / factorial(16) / (1 - x/17)
        return lo, hi

    h = F(694, 1000)
    assert exp_bounds(h)[0] > 2
    log_ten = F(2303, 1000)
    assert exp_bounds(log_ten/3)[0]**3 > 10
    # The integral of (4x+1)^(-2) from 3 to infinity is 1/52.
    s2 = F(78, 1000)
    assert sum(F(1, p*p) for p in (5, 9, 13)) + F(1, 52) < s2
    for j in range(100):
        assert F(1, (4*j+3)**2-1) == (F(1, 2*j+1)-F(1, 2*j+2))/4
    # Combine the Landau-Ramanujan bound -3h/8 with the positive h terms.
    coefficient = s2+F(2, 3)+F(1, 100)-F(3, 8)
    assert coefficient > 0
    exponent = (h-F(1, 2))*log_ten + (2*h-1)/2 + h*coefficient
    bound = F(2, 5)*exp_bounds(exponent)[1]
    assert bound < F(99, 100)
    print("Boundary coefficient (22) at Y=L^(1/10): rational upper bound below 99/100")


if __name__ == "__main__":
    direction_checks()
    simultaneous_tiles()
    separate_strips()
    tilted_tails()
    inversion()
    representable_transfer()
    boundary_constant()
