#!/usr/bin/env python3
"""Finite checks of the tridiagonal formula and Narayana immanants, Python 3.9+.

Independent of quantum matrix formulas. Work over integers throughout.
All permutations map row slots to column slots and are zero-based.
"""

from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations_with_replacement, permutations, product
from math import comb


def check(condition, *details):
    if not condition:
        raise ArithmeticError(details)


def length(w):
    return sum(a > b for j, b in enumerate(w) for a in w[:j])


def swap(w, i):
    return w[:i] + (w[i+1], w[i]) + w[i+2:]


def kl_basis(k):
    """Columns C'_w(1) by triangular Hecke multiplication.

    H_u H_s = H_us + [us<u](v^-1-v)H_u.  Thus H_u (H_s+v)
    has two summands with no negative sign.  Remove constant terms
    at lower indices by subtracting previously computed basis vectors.
    """
    e = tuple(range(k))
    cols = {e: {(e, 0): 1}}
    for w in sorted(permutations(e), key=length)[1:]:
        i = next(j for j in range(k-1) if w[j] > w[j+1])
        out = Counter()
        for (u, deg), coeff in cols[swap(w, i)].items():
            out[swap(u, i), deg] += coeff
            out[u, deg + (1 if u[i] < u[i+1] else -1)] += coeff
        for (u, deg), c in list(out.items()):
            if deg == 0 and u != w:
                for term, m in cols[u].items():
                    out[term] -= c*m
        check(out[w, 0] == 1 and all(c >= 0 and d >= 0 and
              (d or u == w or not c) for (u, d), c in out.items()), w)
        cols[w] = +out
    basis = {}
    for w, col in cols.items():
        basis[w] = Counter()
        for (u, _), c in col.items():
            basis[w][u] += c
    check(all(c == 1 for c in basis[e[::-1]].values())
          and len(basis[e[::-1]]) == len(basis), "longest element")
    if k >= 4:
        check(basis[(2, 3, 0, 1)+e[4:]][e] == 2, "singular KL example")
    return basis


@lru_cache(None)
def determinant(indices):
    """Polynomial as a map from sorted tuples of generic entries to Z."""
    p = Counter()
    for perm in permutations(indices):
        if all(abs(a-b) <= 1 for a, b in zip(indices, perm)):
            p[tuple(zip(indices, perm))] += (-1)**length(perm)
    return p


def factorization(monomial):
    diag = Counter(i for i, j in monomial if i == j)
    p = {tuple(edge for edge in monomial if edge[0] != edge[1]): 1}
    for h in range(1, max(diag.values(), default=0)+1):
        indices = tuple(sorted(i for i in diag if diag[i] >= h))
        q = Counter()
        for a, b in product(p, determinant(indices)):
            q[tuple(sorted(a+b))] += p[a]*determinant(indices)[b]
        p = q
    return p


def generic_test(n, k, basis):
    """Expand (5) in KL columns and compare to EVERY permutation word."""
    words = list(combinations_with_replacement(range(n), k))
    terms = 0
    for I, J in product(words, repeat=2):
        direct = {}
        longest = {}
        for w in basis:  # sorted by Coxeter length
            edges = tuple(sorted((a, J[b]) for a, b in zip(I, w)))
            if all(abs(i-j) <= 1 for i, j in edges):
                direct[w] = edges
                longest[edges] = w
        expanded = defaultdict(Counter)
        for edges, w in longest.items():
            p = factorization(edges)
            for u, mult in basis[w].items():
                for m, c in p.items():
                    expanded[u][m] += mult*c
        for w in set(direct) | set(expanded):
            actual = {a: b for a, b in expanded[w].items() if b}
            expected = {direct[w]: 1} if w in direct else {}
            check(actual == expected, I, J, w, actual, expected)
        terms += len(longest)
    print(f"k={k}  generic {n}x{n}  list pairs={len(words)**2}"
          f"  permutations checked={len(words)**2*len(basis)}"
          f"  in-band cosets={terms}")


def partitions(n, cap):
    if n == 0:
        yield ()
    for j in range(min(n, cap), 0, -1):
        for tail in partitions(n-j, j):
            yield (j,) + tail


def cycles(w):
    seen = set()
    lengths = []
    for i in range(len(w)):
        if i not in seen:
            old = len(seen)
            while i not in seen:
                seen.add(i)
                i = w[i]
            lengths.append(len(seen)-old)
    return tuple(sorted(lengths))


@lru_cache(None)
def induced(sizes, cyc):
    """Fixed ordered set partitions of shape sizes under cycle type cyc."""
    if min(sizes) < 0:
        return 0
    if not cyc:
        return int(not any(sizes))
    return sum(induced(sizes[:i] + (x-cyc[-1],) + sizes[i+1:], cyc[:-1])
               for i, x in enumerate(sizes) if x >= cyc[-1])


@lru_cache(None)
def character(shape, cyc):
    """Jacobi-Trudi expansion in induced trivial characters."""
    return sum((-1)**length(w)*induced(
        tuple(x-i+w[i] for i, x in enumerate(shape)), cyc)
        for w in permutations(range(len(shape))))


def multiply(a, b):
    c = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def add_scaled(a, b, m):
    for i, x in enumerate(b):
        a[i] += m*x


def hankel_test(I, J, basis):
    """Two tests from binomial squares alone, with no tridiagonal input."""
    k = len(I)
    size = 1+sum(I)+sum(J)
    direct = {}
    for w in basis:
        p = [1]
        for i, j in zip(I, w):
            n = i+J[j]
            p = multiply(p, [comb(n, r)**2 for r in range(n+1)])
        direct[w] = p
    # Independent triangular extraction of the KL coordinates.
    residual = {w: p[:] for w, p in direct.items()}
    for w in reversed(basis):
        check(min(residual[w]) >= 0, I, J, w, residual[w])
        for u, m in basis[w].items():
            if u != w:
                add_scaled(residual[u], residual[w], -m)
    det = [0]*size
    for w, p in direct.items():
        add_scaled(det, p, (-1)**length(w))
    check(det == residual[tuple(range(k))], "determinant")
    # Evaluate irreducible characters independently of the KL coordinates.
    shapes = list(partitions(k, k))
    for lam in shapes:
        degree = character(lam, (1,)*k)
        difference = [-degree*x for x in det]
        for w, p in direct.items():
            add_scaled(difference, p, character(lam, cycles(w)))
        check(degree > 0 and min(difference) >= 0, I, J, lam, difference)
    print(f"  Hankel {I} x {J}  shapes={len(shapes)}  KL and dominance OK")


def main():
    for k in range(1, 7):
        basis = kl_basis(k)
        generic_test(4 if k < 6 else 3, k, basis)
        hankel_test(tuple(range(k)), tuple(range(k)), basis)
        hankel_test(tuple(2*i for i in range(k)),
                    tuple(1+i+i//2 for i in range(k)), basis)
        hankel_test(tuple(i//2 for i in range(k)),
                    tuple(i//3 for i in range(k)), basis)
    print("All finite checks passed.")


if __name__ == "__main__":
    main()
