"""Rational tests for the conductance-budget and reciprocal-dual identities.

All cyclic order and pairing descriptions through four edges. Larger maps
are sampled with a deterministic seed. The list contains isomorphic copies.
Positive edge weights are rational, and loops use two incidences.
Python 3.10+ standard library. Run with assertions enabled.
"""
from collections import Counter
from fractions import Fraction as F
from random import Random

from check import det2, solve


def partitions(n, minimum=1):
    if n == 0:
        yield ()
    for a in range(minimum, n+1):
        for tail in partitions(n-a, a):
            yield (a,)+tail


def pairings(items):
    if not items:
        yield ()
        return
    for j in range(1, len(items)):
        for tail in pairings(items[1:j]+items[j+1:]):
            yield ((items[0], items[j]),)+tail


def ribbon(degrees, pairs):
    """Cyclic orders define an orientable map. Keep genus one."""
    n = len(degrees)
    vertex, turn, rev = [], [], {}
    for i, d in enumerate(degrees):
        a = len(vertex)
        vertex += [i]*d
        turn += [a+(j+1) % d for j in range(d)]
    for i, j in pairs:
        rev[i] = j
        rev[j] = i
    face = {}
    sizes = []
    for i in range(len(turn)):
        if i in face:
            continue
        t, length = i, 0
        while t not in face:
            face[t] = len(sizes)
            t, length = turn[rev[t]], length+1
        assert t == i
        sizes.append(length)
    if n - len(pairs) + len(sizes) != 0:
        return
    primal = [(vertex[i], vertex[j]) for i, j in pairs]
    dual = [(face[i], face[j]) for i, j in pairs]
    tp = forest(n, primal, set())
    if len(tp) != n-1:
        return
    td = forest(len(sizes), dual, tp)
    rest = sorted(set(range(len(pairs)))-tp-td)
    assert len(td) == len(sizes)-1 and len(rest) == 2
    return primal, dual, tp, td, rest, sizes


def forest(n, edge_list, banned):
    labels = list(range(n))
    tree = set()
    for e, (x, y) in enumerate(edge_list):
        if e not in banned and labels[x] != labels[y]:
            a, b = labels[x], labels[y]
            labels = [a if z == b else z for z in labels]
            tree.add(e)
    return tree


def periods(edges, unknown, rest):
    """Tree-cotree integral basis via closedness on the opposite map."""
    n = len(unknown)+1
    z = [[F(0), F(0)] for _ in edges]
    for i, e in enumerate(rest):
        z[e][i] = F(1)
    balance = [[F(0), F(0)] for _ in range(n)]
    for e, (u, v) in enumerate(edges):
        for i in range(2):
            balance[u][i] -= z[e][i]
            balance[v][i] += z[e][i]
    columns = sorted(unknown)
    a = [[int(edges[e][0] == u)-int(edges[e][1] == u)
          for e in columns] for u in range(1, n)]
    for j, row in enumerate(solve(a, balance[1:])):
        assert all(t.denominator == 1 for t in row)
        z[columns[j]] = row
    for u in range(n):
        for i in range(2):
            assert sum((int(x == u)-int(y == u))*z[e][i]
                       for e, (x, y) in enumerate(edges)) == 0
    return z


def effective(edges, shifts, weights):
    n = max(max(e) for e in edges)+1
    a = [[F(0)]*n for _ in range(n)]
    rhs = [[F(0), F(0)] for _ in range(n)]
    budget = [F(0)]*n
    for (x, y), z, c in zip(edges, shifts, weights):
        a[x][x] += c
        a[y][y] += c
        a[x][y] -= c
        a[y][x] -= c
        budget[x] += c
        budget[y] += c
        for j in range(2):
            rhs[x][j] += c*z[j]
            rhs[y][j] -= c*z[j]
    h = [[F(0)]*2]+solve([row[1:] for row in a[1:]], rhs[1:])
    disp = [[z[i]+h[y][i]-h[x][i] for i in range(2)]
            for (x, y), z in zip(edges, shifts)]
    k = [[sum(c*r[i]*r[j] for r, c in zip(disp, weights))
          for i in range(2)] for j in range(2)]
    assert det2(k) > 0
    return k, max(budget), disp


def compare(result, weights, stats):
    edges, dual, tp, td, rest, sizes = result
    x = periods(dual, td, rest)
    y = periods(edges, tp, rest)
    # This basis convention makes primal/dual periods pair to the identity.
    assert [[sum(a[i]*b[j] for a, b in zip(x, y)) for j in range(2)]
            for i in range(2)] == [[1, 0], [0, 1]]
    k, d, u = effective(edges, x, weights)
    star, ds, v = effective(dual, y, [1/c for c in weights])
    assert det2(k)*det2(star) == 1
    assert [[sum(k[i][r]*star[r][j] for r in range(2)) for j in range(2)]
            for i in range(2)] == [[1, 0], [0, 1]]
    assert 12*det2(k) <= d*d and 12*det2(star) <= ds*ds
    assert (star[0][0]+star[1][1])**2*d*d >= 48
    for i in range(2):
        for j in range(2):
            assert sum(a[i]*b[j] for a, b in zip(u, v)) == int(i == j)
    stats["weighted map pairs"] += 1
    stats["equalities on primal"] += int(12*det2(k) == d*d)
    stats["equalities on dual"] += int(12*det2(star) == ds*ds)
    stats["loop present"] += int(any(a == b for a, b in edges))
    stats["repeated unordered endpoints"] += int(len(set(tuple(sorted(e)) for e in edges)) < len(edges))
    stats["monogon present"] += int(1 in sizes)
    stats["digon present"] += int(2 in sizes)


def main():
    assert __debug__
    rng = Random(5201)
    stats = Counter()
    for m in range(2, 9):
        types = [row for row in partitions(2*m) if len(row) <= m-1]

        def draws():
            if m <= 4:
                for degrees in types:
                    for pairs in pairings(tuple(range(2*m))):
                        yield degrees, pairs
            else:
                for _ in range(370):
                    darts = list(range(2*m))
                    rng.shuffle(darts)
                    yield rng.choice(types), list(zip(darts[::2], darts[1::2]))

        count = 0
        for degrees, pairs in draws():
            result = ribbon(degrees, pairs)
            if not result:
                continue
            count += 1
            compare(result, [F(1)]*m, stats)
            compare(result, [F(rng.randint(1, 21), rng.randint(1, 15))
                             for _ in range(m)], stats)
        print("edges", m, "retained genus-one descriptions", count)
    assert min(stats.values()) > 0
    for name in sorted(stats):
        print(name, stats[name])
    print("PASS rational checks on finite maps only")


if __name__ == "__main__":
    main()
