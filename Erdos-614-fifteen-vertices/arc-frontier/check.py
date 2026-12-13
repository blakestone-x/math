"""Finite tests for the arc identity, chart attachments and word pooling.

No finite quotient from Otto's existence theorem is computed. In a finite
subtree there are exposed cycles, so the full tournament assertion applies
only to internal nodes. Standard library, Python 3.10+, assertions enabled.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, count
from math import comb


def canon(path):
    return min(path, path[::-1])


def pair(x, y):
    return (x, y) if x < y else (y, x)


def cycle_key(path):
    return frozenset(pair(a, b) for a, b in zip(path, path[1:] + path[:1]))


def template(m, mask, depth, root):
    """Build the ball of the given radius in the incidence tree."""
    fresh = count()
    links = [(j, i) if (mask >> k) & 1 else (i, j)
             for k, (i, j) in enumerate(combinations(range(m), 2))]
    charts = []
    adj, side = defaultdict(set), {}
    link_count = Counter()
    expected = Counter()

    def visit(kind, incoming, fixed, level):
        x, y = (next(fresh), next(fresh)) if incoming is None else (
            fixed[incoming[0]][0], fixed[incoming[0]][-1])
        rows = tuple(fixed[i] if i in fixed else
                     (x, *(next(fresh) for _ in range(4)), y) for i in range(m))
        assert len(set().union(*map(set, rows))) == 4 * m + 2
        charts.append(rows)
        for row in rows:
            for k, a in enumerate(row):
                col = (kind + k) % 2
                assert side.setdefault(a, col) == col
            for a, b in zip(row, row[1:]):
                adj[a].add(b)
                adj[b].add(a)
        for i, j in links:
            a, b = rows[i], rows[j]
            key = cycle_key(a + b[-2:0:-1])
            expected[key] += 1
            if (i, j) == incoming or level == depth:
                continue
            if kind == 0:
                first = (b[3], b[4], b[5], a[4], a[3], a[2])
                second = (b[3], b[2], b[1], b[0], a[1], a[2])
            else:
                first = (b[3], b[4], a[5], a[4], a[3], a[2])
                second = (b[3], b[2], b[1], a[0], a[1], a[2])
            assert cycle_key(first + second[-2:0:-1]) == key
            link_count[key] += 1
            visit(1 - kind, (i, j), {i: first, j: second}, level + 1)

    visit(root, None, {}, 0)
    assert all(expected[k] == 1 + link_count[k] <= 2 for k in expected)
    return adj, charts, links, expected


def direct_scan(adj):
    """All paths, without knowledge of the chart labels."""
    groups = {}
    cycles = {}
    total4 = 0
    for x in adj:
        seen = {x}
        paths = [(x,)]
        for _ in range(4):
            paths = [p + (z,) for p in paths for z in adj[p[-1]] if z not in p]
            for p in paths:
                # A first collision in the radius-four ball gives a short cycle.
                assert p[-1] not in seen
                seen.add(p[-1])
        total4 += len(paths)
        ends = defaultdict(list)
        for p in paths:
            for z in adj[p[-1]]:
                if x < z and z not in p:
                    assert z not in seen
                    ends[z].append(p + (z,))
        for y, rows in ends.items():
            if len(rows) < 2:
                continue
            groups[x, y] = set(rows)
            for a, b in combinations(rows, 2):
                cyc = a + b[-2:0:-1]
                assert len(set(cyc)) == 10
                cycles[cycle_key(cyc)] = cyc
    return groups, cycles, total4


def inspect_graph(m, mask, depth, root):
    adj, charts, links, expected = template(m, mask, depth, root)
    groups, cycles, total4 = direct_scan(adj)
    assert set(cycles) == set(expected)
    heavy = {p: a for p, a in groups.items() if len(a) > 2}
    assert len(heavy) == len(charts)
    for rows in charts:
        x, y = rows[0][0], rows[0][-1]
        assert heavy[pair(x, y)] == {canon(row) for row in rows}
        for i, j in links:
            a, b = rows[i], rows[j]
            k = cycle_key(a + b[-2:0:-1])
            assert (pair(a[2], b[3]) in heavy) == (expected[k] == 2)
            assert pair(b[2], a[3]) not in heavy
    covers = defaultdict(list)
    c = Counter()
    for k, cyc in cycles.items():
        nheavy = sum(pair(cyc[j], cyc[j+5]) in heavy for j in range(5))
        assert nheavy == expected[k]
        c[nheavy] += 1
        for i in range(10):
            p = cyc[i:] + cyc[:i]
            arc = p[:5]
            ends = (p[9], p[5])
            covers[canon(arc)].append(ends if arc == canon(arc) else ends[::-1])
    for extensions in covers.values():
        assert min(len(set(col)) for col in zip(*extensions)) == 1
    branches = {p for rows in heavy.values() for a in rows for p in (a, a[::-1])}
    losses = sum(len(rows) - 1 for rows in groups.values())
    s, h = len(branches), len(heavy)
    uncovered = total4 // 2 - len(covers)
    assert 3 * losses == total4 + 5*c[2] - 2*uncovered - s//2 - 3*h
    assert len(covers) == 6*c[1] + 2*c[2] + s
    # Count both orientations and reconstruct all tournament edges.
    arrows = set()
    for rows in heavy.values():
        for a, b in combinations(rows, 2):
            for u, v in ((a, b), (b, a)):
                if pair(u[2], v[3]) in heavy:
                    arrows.update(((u, v), (v[::-1], u[::-1])))
    assert len(arrows) == 4*c[2]
    incoming = defaultdict(set)
    for a, b in arrows:
        incoming[b].add(a)
    trans = sum((a, b) in arrows or (b, a) in arrows
                for p in branches for a, b in combinations(incoming[p], 2))
    edges = {pair(x, y) for x in adj for y in adj[x]}
    assert {e for cyc in cycles for e in cyc} == edges
    return edges, covers, branches, arrows, trans, (len(adj), c[1], c[2], losses)


def pool(model):
    """Two labelled copies with one shared three-step word up to reversal."""
    edges, covers, branches, arrows, trans, _ = model
    common = min(branches)[:4]
    keys = [pair(a, b) for a, b in zip(common, common[1:])]
    order = keys + sorted(edges.difference(keys))
    d = 2 * len(edges) - 3
    all4, marked, arcs = set(), set(), set()
    for copy in (0, 1):
        lab = {e: k if k < 3 else k + copy*(len(edges)-3)
               for k, e in enumerate(order)}

        def word(p):
            return tuple(lab[pair(a, b)] for a, b in zip(p, p[1:]))

        for arc in covers:
            w = canon(word(arc))
            assert len(set(w)) == 4 and w not in all4
            all4.add(w)
        marked.update(word(a) for a in branches)
        arcs.update((word(a), word(b)) for a, b in arrows)

    assert len(marked) == 2 * len(branches)
    assert len({p[:4] for p in marked}) == len(marked)
    assert sum(p[:3] == (0, 1, 2) for p in marked) >= 2
    local, buckets = {}, defaultdict(set)
    for p in marked:
        assert p[::-1] in marked
        r, s, t, u, v = p
        tail, head = (u, v), (t, s)
        key = pair(tail, head)
        assert key not in local
        local[key] = (tail, head, r)
        buckets[head, r].add(tail)
    free, incidence = set(), defaultdict(set)
    for a, b in arcs:
        # Tail a to head b. The second head has the reversed b prefix.
        u = (b[0],) + a[:3]
        assert canon(u) in all4 and u not in free
        free.add(u)
        secondary = b[2::-1] + a[:2]
        assert secondary in marked and secondary not in incidence[b]
        incidence[b].add(secondary)
        assert local[pair(a[:2], b[:2])] == (a[:2], b[:2], b[2])
    assert max(Counter(p[1:] for p in free).values(), default=0) <= d-1
    seen = set()
    for a in marked:
        for b in incidence[a]:
            assert a in incidence[b]
        for b, c in combinations(incidence[a], 2):
            assert pair(b, c) not in seen
            seen.add(pair(b, c))
    lhs = sum(pair(a, b) in local for bucket in buckets.values()
              for a, b in combinations(bucket, 2))
    # In these tests the two copies share only three labels. No cross
    # adjacency can use the two fresh fourth letters of different copies.
    assert lhs == 2*trans
    return len(all4), len(arcs), lhs


def constants():
    for m in range(3, 1001):
        c = comb(m, 2)
        # Count per two heavy pairs for the linked model, one for the chart.
        s = 4*m
        pc = 4*c + 2*s
        loss = 3*c + s//2 - 2
        assert Q(c, s) == Q(m-1, 8)
        assert Q(2*loss, pc) == Q(3*m+4, m) / (2 + Q(8, m-1))
        assert Q(3, 2) - Q(2*loss, pc) == (4 + Q(2, m))/(m+3)
        for n, k in ((1, 0), (0, 1), (2, 3), (7, 11)):
            den = pc*n + (12*c+4*m)*k
            num = 2*(loss*n + (4*c+m-1)*k)
            assert Q(2, 3) + Q(5, 6)*Q(4*c*n, den) - Q(num, den) == (
                Q((4*m+12)*n + (2*m+6)*k, 3*den))
    for j in range(101):
        delta = Q(j, 400)
        coeff = (4 + Q(2, 3)*(1+5*(Q(1, 4)-delta))) / 10
        assert coeff == Q(11, 20) - delta / 3
    print("998 multiplicities, 3992 mixtures, 101 conditional coefficients")


def main():
    assert __debug__, "Use Python with assertions enabled"
    for m, masks, depths in ((3, range(8), (0, 1, 2, 3)),
                             (4, range(64), (0, 1, 2)),
                             (5, (0, 113, 501, 777), (2,))):
        totals = Counter()
        for mask in masks:
            for root in (0, 1):
                for depth in depths:
                    model = inspect_graph(m, mask, depth, root)
                    vertices, c1, c2, loss = model[-1]
                    words, arcs, lhs = pool(model)
                    totals.update(cases=1, vertices=vertices, type1=c1, type2=c2,
                                  loss=loss, triangles=model[4], words=words,
                                  pooled_arrows=arcs, pooled_triangle_sum=lhs)
        print("m =", m, dict(totals))
    constants()


if __name__ == "__main__":
    main()
