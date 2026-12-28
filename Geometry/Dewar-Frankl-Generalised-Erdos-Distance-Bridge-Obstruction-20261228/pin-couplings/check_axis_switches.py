"""Exact local checks for axis-switches.md. Python 3.10+, no dependencies."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, prod


def order(a, p, k):
    a %= p**k
    if not a:
        return k
    j = 0
    while a % p == 0:
        a //= p
        j += 1
    return j


def alphabet(p, k):
    n = p**k
    return [(0, 0)] + [(a, 0) for a in range(1, n)] + [(0, a) for a in range(1, n)]


def orders(p, k):
    points = alphabet(p, k)
    v = {(a, b): tuple(order(t - s, p, k) for s, t in zip(a, b))
         for a, b in product(points, repeat=2)}
    count = Counter()
    for x, y, z in product(points, repeat=3):
        first, second = v[x, y], v[x, z]
        # Both orders >= k fix the first at k with the second fixed by the norm.
        if sum(first) != sum(second) or first == second:
            continue
        assert sum(first) < 2 * k
        assert ((y[0] and z[1]) or (y[1] and z[0]))
        r = abs(first[0] - second[0])
        assert 1 <= r <= k
        for axis in range(2):
            if x[1-axis]:
                continue
            # x is sampled on this line, possibly as the zero symbol.
            other = y if y[1-axis] else z
            assert (x[axis] * other[1-axis]) % p**k == 0
            assert sum(v[x, other]) >= k
        count[r] += 1
    assert set(count) == set(range(1, k+1))
    return dict(sorted(count.items()))


def laws(p, k):
    # Raw square roots of masses, including a nonuniform law with gaps.
    n = p**k
    yield -1, {(0, 0): 1}
    for axis in (0, 1):
        for weighted in (False, True):
            raw = {}
            for t in range(n):
                if weighted and t % 5 == 4:
                    continue
                v = (t, 0) if axis == 0 else (0, t)
                raw[v] = 1 + (t % 2 if weighted else 0)
            yield axis, raw


def law_data(p, k):
    for axis, raw in laws(p, k):
        total = sum(t*t for t in raw.values())
        ratio = Fraction(1) if axis == -1 else Fraction(p**k*max(raw.values())**2, total)
        yield axis, raw, total, ratio


def integrals(p, k):
    n = p**k
    data = list(law_data(p, k))
    count = Counter()
    for r in range(k+1):
        scale = p**r
        units = range(1, n) if not r else range(1, max(2, n//scale))
        for u in units:
            if u % p == 0:
                continue
            ell = order(1-u, p, k)
            v = scale * pow(u, -1, n)
            for i in ((0,) if not r else (0, 1)):
                j = 1-i
                out = {}
                for x, y in product(alphabet(p, k), repeat=2):
                    a, b = y[i]-x[i], y[j]-x[j]
                    if a % scale:
                        out[x, y] = ()
                        continue
                    # Uniform lifted difference after division by p^r.
                    c, d = x[i]+u*(a//scale), (x[j]+v*b) % n
                    ts = ((c + t*(n//scale)) % n for t in range(scale))
                    out[x, y] = tuple((t, d) if i == 0 else (d, t) for t in ts)
                for f, g, h in product(data, repeat=3):
                    ax, fx, sx, mx = f
                    ay, gy, sy, my = g
                    az, hz, sz, mz = h
                    numerator = sum(wx*wx*wy*sum(hz.get(z, 0) for z in out[x, y])
                                    for x, wx in fx.items() for y, wy in gy.items())
                    square = Fraction(numerator**2, (scale*sx)**2 * sy * sz)
                    assert square <= 1
                    if r:
                        if ax != -1 and {ay, az} == {0, 1}:
                            assert square * scale**2 <= mx**2
                            count["changed line pin"] += 1
                        if r == k and ax == -1 and ay == j and az == i and my == mz == 1:
                            assert square == 1
                            count["point obstruction"] += 1
                    elif ax != -1 and (ay != ax or az != ax):
                        assert square * p**(k-ell) <= max(mx, my, mz)
                        count["unchanged mismatch"] += 1
                    count["total"] += 1
    return dict(sorted(count.items()))


def selector():
    pairs = [(101, 109), (113, 137), (149, 157), (173, 181), (193, 197)]
    d = len(pairs)
    choices = list(product((0, 1), repeat=d))
    mass = {x: prod(pairs[i][x[i]]**2 for i in range(d)) for x in choices}
    assert max(mass.values()) <= 4 * min(mass.values())
    for i in range(d):
        assert {(x[i], x[(i+1) % d]) for x in choices} == set(product(range(2), repeat=2))
    for x, y in product(choices, repeat=2):
        wrong_x = prod(pairs[i][x[i]]**2 for i in range(d) if x[i] != y[i])
        wrong_y = prod(pairs[i][y[i]]**2 for i in range(d) if x[i] != y[i])
        assert (mass[x] >= mass[y]) == (wrong_x >= wrong_y)
        assert wrong_x >= 101**(2*sum(i != j for i, j in zip(x, y)))
    return len(choices), sum(mass.values())


def singular():
    count = 0
    for a in range(1, 65):
        for b in range(1, 65):
            if gcd(a, b) != 1 or (a+b) % 2 == 0:
                continue
            q = a*a+b*b
            product_squared = 1
            for p, root in ((5, 2), (13, 5), (17, 4)):
                if q % p == 0:
                    continue
                for e in range(1, 5):
                    n = p**e
                    if e > 1:
                        root = next(t for t in range(root, n, n//p) if (1+t*t) % n == 0)
                    for sign in (-1, 1):
                        u = (a+sign*root*b)*pow(a-sign*root*b, -1, n) % n
                        assert (u == 1) == (b % n == 0)
                    if b % n == 0:
                        product_squared *= p*p
                        count += 1
            assert 4*b*b % product_squared == 0 and product_squared <= 4*q
    return count


def exponents():
    f = Fraction
    assert 1-f(1, 16)-f(9, 16) == f(3, 8)
    assert (f(3, 8)-f(1, 32))/2 == f(11, 64)
    assert f(1, 16)+f(9, 8)*(f(1, 16)+f(1, 32)) == f(43, 256) < f(11, 64)
    # Conditional exponential estimate with C=1, rounded upwards using 1/16.
    for p in (1009, 65537):
        for k in range(1, 11):
            # Certify a rational upper bound for p^(-k/2+1/16).
            lo, hi = 0, 10**9
            while lo+1 < hi:
                mid = (lo+hi)//2
                if mid**16 * p**(8*k-1) >= (10**9)**16:
                    hi = mid
                else:
                    lo = mid
            upper = f(hi, 10**9)
            assert upper**16 * p**(8*k-1) >= 1
            assert (1+(k+1)*upper)**32 <= p**k
    print("comparison exponent 43/256 < 44/256 and conditional exponential checks passed")


if __name__ == "__main__":
    for prime, depth in ((5, 1), (5, 2), (13, 1)):
        print(f"p={prime}, k={depth}, order changes by r", orders(prime, depth))
        print("exact squared integrals", integrals(prime, depth))
    print("adaptive string count, leaf count", selector())
    print("singular prime powers checked", singular())
    exponents()
