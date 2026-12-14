#!/usr/bin/env python3
"""Exact arithmetic diagnostics, not the existence of asymptotic cutoffs."""
from collections import Counter
from functools import lru_cache
from itertools import product, combinations, combinations_with_replacement
from math import gcd


def divide(a, b):
    """Exact quotient in Z[X], coefficients increasing, b monic."""
    a = list(a)
    assert b[-1] == 1 and len(a) >= len(b)
    c = [0] * (len(a) + 1 - len(b))
    for i in reversed(range(len(c))):
        c[i] = a[i+len(b)-1]
        for j, v in enumerate(b):
            a[i+j] -= c[i]*v
    assert not any(a)
    return c


@lru_cache(None)
def cyclotomic(h):
    a = [-1] + [0]*(h-1) + [1]
    for j in range(1, h):
        if h % j == 0:
            a = divide(a, cyclotomic(j))
    return tuple(a)


def roots(h):
    f = cyclotomic(h)
    v = [1]+[0]*(len(f)-2)
    rows = []
    for _ in range(h):
        rows.append(tuple(v))
        v = [0]+v
        t = v.pop()
        for j in range(len(v)):
            v[j] -= t*f[j]
    assert tuple(v) == rows[0]
    return rows


def rank(rows):
    """Primitive integer elimination, rank over Q."""
    piv = {}
    for row in rows:
        v = list(row)
        while any(v):
            j = next(i for i, x in enumerate(v) if x)
            if j not in piv:
                piv[j] = v
                break
            w = piv[j]
            v = [x*w[j]-y*v[j] for x, y in zip(v, w)]
            g = gcd(*v)
            if g > 1:
                v = [x//g for x in v]
    return len(piv)


def grid(h, masks, signs, c):
    # t_i*t_j treated as independent formal basis elements over the
    # real cyclotomic field. Work inside the full cyclotomic field.
    Z = roots(h)
    f = len(Z[0])
    b = len(masks)
    pairs = {ij:k for k, ij in enumerate(combinations_with_replacement(range(b), 2))}
    N = len(pairs)
    unit = Z[0]
    assert f == sum(gcd(a, h) == 1 for a in range(h))
    assert all(2*len(mask) > h for mask in masks)

    sites = [(i, j) for i, mask in enumerate(masks) for j in mask]
    dim = 0
    xi = 1-c
    for mask in masks:
        A = [Z[j] for j in mask]
        dim += rank(A)
        if rank([z+(1,) for z in A]) > rank(A):
            xi = 0
    X = [[0]*(f*i)+[signs[i]*z for z in Z[j]]+[0]*(f*(b-i-1))
         for i, j in sites]
    if c:
        X.append([0]*(b*f))
        sites.append((b, 0))
    v = rank([tuple(x)+(1,) for x in X])-1
    assert v == dim-xi
    assert v <= b*f
    if all(len(z) == h for z in masks):
        assert v == b*f

    def put(a, key, u, factor):
        k = f*pairs[key]
        for j, z in enumerate(u):
            a[k+j] += factor*z

    labels = Counter()
    for (i, x), (j, y) in combinations(sites, 2):
        assert i <= j
        a = [0]*(N*f)
        put(a, (i, i), unit, 1)
        if j < b:
            put(a, (j, j), unit, 1)
            for k in ((x-y) % h, (y-x) % h):
                put(a, (i, j), Z[k], -signs[i]*signs[j])
        assert any(a)
        labels[tuple(a)] += 1
    assert rank(labels) == N*f//2
    assert len(labels) == N*((h-1)//2)+b*(b-1)//2+b*c
    assert max(labels.values()) <= len(sites)
    if f == h-1:
        assert len(labels)-N*f//2 == b*(b-1)//2+b*c
    return xi


def grids():
    count = losses = 0
    for h, b, c in product((3, 5, 7, 9, 11, 15), range(1, 4), range(2)):
        for offsets in product((-1, 1), repeat=b-1):
            for pattern in range(4):
                masks = []
                for i in range(b):
                    t = (h, h-1, h//2+1, h-(i % 2))[pattern]
                    masks.append([(i+2*j) % h for j in range(t)])
                losses += grid(h, masks, (1,)+offsets, c)
                count += 1
    assert 0 < losses < count
    print("exact cyclotomic grids, affine one-rank losses:", count, losses)


def angular():
    count = full = 0
    for h in range(4, 16):
        for mask in range(1, 1 << h, 2):  # rotation puts zero in the set
            m = mask.bit_count()
            if m <= 3:
                continue
            A = [j for j in range(h) if (mask >> j) & 1]
            D = {(a-b) % h for a in A for b in A}
            if 2*len(D) > 3*m+1:
                continue
            count += 1
            G = [j for j in D if all((x+j) % h in D for x in D)]
            if len(G) == len(D):
                continue
            full += 1
            assert m == 2*len(G) and len(D) == 3*len(G)
            assert all((a+g) % h in A for a in A for g in G)
    assert full > 0
    print("angular endpoint controls, two-coset exceptions:", count, full)


def budgets():
    count = 0
    for s in range(184, 1001):
        for r in range((2*s-1)//21+1):
            v = (4*s+21*r)//3 + 1  # worst admissible dimension
            assert v <= 2*s and s > 10*r
            assert 3*(2*s-v+7*r) < 2*s
            if s % 2 == 0:
                k = s//2
                assert 3*(3*k-v+7*r) < k
            assert (2*s-15)**2 > 225*2*(s+r)
            count += 1
    print("dimension-budget endpoints:", count)


if __name__ == "__main__":
    budgets()
    grids()
    angular()
