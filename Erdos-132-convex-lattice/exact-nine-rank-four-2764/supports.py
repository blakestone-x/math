"""Finite repeated-cell tests. Standard library only; no data files."""
from collections import Counter, defaultdict
from functools import lru_cache
from itertools import combinations


def span(rows):
    space = {0}
    for x in rows:
        space |= {x ^ y for y in space}
    return space


def f8_boards():
    def mul(a, b):
        z = 0
        while b:
            if b & 1:
                z ^= a
            a <<= 1
            if a & 8:
                a ^= 11
            b >>= 1
        return z
    Q = [mul(x & 7, x >> 3) for x in range(64)]
    base = (0, 1, 8)
    for k in (3, 4, 5):
        for R in combinations(range(2, 8), k-1):
            C = {0, 1, *R}
            if len(span(C)) < 8:
                continue
            # Hyperplanes containing the base.
            for a in range(1, 64):
                if a & 9:
                    continue
                def visit(B, choices):
                    if len(B) >= 6 and len(span(B)) == 32:
                        colors = tuple(Q[x ^ y] for x, y in combinations(B, 2))
                        if set(colors) == C:
                            yield B, colors
                    for i, x in enumerate(choices):
                        yield from visit(B + (x,), [y for y in choices[i+1:]
                                                   if Q[x ^ y] in C])

                candidates = [x for x in range(64) if (x & a).bit_count() % 2 == 0
                              and x not in base and all(Q[x ^ b] in C for b in base)]
                yield from visit(base, candidates)


def product(a, b):
    # Binary products in the slots 1 A B C AA AB AC BB BC CC.
    z = 0
    bit = 1
    for i in range(4):
        for j in range(i, 4):
            if (a >> i) & (b >> j) & 1:
                z ^= bit
            if i != j and (a >> j) & (b >> i) & 1:
                z ^= bit
            bit <<= 1
    return z


P = {product(i, j) for i in range(1, 16) for j in range(1, 16)}
D = [product(x & 15, x >> 4) for x in range(256)]


@lru_cache(maxsize=32768)
def extend(T, v):
    if v in T:
        return T
    if any(x ^ v in P for x in T):
        return None
    return T | {x ^ v for x in T}


def four_boards(c):
    C = {0, 1, 2, 4, 8, c}
    base = (0, 1, 16)
    # Candidate cell and the relation imposing its color to the origin.
    pos = sorted((x, D[x] ^ z) for x in range(256) if x not in base for z in C
                 if (z ^ (x & 15)) in C and (z ^ (x >> 4)) in C
                 and (D[x] ^ z) not in P)
    rel = [{p ^ z for z in C if (p ^ z) not in P} for p in D]

    def extend_set(T, R):
        if not T.isdisjoint(R):
            # A different reduction of the same product is impossible.
            return (T,)
        return tuple(U for r in R if (U := extend(T, r)) is not None)

    def attach(T, B, x, equation):
        A = extend(T, equation)
        if A is None:
            return ()
        possible = (A,)
        for b in B:
            R = rel[x ^ b]
            possible = tuple(U for S in possible for U in extend_set(S, R))
            if not possible:
                break
        return possible

    def visit(T, B, choices):
        sites = base + B
        colors = tuple(next(z for z in C if (z ^ D[x ^ y]) in T)
                       for x, y in combinations(sites, 2))
        if set(colors) == C:
            yield sites, colors
        feasible = [(x, eq, ext) for x, eq in choices
                    if (ext := attach(T, B, x, eq))]
        for i, (x, eq, ext) in enumerate(feasible):
            rest = [(y, r) for y, r, _ in feasible[i+1:] if x != y and rel[x ^ y]]
            for U in ext:
                yield from visit(U, B + (x,), rest)

    yield from visit(frozenset({0}), (), pos)


def bipartite(V, G, colors):
    part = {}
    for start in V:
        if start in part:
            continue
        part[start] = 0
        todo = [start]
        while todo:
            x = todo.pop()
            for y in V:
                if G[x][y] not in colors:
                    continue
                if y not in part:
                    part[y] = 1 - part[x]
                    todo.append(y)
                elif part[y] == part[x]:
                    return False
    return True


def single_block(V, E):
    a, b = E[0]
    X = {x for x in V if (min(x, b), max(x, b)) in E}
    Y = {y for y in V if (min(y, a), max(y, a)) in E}
    return X.isdisjoint(Y) and set(E) == {
        (min(x, y), max(x, y)) for x in X for y in Y}


def cover(V, G):
    eligible = []
    full = (1 << len(V)) - 1
    for mask in range(full, 0, -1):
        if any(mask & y == mask for y in eligible):
            continue
        support = [i for i in V if (mask >> i) & 1]
        if len({G[i][j] for i, j in combinations(support, 2)} - {0}) <= 2:
            eligible.append(mask)
    states = {(0, 0)}
    for depth in range(1, 6):
        states = {(a | x, b | (a & x)) for a, b in states for x in eligible}
        if (full, full) in states:
            return depth
    raise AssertionError(("no double cover", G))


def test(B, colors, f8):
    V = range(len(B))
    G = [[-1]*len(B) for _ in V]
    E = defaultdict(list)
    for (i, j), c in zip(combinations(V, 2), colors, strict=True):
        G[i][j] = G[j][i] = c
        if c:
            E[c].append((i, j))
    low = {}
    for c, edges in E.items():
        A = {B[i] ^ B[j] for i, j in edges}
        low[c] = 2 if len(A) <= 2 or (len(A) == 3 and len(span(A)) == 4) else 1
    if sum(low.values()) > 8:
        return "budget"
    for a, b in combinations(E, 2):
        if low[a] + low[b] >= 3 and bipartite(V, G, {a, b}):
            return "pair"
    for triple in combinations(E, 3):
        if bipartite(V, G, triple):
            return "triple"
    if any(single_block(V, edges) for edges in E.values()):
        return "one block"

    rare = set()
    high = {}
    for c, edges in E.items():
        degree = Counter(i for ij in edges for i in ij)
        high[c] = {i for i in V if degree[i] >= 2}
        a = sum(i in high[c] and j in high[c] for i, j in edges)
        if a <= len(high[c]) or a + 8*(len(edges)-a) <= 21:
            rare.add(c)
    if len(E) + len(rare) - 1 > 8:
        return "rare budget"
    assert len(E) in (4, 5)
    if len(E) == 4:
        assert len(rare) == 4
        return "cover " + str(cover(V, G))

    # Five root colors. The deep class has at least two labels here.
    assert f8 or len(B) <= 8
    if len(rare) >= 3:
        return "five rare test"
    for exceptional in E:
        forced = set().union(*(high[c] for c in E if c != exceptional))
        assert len(forced) == len(B)
    return "five singleton test"


def run(name, boards, f8=False):
    counts = Counter()
    for B, colors in boards:
        counts[test(B, colors, f8)] += 1
    print(name, sum(counts.values()), sorted(counts.items()), flush=True)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    assert len(P) == 120
    for c in (0, 3, 6, 7, 14, 15):
        run("W4-" + str(c), four_boards(c))
    run("W3-H5", f8_boards(), True)
