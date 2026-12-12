"""Exact one-point slope audit for the n=17, eleven-cocircular obstruction.

No host point sets are enumerated. Every check is in Z[X]/Phi_{2h}(X).
Dependencies: Python 3, SymPy (only for computing cyclotomic polynomials).
"""
from itertools import combinations, permutations
from collections import Counter
from sympy import Poly, cyclotomic_poly, symbols


def table(h, axis):
    m = 2*h
    x = symbols("x")
    c = tuple(reversed(tuple(map(int, Poly(cyclotomic_poly(m, x), x).all_coeffs()))))
    degree = len(c)-1
    zero = (0,)*degree
    assert c[-1] == 1

    def reduce(a):
        a = list(a)
        while len(a) > degree:
            lead = a.pop()
            shift = len(a)-degree
            for j in range(degree):
                a[shift+j] -= lead*c[j]
        return tuple(a+[0]*(degree-len(a)))

    def mul(a, b):
        r = [0]*(len(a)+len(b)-1)
        for i, u in enumerate(a):
            for j, v in enumerate(b):
                r[i+j] += u*v
        return reduce(r)

    def plus(a, b):
        return tuple(u+v for u, v in zip(a, b))

    def sub(a, b):
        return tuple(u-v for u, v in zip(a, b))

    def unit(k):
        return reduce([0]*(k % m)+[1])

    def cosine(k):
        return plus(unit(k), unit(-k))

    one = unit(0)
    two = plus(one, one)
    projection = {k: cosine(k) for k in range(h+1)}
    multiplicities = Counter(min(j % m, (-j) % m) for j in (2*k-axis for k in range(h)))
    levels = sorted(multiplicities)
    old = [sub(two, projection[2*k]) for k in range(1,h//2+1)]
    assert len(set(old)) == len(old)
    assert sum(multiplicities.values()) == h
    required = 11-2*(8-h//2)
    stats = Counter()
    best_off = 0
    for i, j in combinations(levels, 2):
        Si, Sj = projection[i], projection[j]
        b = sub(Si, Sj)
        assert b != zero
        bb = mul(b,b)
        allowed = {mul(bb,u) for u in old}
        for u, v in permutations(old, 2):
            a = sub(v,u)
            aa = mul(a,a)
            ab = mul(a,b)
            rhs = plus(bb,aa)
            if sub(rhs, mul(ab,Si)) != mul(bb,u):
                continue
            assert sub(rhs, mul(ab,Sj)) == mul(bb,v)
            count = sum(multiplicities[k] for k in levels
                        if sub(rhs,mul(ab,projection[k])) in allowed)
            unit_signed = aa == bb
            stats["two-hit-equations"] += 1
            if not unit_signed:
                best_off = max(best_off,count)
            if count >= required:
                stats["passing"] += 1
                assert axis == 0 and (a == b or
                    (h%2 == 0 and a == tuple(-z for z in b))), (h,axis,i,j,u,v,count)
    print(h, axis, required, best_off, stats["two-hit-equations"], stats["passing"])


if __name__ == "__main__":
    print("h axis threshold max-offcircle-two-hit two-hit-equations passing-equations")
    for h in range(11,18):
        for axis in range(1+(h%2==0)):
            table(h,axis)
