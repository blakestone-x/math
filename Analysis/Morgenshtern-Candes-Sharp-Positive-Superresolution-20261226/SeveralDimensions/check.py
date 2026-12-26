"""Exact polynomial coefficient checks for the Kergin path identity.
Only Python's standard library is needed. These are finite checks.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product
from math import factorial as fac, prod, comb


def unit(k, i):
    return tuple(int(i == j) for j in range(k))


def plus(a, b):
    return tuple(x+y for x, y in zip(a, b))


def mul(p, q):
    out = defaultdict(Q)
    for a, c in p.items():
        for b, d in q.items():
            out[plus(a, b)] += c*d
    return {a: c for a, c in out.items() if c}


@lru_cache(None)
def integrate(gamma, vertices, variable):
    # Integral of a monomial on the simplex, with an optional variable
    # final vertex. Polynomial variables are barycentric weights then x.
    k, m = len(gamma), len(vertices)+int(variable)
    poly = {(0,)*(m+k): Q(1)}
    for i, power in enumerate(gamma):
        linear = {unit(m+k, j): point[i] for j, point in enumerate(vertices)}
        if variable:
            linear[plus(unit(m+k, m-1), unit(m+k, m+i))] = Q(1)
        for _ in range(power):
            poly = mul(poly, linear)
    out = defaultdict(Q)
    for a, c in poly.items():
        # Dirichlet integral with unnormalized simplex volume.
        out[a[m:]] += c*Q(prod(fac(t) for t in a[:m]), fac(m-1+sum(a[:m])))
    return dict(out)


def check(vertices, degree):
    r, k = len(vertices), len(vertices[0])
    count = 0
    for gamma in product(range(degree+1), repeat=k):
        if sum(gamma) > degree:
            continue
        terms = defaultdict(Q)
        for j in range(r+1):
            for path in product(range(k), repeat=j):
                beta = tuple(path.count(i) for i in range(k))
                nu = tuple(g-b for g, b in zip(gamma, beta))
                if min(nu) < 0:
                    continue
                scale = prod(fac(g)//fac(n) for g, n in zip(gamma, nu))
                poly = integrate(nu, vertices[:j+1], j == r)
                for v, i in zip(vertices, path):
                    poly = mul(poly, {unit(k, i): 1, (0,)*k: -v[i]})
                for a, c in poly.items():
                    terms[a] += c*scale
        assert {a: c for a, c in terms.items() if c} == {gamma: 1}
        count += 1
    print(f"k={k}, r={r}, degree={degree}, distinct={len(set(vertices))}, identities={count}")


def stencil_check():
    count = 0
    for n in range(1, 32):
        for j in range(1, n+1):
            for i in range(n+1):
                # Coefficient at sample i in the exact discrete Taylor formula.
                initial = sum(comb(n, l)*comb(l, i)*(-1)**(l-i)
                              for l in range(i, j))
                tail = sum(comb(n-1-u, j-1)*comb(j, i-u)*(-1)**(j-i+u)
                           for u in range(max(0, i-j), min(i, n-j)+1))
                assert initial+tail == int(n == i)
                count += 1
    print("discrete Taylor coefficients checked", count)


if __name__ == "__main__":
    a, b, c = (Q(1, 2), Q(-1, 5)), (Q(0), Q(2, 3)), (Q(-1), Q(-1))
    check((a, b, c), 6)
    check((a, b, a), 6)
    check((a, a, a, a), 7)
    check(((1, 1, 0), (0, -1, 0), (1, 0, 1)), 5)
    stencil_check()
