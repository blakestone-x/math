"""Exact checks for the unequal-endpoint count and the cycle split."""
from collections import Counter, defaultdict
from itertools import permutations, product
from math import gcd, isqrt


def sub(x, y):
    return x[0]-y[0], x[1]-y[1]


def height(x):
    return max(map(abs, x))


def norm(x):
    return x[0]**2+x[1]**2


def primitive(x):
    t = gcd(*x)
    return t, (x[0]//t, x[1]//t)


def rotate(x):
    return -x[1], x[0]


def bilinear(a, b, A, B):
    u = A[0]+B[0], A[1]+B[1]
    v = sub(A, B)
    return (b[0]*(u[0]*a[0] + u[1]*a[1])
            + b[1]*(v[1]*a[0] - v[0]*a[1]))


def equal_pairs(m):
    circles = defaultdict(list)
    for x in product(range(-m, m+1), repeat=2):
        circles[norm(x)].append(x)
    for c in circles.values():
        yield from product(c, repeat=2)


def transfer(m):
    counts = [0, 0]
    seen = set()
    for x, y in equal_pairs(m):
        d, s = sub(x, y), (x[0]+y[0], x[1]+y[1])
        if height(d) == 0 or height(s) == 0:
            continue
        k, a = primitive(d)
        j = rotate(a)
        l = s[0]//j[0] if j[0] else s[1]//j[1]
        assert (l*j[0], l*j[1]) == s
        b = (k, l)
        case = int(height(a)**2 > 2*m)
        if case:
            t, v = primitive(b)
            w = (t*a[0], t*a[1])
            assert primitive(w) == (t, a)
            left, right = w, v
        else:
            v, w = a, b
            left, right = v, w
        assert gcd(*v) == 1 and height(v)**2 <= 2*m
        assert height(v)*height(w) <= 2*m
        assert (case, v, w) not in seen
        seen.add((case, v, w))
        counts[case] += 1
        for A, B in [((3, 0), (1, 0)), ((1, 2), (-3, 4))]:
            C = norm(A)-norm(B)
            assert bilinear(left, right, A, B) == bilinear(a, b, A, B)
            assert (bilinear(left, right, A, B) == C) == (
                norm(sub(A, x)) == norm(sub(B, y)))
    assert all(counts)
    print("Primitive transfers in the two ranges", *counts)


def endpoints():
    m = 4
    pairs = list(equal_pairs(m))
    ends = list(product(range(-3, 4), repeat=2))
    cases = mass = 0
    for A, B in product(ends, repeat=2):
        if norm(A) == norm(B):
            continue
        solutions = {(x, y) for x, y in pairs
                     if norm(sub(A, x)) == norm(sub(B, y))
                     and max(height(sub(A, x)), height(sub(B, y))) <= m}
        # Independent convolution in the two squared labels.
        def labels(C):
            return Counter((norm(x), norm(sub(C, x)))
                           for x in product(range(-m, m+1), repeat=2)
                           if height(sub(C, x)) <= m)
        left, right = labels(A), labels(B)
        assert sum(v*right[t] for t, v in left.items()) == len(solutions)
        cases += 1
        mass += len(solutions)
    print("Unequal endpoint pairs", cases, "convolution solutions", mass)


def sharpness():
    # Construct solutions for fixed nonzero A,B using the line equation.
    A, B = (3, 0), (1, 0)
    for m in [256, 1024, 4096, 16384]:
        points = set()
        for u, v in product(range(1, isqrt(m)+1), repeat=2):
            if gcd(u, v) != 1:
                continue
            cap = m//(8*max(u, v))
            for k in range(-cap, cap+1):
                l, rem = divmod(2*u*k-2, v)
                if rem or not k or not l or abs(l) > cap:
                    continue
                x, y = (k*u-l*v, k*v+l*u), (-k*u-l*v, -k*v+l*u)
                assert norm(x) == norm(y)
                assert norm(sub(A, x)) == norm(sub(B, y))
                assert max(map(height, [x, y, sub(A, x), sub(B, y)])) <= m
                assert (x, y) not in points
                points.add((x, y))
        print("Constructed at side parameter", m, len(points))


def cycles():
    P = list(product(range(3), repeat=2))
    for j in [4, 5]:
        records = defaultdict(Counter)
        for seq in permutations(P, j):
            labels = tuple(norm(sub(seq[i], seq[i-1])) for i in range(j))
            records[seq[0], labels][norm(sub(seq[0], seq[-2]))] += 1
        total = sum(sum(c.values())**2 for c in records.values())
        equal = sum(v*v for c in records.values() for v in c.values())
        assert total > equal > 0
        print("Cycle length", j, "equal and unequal prefix comparisons",
              equal, total-equal)


if __name__ == "__main__":
    transfer(24)
    endpoints()
    sharpness()
    cycles()
    print("PASS")
