"""Finite reduction in the dyadic rank-three obstruction; no external data."""
from collections import Counter, defaultdict
from itertools import combinations


def span(rows):
    space = {0}
    for x in rows:
        space |= {x ^ y for y in space}
    return space


def prod(a, b):
    # Multiply formal binary linear combinations of 1,A,B.
    # Product slots, in order: 1,A,B,A^2,AB,B^2.
    table = ((1, 2, 4), (2, 8, 16), (4, 16, 32))
    value = 0
    for i in range(3):
        for j in range(3):
            if (a >> i) & (b >> j) & 1:
                value ^= table[i][j]
    return value


def extend(space, universe):
    for x in universe:
        if x not in space:
            yield space | {x ^ y for y in space}


def kernels():
    forbidden = {prod(i, j) for i in range(1, 8) for j in range(1, 8)}
    print("forbidden nonzero products", len(forbidden))
    levels = [{frozenset({0})}]
    for _ in range(3):
        levels.append({T for S in levels[-1] for T in extend(S, range(64))
                       if T.isdisjoint(forbidden)})
    print("kernels by dimension", [len(layer) for layer in levels])
    return set.union(*levels)


base = frozenset({0, 1, 8, 9})


def spaces(T):
    red = {x ^ t: x for x in range(8) for t in T}
    assert len(red) == 8 * len(T)
    q = {u: red.get(prod(u & 7, u >> 3)) for u in range(64)}
    legal = {u for u in q if q[u] is not None}
    assert base <= legal
    layer = {base}
    for d in (2, 3, 4):
        for U in layer:
            yield d, U, q
        if d < 4:
            layer = {V for U in layer for V in extend(U, legal) if V <= legal}


def small_board(T, U):
    # The binary subboard, or both coordinates in the same F4.
    if U == base:
        return True
    for z in range(2, 8):
        if prod(z, z) ^ z ^ 1 in T:
            low = {0, 1, z, z ^ 1}
            if all((u & 7) in low and (u >> 3) in low for u in U):
                return True
    return False


def word(U, q):
    def ordered(P):
        if len(P) == len(U):
            names = {0: 0}
            yield tuple(names.setdefault(q[x], len(names)) for x in P)
        else:
            for u in U:
                if u not in P:
                    yield from ordered(P + [u ^ x for x in P])
    return min(ordered([0, 1, 8, 9]))


def words():
    all_spaces, transferred = Counter(), Counter()
    result = set()
    for T in kernels():
        for d, U, q in spaces(T):
            all_spaces[d] += 1
            if small_board(T, U):
                transferred[d] += 1
            else:
                result.add(word(U, q))
    print("kernel-space pairs by dimension", sorted(all_spaces.items()))
    print("transferred pairs by dimension", sorted(transferred.items()))
    print("remaining words by order", sorted(Counter(map(len, result)).items()))
    return result


def supports(Q):
    for mask in range(1 << (len(Q) - 3)):
        B = (0, 1, 2) + tuple(i for i in range(3, len(Q))
                              if (mask >> (i-3)) & 1)
        if len(span(B)) == len(Q):
            yield B


def directions(B, Q):
    D = defaultdict(set)
    for i, j in combinations(B, 2):
        color = Q[i ^ j]
        if color:
            D[color].add(i ^ j)
    return D


def lower_bound(A):
    if len(A) <= 2 or len(A) == 3 and len(span(A)) == 4:
        return 2
    return 1


def bipartite(B, A):
    side = {}
    for p in B:
        if p in side:
            continue
        side[p] = 0
        stack = [p]
        while stack:
            x = stack.pop()
            for d in A:
                y = x ^ d
                if y not in B:
                    continue
                if y not in side:
                    side[y] = 1 - side[x]
                    stack.append(y)
                elif side[y] == side[x]:
                    return False
    return True


def bipartite_cut(B, D, low):
    for size in (2, 3):
        for I in combinations(D, size):
            if sum(low[c] for c in I) >= 3:
                if bipartite(B, set.union(*(D[c] for c in I))):
                    return True
    return False


def one_complete_bipartite(B, E):
    a, b = E[0]
    X = {x for x in B if (min(x, b), max(x, b)) in E}
    Y = {y for y in B if (min(y, a), max(y, a)) in E}
    return X.isdisjoint(Y) and set(E) == {
        (min(x, y), max(x, y)) for x in X for y in Y}


def one_label_check(E, exceptions):
    deg = Counter(x for edge in E for x in edge)
    n_high = sum(deg[x] >= 2 for x in deg)
    count = Counter((deg[x] >= 2) + (deg[y] >= 2) for x, y in E)
    e, l, m = count[2], count[1], count[0]
    if e > n_high:
        exceptions[e, l, m] += 1
        assert e + 8*(l+m) <= 21


def double_cover(B, Q, ncolors):
    t = len(B)
    eligible = []
    for mask in range(1, 1 << t):
        subset = [B[i] for i in range(t) if (mask >> i) & 1]
        if len(directions(subset, Q)) <= ncolors - 2:
            eligible.append(mask)
    # Inclusion-maximal masks suffice.
    masks = [x for x in eligible if not any(x != y and x | y == y
                                           for y in eligible)]
    full = (1 << t) - 1
    states = {(0, 0)}
    for k in range(1, 6):
        states = {(a | m, b | (a & m)) for a, b in states for m in masks}
        if (full, full) in states:
            return k
    raise AssertionError((B, Q, masks))


def main():
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    raw = budget = cuts = terminal = 0
    sizes, exceptions, covers = Counter(), Counter(), Counter()
    for Q in sorted(words()):
        for B in supports(Q):
            raw += 1
            D = directions(B, Q)
            assert len(D) >= 2
            low = {c: lower_bound(D[c]) for c in D}
            if sum(low.values()) > 8:
                continue
            budget += 1
            if bipartite_cut(B, D, low):
                continue
            cuts += 1
            E = {c: [(i, j) for i, j in combinations(B, 2) if Q[i ^ j] == c]
                 for c in D}
            if any(one_complete_bipartite(B, edges) for edges in E.values()):
                continue
            terminal += 1
            assert len(D) >= 3
            sizes[len(B), len(D)] += 1
            for edges in E.values():
                one_label_check(edges, exceptions)
            covers[double_cover(B, Q, len(D))] += 1
    print("spanning supports, after budget, cuts, one block",
          raw, budget, cuts, terminal)
    print("terminal (cells, colors)", sorted(sizes.items()))
    print("one-label exceptions (internal, pendant, isolated)", sorted(exceptions.items()))
    print("double-cover sizes", sorted(covers.items()))


if __name__ == "__main__":
    main()
