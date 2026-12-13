"""Finite integer diagnostics for the trimmed grid. No asymptotic inference."""
from collections import Counter, defaultdict
from itertools import permutations

stats = Counter()


def standard(seq):
    rank = {v: i for i, v in enumerate(sorted(seq))}
    return bytes(rank[v] for v in seq)


def types(p):
    return [standard([v for i, v in enumerate(p) if x >> i & 1])
            for x in range(1 << len(p))]


def direct(a, b):
    return a + bytes(v + len(a) for v in b)


def decompose(t, i):
    return standard(t[:i]), standard(t[i:])


def check_splits(T, G=None):
    # Enumerate edges and splits independently of the estimates.
    splits, skew, edges = defaultdict(list), set(), set()
    for a in T:
        for b in T:
            t, w = direct(a, b), bytes(v + len(b) for v in a) + b
            splits[t].append(len(a))
            skew.add(w)
            edge = t, t[len(a):] + t[:len(a)]
            edges.add(edge)
    assert len(edges) == len(T)**2 - len(T) + 1
    assert {edge[1] for edge in edges} == skew
    Z = sum(1 for t in T if t and t[-1] == len(t)-1)
    F = sum(1 for t in T if t and t[0] == 0)
    adjacent = empty = charged = central = 0
    charges = set()
    for t, cuts in splits.items():
        cuts.sort()
        assert len(cuts) == len(set(cuts))
        for i, j in zip(cuts, cuts[1:]):
            if j-i == 1:
                adjacent += 1
            elif i == 0 or j == len(t):
                empty += 1
            elif G is not None:
                a, b = decompose(t, i)
                aa, bb = decompose(t, j)
                if aa not in G or b not in G:
                    key = (1, aa, bb) if aa not in G else (0, a, b)
                    assert key not in charges
                    charges.add(key)
                    charged += 1
                else:
                    assert i == len(t)-j == 1
                    assert t[0] == 0 and t[-1] == len(t)-1
                    assert standard(t[1:-1]) in T
                    central += 1
    assert adjacent == Z*F
    assert empty <= 2*len(T)
    if G is not None:
        assert central <= len(T)
        assert charged <= 2*len(T-G)*len(T)
        assert len(T)**2-len(splits) == adjacent+empty+charged+central
        assert len(skew) >= len(G)**2
    stats['hosts with all splits'] += 1
    stats['type pairs'] += len(T)**2
    stats['adjacent gaps'] += adjacent
    stats['graph edges'] += len(edges)
    return len(splits), len(skew)


def grid(m, ell):
    h = m//2
    sites = [(i, j) for i in range(1, m+1) for j in range(1, m+1)
             if 1 < j < m or j == 1 and i > m-ell or j == m and i <= ell]
    n = len(sites)
    assert n == m*(m-2)+2*ell
    A = standard([(j, i) for i, j in sites])
    V = types(A)
    fibers = Counter(V)
    G = set()
    test = []
    for rc in range(2):
        for k in (range(1, m+1) if rc == 0 else range(2, m)):
            for high in (False, True):
                test.append(sum(1 << z for z, cell in enumerate(sites)
                                if cell[rc] == k and (cell[1-rc] > h) == high
                                and 1 < cell[1] < m))
    first = sum(1 << z for z, (i, j) in enumerate(sites) if j == 1)
    last = sum(1 << z for z, (i, j) in enumerate(sites) if j == m)
    y, z = 1 << (n-1), 1
    for x, t in enumerate(V):
        if not all(x & g for g in test):
            continue
        assert fibers[t] == 1
        G.add(t)
        assert (t[-1] == len(t)-1) == bool(x & y and not x & last)
        assert (t[0] == 0) == bool(x & z and not x & first)
        assert t[0] < t[-1]
        for i in range(2, len(t)-1):
            assert max(t[:i]) > min(t[i:])
        rows = [1]
        for a, b in zip(t, t[1:]):
            rows.append(rows[-1] + (a > b))
        inv = [t.index(v) for v in range(len(t))]
        cols = [1 + (rows[inv[0]] <= h)]
        for a, b in zip(inv, inv[1:]):
            cols.append(cols[-1] + (a > b))
        assert rows[-1] == m
        assert cols[-1] == m - (rows[inv[-1]] > h)
        rebuilt = [(rows[i], cols[v]) for i, v in enumerate(t)]
        assert rebuilt == [site for i, site in enumerate(sites) if x >> i & 1]
    stats['grid masks'] += len(V)
    stats['guarded singleton fibers'] += len(G)
    if m == 4:
        if ell == 1:
            Dp, Dq = check_splits(set(fibers), G)
            print('grid', m, ell, 'D(A), D(p), D(q):', len(fibers), Dp, Dq)
        switches = 0
        right = [u for u in range(1 << n) if not u & (z | first)]
        for u in range(1 << n):
            if not u & y or u & last:
                continue
            for v in right:
                assert direct(V[u], V[v]) == direct(V[u ^ y], V[v ^ z])
                switches += 1
        assert switches == 1 << (2*n-2*ell-2)
        stats['switched pairs'] += switches


if __name__ == '__main__':
    assert __debug__
    for length in range(1, 7):
        for w in permutations(range(length)):
            check_splits(set(types(w)))
    for M in (4, 5):
        for L in (1, 2):
            grid(M, L)
    for label in sorted(stats):
        print(label, stats[label])
