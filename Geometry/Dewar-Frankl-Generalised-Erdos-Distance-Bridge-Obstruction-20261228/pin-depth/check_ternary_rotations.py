"""Exact finite diagnostics for ternary-rotations.md, Python 3.10+."""

from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, prod

if not __debug__:
    raise SystemExit("Run with assertions enabled.")


def binomials():
    cases = 0
    for t, u in product(range(9), repeat=2):
        # Integrated product of the binomial probabilities on [0,1].
        joint = {(i, j): F(comb(t, i)*comb(u, j), (t+u+1)*comb(t+u, i+j))
                 for i in range(t+1) for j in range(u+1)}
        for k in range(t+u+1):
            assert sum(w for (i, j), w in joint.items() if i+j == k) == F(1, t+u+1)
        for a, b in joint:
            prefix = sum(w for (i, j), w in joint.items() if i <= a and j <= b)
            target = F((a+1)*(b+1), (t+1)*(u+1))
            assert prefix >= target
            if a == t or b == u:
                assert prefix == target
            cases += 1
    print("integrated binomial prefix tests", cases)


def weighted():
    def convolution(a, b):
        c = [0]*(len(a)+len(b)-1)
        for i, x in enumerate(a):
            for j, y in enumerate(b):
                c[i+j] = max(c[i+j], x*y)
        return c

    arrays = [a for length in range(1, 5)
              for a in product(range(4), repeat=length) if any(a)]
    desc = {a: sorted(a, reverse=True) for a in arrays}
    tight = 0
    for a, b in product(arrays, repeat=2):
        c = convolution(a, b)
        compressed = convolution(desc[a], desc[b])
        assert all(x >= y for x, y in zip(sorted(c, reverse=True), compressed))
        lhs = sum(compressed)*len(a)*len(b)
        rhs = sum(a)*sum(b)*len(c)
        assert lhs >= rhs
        tight += sum(c)*len(a)*len(b) == rhs
    print("weighted array pairs", len(arrays)**2, "equality cases", tight)


def boxes():
    def subsets(m, n):
        points = tuple(product(range(m), range(n)))
        return [s for j in range(1, len(points)+1) for s in combinations(points, j)]

    cases = 0
    for m, n in ((3, 2), (2, 3)):
        for a, b in product(subsets(3, 2), subsets(m, n)):
            diff = {(i-k, j-l) for i, j in a for k, l in b}
            assert len(diff)*6*m*n >= len(a)*len(b)*(m+2)*(n+1)
            cases += 1
    print("two-dimensional difference sets", cases)


def costs():
    # g(j,j) / kappa <= .99j except at j=2. Take the 200th
    # power before comparing to eliminate all logarithms.
    for j in range(1, 101):
        r = F((j+1)**2, 2*j+1)
        assert r**4 >= F(9, 5)
        assert (r**200 <= F(9, 5)**(99*j)) == (j != 2)
        for k in range(1, 101):
            assert (1+j+k)**2 >= (1+2*j)*(1+2*k)
    assert F(4, 3)**200 < F(9, 5)**99
    # log(9/5) >= (4/5)/(9/5) suffices for the derivative bound.
    assert F(6, 28) < F(99, 200)*F(4, 9)
    print("valuation rates through 100, exceptional exponent", 2)

    # With theta=4 log(m), check the binary entropy penalty in (11)
    # at r=a/d. Raise its exponential to d for rational comparisons.
    cases = 0
    for m, d in product((2, 5, 37), range(2, 21)):
        for a in range(d//2+1, d+1):
            entropy = F(d**d, a**a*(d-a)**(d-a))
            for q in (F(1, 16), F(1), F(12, 5)):
                assert entropy*q**a/m**(d-a) <= (max(1, q)*F(m+1, m))**d
                if a != d:
                    ez = F(a, d-a)/q
                    assert (1+ez*q)**d/ez**a == entropy*q**a
                cases += 1
    print("optional-divisor entropy tests", cases)


def entropy():
    # For a fixed vector of exponents use correlated ternary allocation
    # counts, allowing missing vectors. Check that the inserted weight
    # preserves the ideal sum and its mean log gain is nonnegative.
    cases = 0
    for length in range(1, 5):
        box = list(product(range(3), repeat=length))
        for weights in ([1]*len(box), [int(len(set(v)) == 1) for v in box],
                        [sum(v) % 5 for v in box]):
            mass = sum(weights)
            factors = [F(len(box)*w, mass) for w in weights]
            assert sum(factors) == len(box)
            assert prod(x**w for x, w in zip(factors, weights)) >= 1
            cases += 1
    print("conditional ternary entropy gains", cases)


def norm(z):
    a, b = z
    return a*a+b*b


def conj(z):
    return z[0], -z[1]


def mul(z, w):
    a, b = z
    x, y = w
    return a*x-b*y, a*y+b*x


def order(z, pi):
    assert norm(z) > 0
    v, p = 0, norm(pi)
    while True:
        a, b = mul(z, conj(pi))
        if a % p or b % p:
            return v
        z = a//p, b//p
        v += 1


def rotations():
    factors = ((2, 1), (3, 2), (4, 1))
    q = prod(norm(z)**2 for z in factors)
    bases = [(1, 0), (1, 1), (3, 0), (1, 6)]
    # Avoid all split factors, with distinct base radii.
    assert all(norm(z) % norm(p) for p in factors for z in bases)
    assert len({norm(z) for z in bases}) == len(bases)
    points = {}
    for e in product(range(3), repeat=len(factors)):
        rotor = (1, 0)
        for pi, j in zip(factors, e):
            for l in range(2):
                rotor = mul(rotor, pi if l < j else conj(pi))
        assert norm(rotor) == q
        for z in bases:
            x = mul(rotor, z)
            assert x not in points and norm(x) == q*norm(z)
            assert tuple(order(x, pi) for pi in factors) == e
            points[x] = e
    records = defaultdict(set)
    images = defaultdict(set)
    for (x, a), (y, b) in product(points.items(), repeat=2):
        d, e = norm(x), norm(y)
        length = norm((x[0]-y[0], x[1]-y[1]))
        diff = tuple(i-j for i, j in zip(a, b))
        records[d, e, length].add(diff)
        images[d, e, diff].add(length)
    assert max(map(len, records.values())) == 2
    assert max(map(len, images.values())) == 1
    assert len(images) == len(bases)**2 * 5**len(factors)
    assert F(len(points)**2, len(images)) == F(9, 5)**len(factors)
    print("ternary copies", len(points), "ordered pairs", len(points)**2,
          "difference records", len(images), "triangle records including diagonal",
          len(records))
    for k in range(1, 9):
        differences = {tuple(v-x[0] for v in x[1:]) for x in product(range(3), repeat=k)}
        assert len(differences) == 3**k-2**k
    print("component difference counts through size 8 verified")


def optimized_exponents():
    # At size three compare log(ratio(t))/t to log(64/37)/3 exactly.
    best = F(64, 37)
    for t in range(1, 16):
        shifts = {(b-a, c-a) for a, b, c in product(range(t+1), repeat=3)}
        assert len(shifts) == (t+1)**3-t**3
        ratio = F((t+1)**3, len(shifts))
        assert ratio**3 <= best**t and (ratio**3 == best**t) == (t == 3)
    assert 17**3 < best**16  # decreasing log(t+1)/t tail
    print("size-three component optimum", 3, "ratio", best, "tail from", 16)


if __name__ == "__main__":
    binomials()
    weighted()
    boxes()
    costs()
    entropy()
    rotations()
    optimized_exponents()
