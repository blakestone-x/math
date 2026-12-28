"""Finite checks for light-rotations.md using the Python standard library.

Order computations and counting identities are exact. Logs and entropies
are checked in floating point with slack.
"""

from collections import Counter
from fractions import Fraction as F
from itertools import permutations, product
from math import expm1, isclose, log


def close(x, y):
    assert isclose(float(x), float(y), abs_tol=2e-10, rel_tol=2e-10), (x, y)


def multiply(z, w):
    a, b = z
    x, y = w
    return a*x-b*y, a*y+b*x


def power(z, k):
    w = 1, 0
    for _ in range(k):
        w = multiply(w, z)
    return w


def norm(z):
    return z[0]**2+z[1]**2


def orders(z):
    """Successively divide by the primes 2+i and 2-i above 5."""
    assert z != (0, 0)
    result = []
    for sign in (1, -1):
        k, w = 0, z
        while True:
            a, b = multiply(w, (2, -sign))
            if a % 5 or b % 5:
                break
            w = a//5, b//5
            k += 1
        result.append(k)
    return tuple(result)


def entropy(p):
    if p in (0, 1):
        return 0
    return -p*log(p)-(1-p)*log(1-p)


def circle(r):
    # A Gaussian circle seen from zero. The two orders are j, r-j.
    sites = [multiply(power((2, 1), j), power((2, -1), r-j))
             for j in range(r+1)]
    assert len(set(sites)) == r+1 and all(norm(y) == 5**r for y in sites)
    assert [orders(y) for y in sites] == [(j, r-j) for j in range(r+1)]
    return sites


def split_entropy():
    sites = circle(13)
    for chosen in [sites, sites[:3]+sites[7:9]+sites[-1:]]:
        k = len(chosen)
        depths = [orders(y) for y in chosen]
        p = [[F(sum(v[h] >= r for v in depths), k) for r in range(1, 14)]
             for h in (0, 1)]
        assert all(u+v == 1 for u, v in zip(p[0], reversed(p[1])))
        cost = sum(-t*log(t) for side in p for t in side if t)
        close(cost, sum(map(entropy, p[0])))
        # Units are log 5 for both sides. Mean height divides by two.
        integral = sum(t*(1-t) for side in p for t in side)
        pairs = list(product(depths, repeat=2))
        absolute = F(sum(abs(y[0]-z[0]) for y, z in pairs), k*k)
        assert integral == absolute
        print(f"Group of {k}: binary entropy sum {cost:.8f}, "
              f"twice mean rotation height / log 5 = {absolute}")


def prime_factors(a):
    p = 2
    while p*p <= a:
        while a % p == 0:
            yield p
            a //= p
        p += 1
    if a > 1:
        yield a


def cancellation():
    sites = [(0, 0)] + circle(8)
    pairs = list(permutations(sites, 2))
    n = len(sites)
    law = {(x, y): (F(1, n-1) if x == (0, 0) else F(0))-F(1, len(pairs))
           for x, y in pairs}
    assert sum(law.values()) == 0
    # Sum of original cell overlaps, one split coordinate at a time.
    split = []
    for h in (0, 1):
        gaps = {(x, y): orders((x[0]-y[0], x[1]-y[1]))[h] for x, y in pairs}
        value = sum(sum(law[e] for e in pairs if gaps[e] >= level)
                    for level in range(1, max(gaps.values())+1))
        assert value == sum(law[e]*gaps[e] for e in pairs)
        split.append(value)
    finite = Counter()
    arch = 0.
    for (x, y), mass in law.items():
        length = norm((x[0]-y[0], x[1]-y[1]))
        arch -= mass*log(length)
        for p in prime_factors(length):
            finite[p] += mass
    assert finite[5] == sum(split) and finite[5] != 0
    # The total finite contribution on both coordinates is log N(x-y).
    # The archimedean grid error mean cancels for the signed pair law.
    close(arch + sum(mass*log(p) for p, mass in finite.items()), 0.)
    print(f"Original overlap difference above 5 in order units {tuple(map(str, split))}")
    print("Combined finite and archimedean difference 0 within tolerance")


def subset_bounds():
    checked = 0
    for budget in (1, 7, 100):
        a, sigma = 2., 0.09
        B = log(2+log(32)/budget)

        def gain(m):
            return a/(4*B)*log(1+log(m)/budget)

        def weight(m, k):
            return max(0, expm1(sigma*(min(log(k), a)-a/4-gain(m))))

        for m in range(2, 17):
            for s in range(2, m+1):
                gap = gain(m)-gain(s)
                assert gap+1e-12 >= a*log(m/s)/(4*B*(budget+log(m)))
                for k in range(1, m):
                    for j in range(max(1, k-m+s), min(k, s-1)+1):
                        w, reduced = weight(m, k), weight(s, j)
                        assert ((1+sigma*gap)*w <=
                                reduced+sigma*(1+w)*log(k/j)+1e-12)
                        assert w <= (k/j)**sigma*(1+reduced)+1e-12
                        checked += 1
    print(f"Subset gains and weight comparisons on {checked} feasible inputs")


def grouping():
    sites = circle(13)
    for bound in (0, 1, 2, 4, 7):
        # Height of u(j,k) is |j-k| log(5)/2.
        remaining = set(range(len(sites)))
        sizes = []
        hits = sum(abs(i-j) <= bound for i, j in product(remaining, repeat=2))
        while remaining:
            rows = [{j for j in remaining if abs(i-j) <= bound}
                    for i in sorted(remaining)]
            group = max(rows, key=len)
            assert max(group)-min(group) <= 2*bound
            remaining -= group
            sizes.append(len(group))
        assert hits <= 2*sum(k*k for k in sizes)
        print(f"Height cutoff {bound} in units log(5)/2: {hits} hits, groups {sizes}")


def unequal_sizes():
    N, K = 24, 32
    counts = []
    for x in range(1, N+1):
        radii = Counter(b-2*x*u+x*x for u in range(1, K+1)
                        for b in range(K*K+1, K*K+N*K+1))
        assert len(radii) <= 3*N*K
        assert min(radii) > 0
        fraction = F(sum(v for v in radii.values() if 8*v >= K), N*K*K)
        assert fraction >= F(5, 8)
        counts.append(fraction)
    print(f"Unequal populations N={N}, K={K}, minimum fraction >= K/8: {min(counts)}")


if __name__ == "__main__":
    split_entropy()
    cancellation()
    subset_bounds()
    grouping()
    unequal_sizes()
