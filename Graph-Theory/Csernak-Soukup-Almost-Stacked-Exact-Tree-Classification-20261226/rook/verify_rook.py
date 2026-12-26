#!/usr/bin/env python3
"""Construct and replay clearing sequences for the two grid theorems.

Run with Python 3.10 or later, without -O. No external dependencies.
Cells are triples (row, column, index inside block), indexed from zero.
For square rook graphs the third entry is always zero. Replay does not
use the path decomposition or the source accounting.
"""

from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, product
from random import Random

if not __debug__:
    raise RuntimeError("assertions must be enabled")

coverage = Counter()


def board(k, s):
    return list(product(range(k), range(k), range(s)))


def replay(kind, k, s, config, moves):
    state = config.copy()
    assert set(state) == set(board(k, s))
    n = k * k * s
    assert all(isinstance(v, int) and v >= 0 for v in state.values())
    assert sum(state.values()) == n + 1
    assert len(moves) == n
    for u, v in moves:
        assert u != v and state[u] >= 2
        i, j = k * u[0] + u[1], k * v[0] + v[1]
        if kind == "rook":
            assert s == 1 and (i // k == j // k or i % k == j % k)
        else:
            assert kind == "block" and s >= 2
            assert (i - j) % k == 0 or min(abs(i - j), k * k - abs(i - j)) < k
        state[u] -= 2
        state[v] += 1
    assert sum(state.values()) == 1 and max(state.values()) == 1


def edge(i, j, k):
    r, c = sorted((i, j))
    assert 0 <= r < k <= c < 2 * k
    return (r, c - k, 0)


def any_core(k, S):
    """Find a cycle in the original graph whenever any size suffices."""
    graph = {v: set() for v in range(2 * k)}
    for r, c, _ in S:
        graph[r].add(c + k)
        graph[c + k].add(r)
    for i, j in combinations(range(k), 2):
        common_cols = sorted(graph[i].intersection(graph[j]))
        if len(common_cols) >= 2:
            return [i, common_cols[0], j, common_cols[1]]
    while True:
        poor = [u for u in graph if len(graph[u]) < 2]
        if not poor:
            break
        for u in poor:
            for v in graph.pop(u):
                graph[v].remove(u)
    assert graph
    path = [min(graph)]
    while choices := graph[path[-1]] - set(path):
        path.append(min(choices))
    u = min(graph[path[-1]] - {path[-2]})
    return path[path.index(u) :]


def core(k, S, omitted=()):
    """Omit lines and reverse the degree-sum closure to build a cycle."""
    rows = list(range(k))
    cols = list(range(k, 2 * k))
    for i, j in omitted:
        rows.remove(i)
        cols.remove(j)
    assert len(rows) >= 2
    a = len(omitted)
    vertices = set(rows + cols)
    graph = {v: set() for v in vertices}
    missing = []
    for i, j in product(rows, cols):
        if edge(i, j, k) in S:
            graph[i].add(j)
            graph[j].add(i)
        else:
            missing.append((i, j))
    added = []
    while missing:
        delayed = []
        for i, j in missing:
            if len(graph[i]) + len(graph[j]) > k - a:
                graph[i].add(j)
                graph[j].add(i)
                added.append((i, j))
            else:
                delayed.append((i, j))
        if len(delayed) == len(missing):
            i, j = delayed[0]
            coverage["adaptive omissions"] += 1
            assert (
                sum(
                    edge(r, c, k) not in S
                    for r, c in product(rows, cols)
                    if r == i or c == j
                )
                >= k - a - 1
            )
            return core(k, S, omitted + ((i, j),))
        missing = delayed
    cycle = [v for pair in zip(rows, cols) for v in pair]
    for i, j in reversed(added):
        graph[i].remove(j)
        graph[j].remove(i)
        t = cycle.index(i)
        if j not in (cycle[t - 1], cycle[(t + 1) % len(cycle)]):
            continue
        coverage["reverse splice"] += 1
        cycle = cycle[t:] + cycle[:t]
        if cycle[-1] != j:
            cycle = cycle[:1] + cycle[:0:-1]
        assert cycle[0] == i and cycle[-1] == j
        q = next(
            q
            for q in range(0, len(cycle), 2)
            if cycle[q + 1] in graph[i] and cycle[q] in graph[j]
        )
        cycle = cycle[: q + 1] + cycle[:q:-1]
    assert set(cycle) == vertices and len(cycle) == len(vertices)
    assert all(cycle[t - 1] in graph[v] for t, v in enumerate(cycle))
    return cycle


def share(x, y):
    return x != y and (x[0] == y[0] or x[1] == y[1])


def common(k, s, u, v):
    if u[0] != v[0] and u[1] != v[1]:
        return (u[0], v[1], 0)
    if u[0] == v[0]:
        candidates = ((u[0], j, d) for j, d in product(range(k), range(s)))
    else:
        candidates = ((i, u[1], d) for i, d in product(range(k), range(s)))
    return next(w for w in candidates if w != u and w != v)


def route(k, s, pairs, x):
    """Return sources and, when needed, their meeting point."""
    for u in pairs:
        if share(x, u):
            return (u,), None
    if len(pairs) >= 2 and x in pairs:
        i = pairs.index(x)
        u, v = x, pairs[1 if i == 0 else 0]
        return (u, v), common(k, s, u, v)
    for d in (0, 1):
        seen = {}
        for u in pairs:
            if u[d] in seen:
                v = seen[u[d]]
                w = (u[0], x[1], 0) if d == 0 else (x[0], u[1], 0)
                assert share(u, w) and share(v, w) and share(x, w)
                return (u, v), w
            seen[u[d]] = u
    return None


def ordinary_path(k, S, cycle, pairs, end=None):
    """Order all ordinary cells, optionally ending beside an exceptional cell."""
    vertices = set(cycle)
    edges = [edge(cycle[i - 1], u, k) for i, u in enumerate(cycle)]
    extras = S - set(edges)
    insert = defaultdict(list)
    if end is not None:
        coverage["fixed endpoint"] += 1
        y = next(e for e in sorted(extras) if share(e, end))
        p = y[0] if y[0] in vertices else k + y[1]
        x = next(
            e
            for e in sorted(S)
            if e != y and p in (e[0], k + e[1]) and route(k, 1, pairs, e) is not None
        )
        extras.discard(y)
        extras.discard(x)
    for e in sorted(extras):
        insert[e[0] if e[0] in vertices else k + e[1]].append(e)
    if end is not None:
        t = cycle.index(p)
        if edges[t] == x:
            insert[p].insert(0, y)
        elif edges[(t + 1) % len(edges)] == x:
            insert[p].append(y)
        else:
            insert[p].extend((y, x))
    order = []
    for i, u in enumerate(cycle):
        order.append(edges[i])
        order.extend(insert[u])
    assert len(order) == len(S) and set(order) == S
    if end is None:
        x = next(e for e in order if route(k, 1, pairs, e) is not None)
    elif order[order.index(x) - 1] != y:
        order.reverse()
    t = order.index(x)
    order = order[t:] + order[:t]
    if end is not None:
        assert order[-1] == y
        order.append(end)
    return order


def line_cover(cells, side):
    """Use rows or columns, joining two paths when all lines are occupied."""
    if not cells:
        return []
    axis = int(len({e[0] for e in cells}) == len(cells))
    lines = defaultdict(list)
    for e in sorted(cells):
        lines[e[axis]].append(e)
    if len(lines) == side and len(cells) > side:
        seen = {}
        for x in sorted(cells):
            if x[1 - axis] in seen:
                y = seen[x[1 - axis]]
                a, b = lines.pop(x[axis]), lines.pop(y[axis])
                a.remove(x)
                b.remove(y)
                lines[x[axis]] = a + [x, y] + b
                break
            seen[x[1 - axis]] = x
        assert len(lines) == side - 1
    return sorted(lines.values(), key=len)


def orient(k, pairs, path):
    if route(k, 1, pairs, path[0]) is None:
        coverage["reversed path"] += 1
        path = path[::-1]
    assert route(k, 1, pairs, path[0]) is not None
    return path


def rook_paths(k, S, pairs):
    """Yield one sweep at a time. The caller updates pairs after each path."""
    P = len(pairs)
    if P >= 2 * k - 3:
        coverage["many pairs"] += 1
        paths = line_cover(S, k)
        assert len(paths) <= k - 1
        for path in paths:
            yield orient(k, pairs, path)
        return
    if P >= k - 1 and P - k + 4 > k - 2:
        coverage["any cycle"] += 1
        cycle = any_core(k, S)
    else:
        cycle = core(k, S)
    vertices = set(cycle)
    a = k - len(cycle) // 2
    assert len(cycle) >= 4 and len(cycle) == len(vertices)
    assert all(edge(cycle[i - 1], v, k) in S for i, v in enumerate(cycle))
    E = {e for e in S if e[0] not in vertices and k + e[1] not in vertices}
    ordinary = S - E
    if P <= k - 2:
        coverage["few pairs"] += 1
        assert not E and a <= 1 and P > a
        yield ordinary_path(k, ordinary, cycle, pairs)
        return

    b = P - k + 1
    assert a <= min(k - 2, b + 2)
    paths = line_cover(E, a)
    assert len(paths) <= a
    end = None
    if len(paths) <= b:
        coverage["plain exceptions"] += 1
        yield from paths
    elif len(paths[-1]) > 1:
        coverage["orient exceptions"] += 1
        assert len(paths) == b + 1
        yield from paths[:-1]
        yield orient(k, pairs, paths[-1])
    else:
        assert all(len({e[i] for e in E}) == len(E) for i in (0, 1))
        paths.sort(key=lambda path: any(share(path[0], y) for y in ordinary))
        yield from paths[:b]
        leftover = [path[0] for path in paths[b:]]
        assert all(any(share(x, y) for y in ordinary) for x in leftover)
        if len(leftover) == 2:
            coverage["two last singletons"] += 1
            x = next(e for e in leftover if route(k, 1, pairs, e) is not None)
            leftover.remove(x)
            yield [x]
        assert len(leftover) == 1
        x = leftover[0]
        if route(k, 1, pairs, x) is None:
            end = x
        else:
            yield [x]
    yield ordinary_path(k, ordinary, cycle, pairs, end)


def block_paths(k, S, pairs):
    blocks = defaultdict(list)
    for e in sorted(S):
        blocks[e[0] * k + e[1]].append(e)
    keys = sorted(blocks)
    cuts = [i for i, v in enumerate(keys) if (v - keys[i - 1] - 1) % (k * k) >= k - 1]
    if not cuts:
        coverage["block cycle"] += 1
        path = [e for i in keys for e in blocks[i]]
        source = pairs[0]
        j = source[0] * k + source[1]
        t = next(
            t for t, e in enumerate(path) if 0 < (e[0] * k + e[1] - j) % (k * k) < k
        )
        yield path[t:] + path[:t]
    else:
        coverage["block gap"] += 1
        cuts.append(cuts[0] + len(keys))
        for left, right in zip(cuts, cuts[1:]):
            yield [e for i in range(left, right) for e in blocks[keys[i % len(keys)]]]


def construct(kind, k, s, state):
    S = {e for e, v in state.items() if v % 2}
    pairs = [e for e, v in state.items() for _ in range(v // 2)]
    moves = []
    pending = S.copy()
    if S:
        paths = rook_paths(k, S, pairs) if kind == "rook" else block_paths(k, S, pairs)
        for path in paths:
            assert len(path) == len(set(path)) and set(path) <= pending
            pending.difference_update(path)
            x = path[0]
            if kind == "block" and any(
                0 < (x[0] * k + x[1] - u[0] * k - u[1]) % (k * k) < k for u in pairs
            ):
                u = next(
                    u
                    for u in pairs
                    if 0 < (x[0] * k + x[1] - u[0] * k - u[1]) % (k * k) < k
                )
                sources, w = (u,), None
            else:
                sources, w = route(k, s, pairs, x)
            for u in sources:
                pairs.remove(u)
            if w is not None:
                coverage["merge before sweep"] += 1
                moves.extend((u, w) for u in sources)
            moves.append((w if w is not None else sources[0], x))
            moves.extend(zip(path, path[1:]))
            pairs.append(path[-1])
    assert not pending and pairs
    while len(pairs) >= 2:
        u, v = pairs.pop(), pairs.pop()
        w = common(k, s, u, v)
        moves.extend(((u, w), (v, w)))
        pairs.append(w)
    u = pairs.pop()
    moves.append((u, common(k, s, u, u)))
    return moves


def test(kind, k, s, cells, missing, sources):
    config = {v: int(v not in missing) for v in cells}
    for p in sources:
        config[p] += 2
    moves = construct(kind, k, s, config)
    replay(kind, k, s, config, moves)
    coverage[f"{kind} configurations"] += 1
    coverage["legal moves"] += len(moves)


def exhaustive_small():
    cells = board(2, 2)
    for z in range(1, len(cells) + 1, 2):
        for missing in combinations(cells, z):
            for sources in combinations_with_replacement(cells, (z + 1) // 2):
                test("block", 2, 2, cells, set(missing), sources)
    # Number of weak compositions of 9 into 8 parts.
    assert coverage["block configurations"] == 11440
    cells = board(3, 1)
    for z in range(1, len(cells) + 1, 2):
        for missing in combinations(cells, z):
            for sources in combinations_with_replacement(cells, (z + 1) // 2):
                test("rook", 3, 1, cells, set(missing), sources)
    assert coverage["rook configurations"] == 43758


def random_tests():
    rng = Random(60311)
    for kind, k, s in [
        ("rook", k, 1) for k in (3, 4, 5, 6, 7, 8, 9, 10, 13, 29, 30, 37, 54)
    ] + [("block", k, s) for k in (2, 3, 5, 8) for s in (2, 3, 5)]:
        cells = board(k, s)
        n = len(cells)
        zs = {
            1,
            3,
            5,
            n - 1,
            n,
            n // 2,
            *range(k - 3, k + 3),
            *range(2 * k - 7, 2 * k + 12),
            *range(4 * k - 9, 4 * k + 4),
        }
        for z in sorted(zs):
            if z > n or z % 2 == 0 or z < 1:
                continue
            count = (z + 1) // 2
            shuffled_rows = rng.sample(range(k), k)
            shuffled_cols = rng.sample(range(k), k)
            permutation = [
                (shuffled_rows[i % k], shuffled_cols[i % k], 0) for i in range(count)
            ]
            for missing in (set(cells[:z]), set(rng.sample(cells, z))):
                for sources in (
                    [rng.choice(cells)] * count,
                    rng.choices(cells, k=count),
                    permutation,
                ):
                    test(kind, k, s, cells, missing, sources)


def targeted():
    for k in (3, 4):
        cells = board(k, 1)
        diag = [(i, i, 0) for i in range(k - 1)]
        keep = {(r, c, 0) for r in range(2) for c in range(2)}
        keep.update((r, r, 0) for r in range(2, k))
        keep.add((2, 0, 0))
        if k == 4:
            keep.update({(3, 0, 0), (0, 2, 0), (0, 3, 0), (1, 2, 0)})
        test("rook", k, 1, cells, set(cells) - keep, diag)


if __name__ == "__main__":
    exhaustive_small()
    random_tests()
    targeted()
    for key in (
        "reverse splice",
        "fixed endpoint",
        "two last singletons",
        "many pairs",
        "few pairs",
        "block cycle",
        "block gap",
        "merge before sweep",
        "adaptive omissions",
        "any cycle",
    ):
        assert coverage[key], key
    print("All constructions replayed successfully.")
    print("Included all 11440 block configurations of size 9 for k=2, s=2.")
    print("Included all 43758 rook configurations of size 10 for k=3.")
    for key, value in sorted(coverage.items()):
        print(f"{key:26} {value:9d}")
