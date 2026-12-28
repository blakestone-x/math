"""Exact local checks for step-intervals.md. Python 3.10+ standard library."""
from collections import Counter
from functools import cache
from itertools import combinations, product


def sub(x, y):
    return x[0]-y[0], x[1]-y[1]


def mul(x, y):
    a, b = x
    c, d = y
    return a*c-b*d, a*d+b*c


def norm(x):
    return x[0]**2 + x[1]**2


ONE, ZERO = (1, 0), (0, 0)
PRIMES = ((2, 1), (2, -1))
ROOTS = (-7, 7)  # two roots of -1 modulo 25


def reduce_at(x, h):
    return (x[0]+ROOTS[h]*x[1]) % 25


def divide_at(x, h, count):
    a, b = PRIMES[h]
    for _ in range(count):
        u, v = mul(x, (a, -b))
        assert u % 5 == v % 5 == 0
        x = u//5, v//5
    return x


def order(x, h):
    assert x != ZERO
    v = 0
    while reduce_at(x, h) % 5 == 0:
        v += 1
        x = divide_at(x, h, 1)
    return v


def power(x, j):
    z = ONE
    for _ in range(j):
        z = mul(z, x)
    return z


def step(profile):
    return mul(*(power(p, j) for p, j in zip(PRIMES, profile)))


def meet(x, y):
    return tuple(min(i, j) for i, j in zip(x, y))


def bounds(x, y, z):
    l, t = meet(x, y), meet(x, z)
    c = sum(l)
    assert c == sum(t)
    left, right = max(0, c-x[1]), min(c, x[0])
    a = min(c, *x, sum(x)-c)
    assert a == right-left and left <= l[0] <= right and left <= t[0] <= right
    h1, h2 = sub(z, y)
    b = min(abs(h1), abs(h2)) if h1*h2 < 0 else 0
    s = sub(t, l)
    r = abs(s[0])
    assert s[0] == -s[1] and r <= min(a, b)
    assert not a or (sum(x) and sum(y))
    assert not b or (sum(y) and sum(z))
    if r:
        assert s[0]*h1 > 0 and s[1]*h2 > 0
    digits = tuple(x[h]-max(l[h], t[h]) for h in range(2))
    assert min(digits) >= 0 and sum(digits) == sum(x)-c-r >= a-r
    for h, j in enumerate(digits):
        if j:
            assert (l[h], t[h]) == (y[h], z[h])
            assert x[h]+min(0, s[h]) == z[h]+j
    if b > r:
        h = int(h2 > 0)
        assert s[h] == r and z[h] >= y[h]+b
    return a, b, s, digits


@cache
def primitive_count(c1, c2, h, digits):
    """Check the full residue count, including a translated affine form."""
    constant = sub(mul(c1, (3, 4)), mul(c2, (-2, 3)))
    minimum = min(order(c1, h), order(c2, h))
    A, B, C = (reduce_at(divide_at(c, h, minimum), h)
               for c in (c1, c2, constant))
    assert A % 5 or B % 5
    q = 5**digits
    count = sum((A*i-B*j+C) % q == 0 for i, j in product(range(25), repeat=2))
    assert count*q == 25**2
    return minimum


def test_profiles():
    totals = Counter()
    profiles = list(product(range(5), repeat=2))
    for x, y, z in product(profiles, repeat=3):
        if sum(meet(x, y)) != sum(meet(x, z)):
            continue
        a, b, s, digits = bounds(x, y, z)
        r = abs(s[0])
        totals["profiles"] += 1
        totals["changes"] += bool(r)
        if max(*x, *y, *z) > 2:
            continue
        # u=alpha/beta of norm one with v_h(u)=s[h].
        if r:
            alpha = power(PRIMES[int(s[1] > 0)], r)
            beta = alpha[0], -alpha[1]
        else:
            alpha, beta = (1, 5), (1, -5)  # 1-u has positive order
        assert norm(alpha) == norm(beta) and alpha != beta
        assert tuple(order(alpha, h)-order(beta, h) for h in range(2)) == s
        if b > r:
            h = int(z[1] > y[1])
            # beta*z=(beta-alpha)*x+alpha*y. Here beta is a unit.
            assert order(beta, h) == 0
            amin = primitive_count(mul(sub(beta, alpha), step(x)),
                                   mul(alpha, step(y)), h, b-r)
            assert amin <= y[h]+r and amin+(b-r) <= z[h]
            totals["xy"] += 1
        if a > r:
            for h, j in enumerate(digits):
                if j:
                    # beta*z-alpha*y=(beta-alpha)*x.
                    amin = primitive_count(mul(beta, step(z)), mul(alpha, step(y)), h, j)
                    assert amin == order(beta, h)+z[h]
                    assert amin+j <= order(sub(beta, alpha), h)+x[h]
                    totals["yz"] += 1
    assert totals["xy"] and totals["yz"]
    print("Equal-sum profiles through order 4", totals["profiles"],
          "with changes", totals["changes"])
    print("Primitive residue checks through order 2, x,y", totals["xy"],
          "and y,z", totals["yz"])


def test_joint_and_sieve():
    projections = {(reduce_at((a, b), 0), reduce_at((a, b), 1))
                   for a, b in product(range(25), repeat=2)}
    assert len(projections) == 25**2
    # Test an unequal pair of required depths on the two sides.
    hits = sum((s[0]+3*t[0]+1) % 25 == 0 and (s[1]-t[1]-2) % 5 == 0
               for s, t in product(projections, repeat=2))
    assert hits == 25**4 // (25*5)
    print("Two simultaneous split congruences, hits", hits, "of", 25**4)
    choices = Counter()
    for alpha, beta in (((-1, 0), ONE), ((1, 5), (1, -5))):
        for x, t in product(product(range(-4, 5), repeat=2), repeat=2):
            if not reduce_at(t, 0) % 5:
                continue
            # y=x-beta*t, z=x-alpha*t. The pin is recovered uniquely.
            y = sub(x, mul(beta, t))
            z = sub(x, mul(alpha, t))
            assert norm(sub(x, z)) == norm(sub(x, y)) > 0
            assert sub(mul(beta, z), mul(alpha, y)) == mul(sub(beta, alpha), x)
            assert order(sub(y, x), 0) == 0
            v = order(sub(beta, alpha), 0)
            assert order(sub(z, y), 0) == v
            excluded = int(v > 0)
            assert reduce_at(sub(z, y), 0) % 5 != excluded
            choices[excluded] += 1
    assert choices[0] and choices[1]
    print("Sieve transfer, excluded 0 and 1", choices[0], choices[1])


def test_triples():
    count, sharp, weighted_pairs = 0, 0, 0
    for a1, a2 in product(range(4), repeat=2):
        words = list(product(range(a1+1), range(a2+1)))
        # Multiply the weights in the paper by two to keep integer arithmetic.
        for weights in ((1, 1), (1, 200), (200, 200)):
            T = a1*weights[0]+a2*weights[1]
            for triple in product(words, repeat=3):
                gaps = [sum(w*abs(i-j) for w, i, j in zip(weights, y, z))
                        for y, z in combinations(triple, 2)]
                assert sum(gaps) <= 2*T
                assert 3*min(gaps) <= 2*T
                count += 1
                sharp += bool(T and sum(gaps) == 2*T)
    # Three one-digit levels can attain the best-pair fraction exactly.
    witness = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
    assert all(sum(abs(i-j) for i, j in zip(y, z)) == 2
               for y, z in combinations(witness, 2))
    for T, D in product(range(40), repeat=2):
        for R in range(min(T, D)+1):
            if 3*R > 2*T:
                continue
            if D >= 2*T:
                assert D-R >= T
            else:
                assert 6*(T-R) > D
            weighted_pairs += 1
    print("Weighted triples", count, "attaining total bound with T>0", sharp)
    print("Two-order budget checks", weighted_pairs, "best-pair fraction attained 2/3")


if __name__ == "__main__":
    test_profiles()
    test_joint_and_sieve()
    test_triples()
    print("All finite checks passed.")
