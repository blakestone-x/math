"""Exact examples for scale-curves.md, Python 3.10+. No floating point."""

from collections import Counter
from fractions import Fraction
from itertools import product
from math import isqrt, prod
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

ops = run_path(str(Path(__file__).with_name("check_translated_squares.py")))
add, sub, mul, bar, norm, scale, div = (
    ops[k] for k in "add sub mul bar norm scale div".split()
)


def rank(rows):
    basis = {}
    for row in rows:
        row = list(map(Fraction, row))
        for j in range(len(row)):
            value = row[j]
            if value:
                if j not in basis:
                    basis[j] = [v/value for v in row]
                    break
                row = [v-value*w for v, w in zip(row, basis[j])]
    return len(basis)


def columns(matches):
    # Translating the second box horizontally makes all indices nonnegative.
    rows = [(1, x, y, z+50, t) for (x, y), (z, t) in matches]
    assert rank(rows) == 4
    assert rank([row+(norm(row[1:3]), norm(row[3:])) for row in rows]) == 4


def gaussian_square(u):
    # A square root in Q(i) of an integral value is integral.
    n = isqrt(norm(u))
    if n*n != norm(u):
        return False
    x, y = isqrt((n+u[0])//2), isqrt((n-u[0])//2)
    return x*x-y*y == u[0] and 2*x*y == abs(u[1])


def delta(u):
    u2 = mul(u, u)
    return add(mul(u2, u2), scale(u, 80000))


def cubic():
    # f=(lambda,t), lambda*g=(100,0), c=0. On lambda*N(f)=10000
    # the weighted matches are exactly the zeros of the affine residual.
    # U*W^2+U^2*W-20000=0. At U=-v the discriminant is U^4+80000*U.
    m = 80
    matches = []
    for w in product(range(-50, 50), range(-20, 20)):
        if norm(w) % 2:
            continue
        x = norm(w)//2
        if x < m and x*x == 200*w[0]:
            matches.append(((x, 0), w))
    columns(matches)
    # Shift the second imaginary coordinate by 20 as well in this example.
    assert rank([(1, *v, z+50, t+20, norm(v), norm((z+50, t+20)))
                 for v, (z, t) in matches]) == 4
    assert len(matches) == 5
    for (x, _), w in matches:
        # On this cubic N(f+v) - lambda*N(g+w)
        # = x^2 - 200*w_1 + (2*x-N(w))*lambda.
        assert x*x == 200*w[0] and 2*x == norm(w)
    vals = {v: delta(scale(v, -1)) for v in product(range(m), repeat=2)}
    exc = {v for v, d in vals.items() if gaussian_square(d)}
    assert {v for v, _ in matches} <= exc
    assert any(vals[v] != (0, 0) for v in exc)
    assert len(exc) < m
    print("cubic rank 3, matches", len(matches), "split fibers", sorted(exc))

    primes = [13, 17, 29, 37, 41, 53, 61, 73, 89, 97, 101]
    charge = Counter()
    filter_set = set(vals)
    for p in primes:
        roots = [i for i in range(p) if (1+i*i) % p == 0]
        assert len(roots) == 2
        squares = {i*i % p for i in range(p)}
        allowed = {a for a in range(p) if (a**4+80000*a) % p in squares}
        assert (2*len(allowed)-p-4) <= isqrt(9*p)
        for i in roots:
            filter_set = {(x, y) for x, y in filter_set
                          if (-x-i*y) % p in allowed}
            assert exc <= filter_set
            for v, w in product(exc, repeat=2):
                if v != w:
                    a, b = sub(v, w)
                    if (a+i*b) % p == 0:
                        charge[v, w, p] += 1
    for v, w in product(exc, repeat=2):
        if v != w:
            assert norm(sub(v, w)) % prod(p**charge[v, w, p] for p in primes) == 0
    print("split prime ideals", 2*len(primes), "survivors", len(filter_set),
          "exact congruence charges", sum(charge.values()))


def conic():
    # f=(lambda,t), lambda*g=(a,t), c=1-k-a^2+k*lambda.
    # P=(lambda-1)(N(f)-(k-1)*lambda+a^2).
    a, k = 5, 436
    m = 30
    matches = [((x, y), (z, y))
               for x, y, z in product(range(m), range(m), range(-50, 50))
               if z*z+y*y == 2*x+k and x*x+y*y+1-k-a*a == 2*a*z]
    columns(matches)
    assert len(matches) == 11
    for l, t in product(range(-9, 10), repeat=2):
        p = l*(l*l+t*t-(1-k-a*a+k*l))-(a*a+t*t)
        assert p == (l-1)*(l*l+t*t-(k-1)*l+a*a)
        for (x, y), (z, h) in matches:
            # lambda times the weighted residual is P identically.
            assert l*norm((l+x, t+y))-norm((a+l*z, t+l*h)) == p
    maps = Counter()
    for v, w in matches:
        u = scale(v, -1)
        W = div(sub(scale(u, k-1), (2*a*a, 0)), sub(scale(u, 2), (k-1, 0)))
        assert add(scale(mul(u, W), 2), (2*a*a, 0)) == scale(add(u, W), k-1)
        for sign in (1, -1):
            Z = div(add((2*a, 0), scale(sub(u, W), sign)), add(u, W))
            # w*=-Z(-v)=(A*v+B)/(v+D)
            A, B, D = -sign, a-sign*(k-1), sign*a
            assert scale(Z, -1) == div(add(scale(v, A), (B, 0)), add(v, (D, 0)))
            out = w if sign == 1 else bar(w)
            if scale(Z, -1) == out:
                assert mul(add(v, (D, 0)), sub(out, (A, 0))) == (B-A*D, 0)
                maps[sign] += 1
    assert min(maps[1], maps[-1]) >= 3 and sum(maps.values()) == len(matches)
    print("conic rank 3, matches", len(matches), "Mobius signs", sorted(maps.items()))


if __name__ == "__main__":
    cubic()
    conic()
