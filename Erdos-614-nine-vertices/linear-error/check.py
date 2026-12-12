"""Independent finite diagnostics, Python 3.10+, no third-party imports."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, combinations_with_replacement
from math import comb


def incidence(points, columns):
    g = [set() for _ in range(points+len(columns))]
    for y, col in enumerate(columns, points):
        for x in col:
            g[x].add(y)
            g[y].add(x)
    return g


def square_free_columns(k, n):
    """Sorted columns, large before small. No pair of rows can recur."""
    cols = [s for r in range(k, 1, -1)
            for s in map(frozenset, combinations(range(k), r))]
    small = [frozenset()] + [frozenset({x}) for x in range(k)]

    def visit(chosen, start):
        remaining = n-len(chosen)
        for tail in combinations_with_replacement(small, remaining):
            yield chosen+tail
        if remaining:
            for i in range(start, len(cols)):
                c = cols[i]
                if all(len(c & d) <= 1 for d in chosen):
                    yield from visit(chosen+(c,), i+1)
    return visit((), 0)


def forbidden(g):
    """Directly test nine-sets of minimum degree two, without using the theta."""
    for s in combinations([v for v, row in enumerate(g) if len(row) >= 2], 9):
        vs = set(s)
        if all(len(g[v] & vs) >= 2 for v in s):
            return True
    return False


def census(k, g):
    """Count by actual paths. Separately construct cycles via point triples."""
    paths = Counter((x, y) for x in range(k) for a in g[x]
                    for b in g[a]-{x} for y in g[b]-{a})
    assert all(y not in g[x] for x, y in paths)
    # Each point triple determines at most one six-cycle, since codegrees <= 1.
    cycles = []
    for a, b, c in combinations(range(k), 3):
        lines = [g[u] & g[v] for u, v in ((a, b), (b, c), (c, a))]
        assert all(len(x) <= 1 for x in lines)
        if all(lines) and len(set.union(*lines)) == 3:
            x, y, z = (next(iter(s)) for s in lines)
            cycles.append((a, x, b, y, c, z))
    # Count cycle visits to wedges and check the unique common extension.
    wedges = defaultdict(list)
    groups = defaultdict(set)
    single = 0
    for index, cycle in enumerate(cycles):
        anchors = [(cycle[i], cycle[(i+3) % 6]) for i in (0, 2, 4)
                   if paths[cycle[i], cycle[(i+3) % 6]] >= 3]
        assert len(anchors) <= 1
        key = anchors[0] if anchors else index
        single += int(not anchors)
        for i in range(6):
            v = cycle[i]
            a, b = cycle[i-1], cycle[(i+1) % 6]
            wedge = (min(a, b), v, max(a, b))
            wedges[wedge].append({(a, cycle[i-2]), (b, cycle[(i+2) % 6])})
            groups[key].add(wedge)
    for extensions in wedges.values():
        if len(extensions) > 1:
            assert len(set.intersection(*extensions)) == 1
    books = [m for m in paths.values() if m >= 3]
    assert len(cycles) == single + sum(comb(m, 2) for m in books)
    assert len(wedges) == sum(map(len, groups.values()))
    W = sum(comb(len(s), 2) for s in g)
    labels = Counter({1: W-len(wedges)})
    for key, members in groups.items():
        m = 2 if isinstance(key, int) else paths[key]
        assert len(members) == m*(m+1)
        labels[m] += len(members)
    loss = sum(paths.values())-len(paths)
    assert loss == sum(m*m-1 for m in books)+3*single
    assert loss == W-sum(Fraction(n, m) for m, n in labels.items())
    for r in range(2, max(labels)+1):
        left = sum(n*max(m-r, 0) for m, n in labels.items())
        right = 4*sum(comb(len(s), 2)*max(len(s)-r, 0) for s in g)
        assert left <= right
    return len(cycles), len(books), max(labels), loss


def small():
    totals = Counter()
    for cols in square_free_columns(5, 6):
        g = incidence(5, cols)
        totals["cases"] += 1
        if forbidden(g):
            totals["rejected"] += 1
            continue
        cycles, books, m, loss = census(5, g)
        totals["accepted"] += 1
        totals["cycles"] += cycles
        totals["books"] += books
        totals["loss"] += loss
        totals["max_m"] = max(totals["max_m"], m)
    assert totals["cases"] == 67941 and totals["rejected"] > 0
    print("5+6 square-free representatives:", dict(sorted(totals.items())))
    # Theta(2,4,4) deliberately fails the window condition and the wedge test.
    theta = incidence(4, [{0, 1}, {0, 2}, {2, 1}, {0, 3}, {3, 1}])
    assert forbidden(theta)
    try:
        census(4, theta)
    except AssertionError:
        pass
    else:
        raise AssertionError("theta negative control accepted")
    print("theta(2,4,4) failed both tests as expected")
    for m in range(3, 33):
        graph = incidence(m+1, [set(range(1, m+1))]+[{0, i} for i in range(1, m+1)])
        assert census(m+1, graph) == (comb(m, 2), 1, m, m*m-1)
    print("individual books of sizes 3 through 32 passed")


def multiply(a, b):
    return [[sum(u*v for u, v in zip(row, col)) for col in zip(*b)] for row in a]


def low_order_equality(twist):
    """An exact q=2 case of the final matrix equation and a one-twist control."""
    q = 2
    M = q**3+q+2
    A = [[0]*M for _ in range(M)]
    for x in range(M):
        i, j = divmod(x, 2)
        for step, flip in [(1, 0), (-1, 1)]:
            t = i+step
            bit = j ^ flip ^ (twist * int(t not in range(6)))
            A[x][2*(t % 6)+bit] = 1
    At = list(zip(*A))
    F = multiply(At, A)
    for i in range(M):
        F[i][i] -= q
    FA = multiply(F, A)
    assert all(A[x][y] == At[x ^ 1][y] for x in range(M) for y in range(M))
    errors = 0
    for x in range(M):
        for y in range(M):
            lhs = (int(x == y)+int((x ^ 1) == y)+F[x][y]+F[x ^ 1][y]
                   +(2-q)*A[x][y]+At[x][y]+FA[x][y])
            errors += int(lhs != 1)
    graph = incidence(M, [{x for x in range(M) if A[x][y] or x == y} for y in range(M)])
    if not twist:
        assert not errors
        assert census(M, graph) == (12, 0, 2, 36)
    else:
        assert errors > 0
    print(f"q=2 identity, twist={twist}: {errors} unequal entries")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    small()
    low_order_equality(0)
    low_order_equality(1)
