"""Exact finite diagnostics for modal-orders.md. Run with Python 3.10+."""

from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations_with_replacement, product
from math import prod


def gaps(x, y):
    return sum(max(0, xi-yi) for xi, yi in zip(x, y))


def arms(x, y, cap):
    choices = [range(cap+1) if xi == yi else [0] for xi, yi in zip(x, y)]
    for f in product(*choices):
        d = tuple(min(xi, yi)+fi for xi, yi, fi in zip(x, y, f))
        yield d, f


def compare(x, y, z, d, other, a, cap):
    # A positive cap allows ungrouped excesses. A zero cap here
    # also covers matched nonzero excesses on the grouped primes.
    dif = tuple(s-t for s, t in zip(z, y))
    b = min(map(abs, dif)) if dif[0]*dif[1] < 0 else 0
    signed = tuple(s-t for s, t in zip(other, d))
    r = abs(signed[0])
    assert sum(signed) == 0 and r <= a and r <= b+cap
    depth = [max(0, xi-max(yi, zi)) for xi, yi, zi in zip(x, y, z)]
    assert sum(depth) >= a-r-2*cap
    if not cap:
        assert sum(depth) == a-r
        if r:
            assert all(s*t > 0 for s, t in zip(signed, dif))
        # A rare prime with mode x. If the pin is exceptional then
        # both targets have the mode and a is overridden to zero.
        if a:
            assert y != x and z != x
        if b:
            assert y != z and y != x and z != x
        if y == z:
            assert r == 0

    for xi, yi, zi, s, j in zip(x, y, z, signed, depth):
        # Check the forced precision even for v(1-u) > min(0,s).
        for v in range(min(0, s), min(0, s)+1+2*(s == 0)):
            if j:
                assert xi+v-min(zi, yi+s) >= j
            if b > r and zi > yi:
                assert zi-min(xi+v, yi+s) >= b-r
    return int(b > r), int(a > r and sum(depth) > 0)


def local_orders(grouped):
    orders = list(product(range(-2, 3), repeat=2))
    cap = 0 if grouped else 2
    count = forward = reverse = triples = 0
    for x in orders:
        groups = defaultdict(list)
        for y in orders:
            for d, f in arms(x, y, 2):
                a = gaps(x, y) if grouped else sum(x)+2*cap-sum(d)
                assert 0 <= a-gaps(x, y) <= 2*cap
                groups[sum(d), f if grouped else ()].append((y, d, a))
        for group in groups.values():
            a, = {w for _, _, w in group}
            for (y, d, _), (z, other, _) in product(group, repeat=2):
                f, g = compare(x, y, z, d, other, a, cap)
                forward += f
                reverse += g
                count += 1
            for t in combinations_with_replacement({d[0] for _, d, _ in group}, 3):
                diff = [abs(t[i]-t[i-1]) for i in range(3)]
                assert sum(diff) == 2*(max(t)-min(t)) <= 2*a
                triples += 1
    assert forward and reverse
    print("Matched excess" if grouped else "Free excess",
          "pairs", count, "positive digit costs", forward, reverse,
          "order triples", triples)

def diverse_triples():
    # Different primes can single out different most distant pairs.
    catalog = list(product(range(3), repeat=3))
    count = tight = 0
    for ts in product(catalog, repeat=3):
        gamma2 = (1, 200, 200)
        T = sum(g*(max(t)-min(t)) for t, g in zip(ts, gamma2))
        rs = [sum(g*abs(t[i]-t[i-1]) for t, g in zip(ts, gamma2))
              for i in range(3)]
        assert 3*min(rs) <= 2*T
        tight += int(3*min(rs) == 2*T and T > 0)
        count += 1
    assert tight
    print("Weighted triples", count, "nonzero equality cases", tight)


def truncate():
    # Model threshold L with integer weights 1 and exponential tilt 2.
    # This test uses smaller parameters than the proof to keep it finite.
    primes = (5, 5, 13, 13, 101, 101)
    costs = tuple(Q(8 if p > 13 else 1, p) for p in primes)
    cutoff, threshold = 32, 4
    kept = Q(0)
    short = set()
    big = set()
    for digits in product(range(5), repeat=len(primes)):
        if sum(digits) < threshold:
            continue
        N = prod(p**j for p, j in zip(primes, digits))
        if N <= cutoff**2:
            kept += prod(c**j for c, j in zip(costs, digits))
            continue
        large = [i for i, (p, j) in enumerate(zip(primes, digits))
                 if j and p >= cutoff]
        if large:
            big.add(large[0])
            continue
        now = 1
        prefix = [0]*len(primes)
        for i, j in enumerate(digits):
            for _ in range(j):
                if now < cutoff:
                    prefix[i] += 1
                    now *= primes[i]
        assert cutoff <= now <= cutoff**2
        short.add(tuple(prefix))

    bound = prod(1/(1-2*c) for c in costs)/2**threshold
    assert 0 < kept <= bound and short and big == {4, 5}
    print("Truncated cost", kept, "tilt majorant", bound,
          "distinct prefixes", len(short), "large sides", len(big))


if __name__ == "__main__":
    local_orders(True)
    local_orders(False)
    diverse_triples()
    truncate()
