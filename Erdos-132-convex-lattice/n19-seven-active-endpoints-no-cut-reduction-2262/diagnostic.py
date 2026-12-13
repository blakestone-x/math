"""Independent combinatorial diagnostics. No imports from the author packet.

The local inequalities and nine-site classification are mathematical inputs;
this script checks finite incidences, not their planar realizability.
"""
from itertools import combinations
from collections import Counter, defaultdict
if not __debug__:
    raise RuntimeError('Enable assertions')

# Enumerate mutually meeting/crossing sets by extending compatible prefixes.
def edge(i, j):
    return (min(i, j), max(i, j))

def meets(a, b):
    i, j = a
    u, v = b
    return i in b or j in b or (i < u < j) != (i < v < j)

def fam(n):
    E = list(combinations(range(n), 2))

    def go(L, X):
        yield X
        for k, e in enumerate(L):
            yield from go([f for f in L[k + 1:] if meets(e, f)], X + (e,))
    return go(E, ())

def N(E, n):
    ns = [set() for _ in range(n)]
    for a, b in E:
        ns[a].add(b)
        ns[b].add(a)
    return ns

# Add candidate marks, with different opposite-side tests against D and M.
def Msets(D, n=7):

    def diags(e, f):
        i, j, k, l = sorted(e + f)
        return ((i, k), (j, l))
    E = [e for e in combinations(range(n), 2) if e not in D and all((meets(e, f) or all((v in D for v in diags(e, f))) for f in D))]

    def go(L, X):
        if len(X) >= 4:
            yield X
        if len(X) < 6:
            for k, e in enumerate(L):
                yield from go([f for f in L[k + 1:] if meets(e, f) or any((v in D for v in diags(e, f)))], X + (e,))
    return go(E, ())

def steriles(D, M):
    d = N(D, 7)
    m = N(M, 7)
    z = set()
    for i in range(7):

        def mid(v, j):
            return any(((w - i) % 7 < (j - i) % 7 for w in v)) and any(((w - i) % 7 > (j - i) % 7 for w in v))
        z.update((j for j in d[i] if mid(d[i], j)))
        z.update((j for j in m[i] if mid(d[i] | m[i], j)))
    return z

# Rebuild the outer masks, rotating the one sterile label through all positions.
t, s, u = (Counter(), Counter(), Counter())
two = []
G = {4: [], 5: []}
for D in fam(7):
    d = N(D, 7)
    if any((not a for a in d)):
        continue
    t[len(D)] += 1
    for M in Msets(D):
        if len(M) == 6:
            s[len(D)] += 1
            assert max(map(len, d)) == 2
            continue
        m = N(M, 7)
        if len(M) == 5 and any((len(m[a]) == len(m[b]) == 3 for a, b in M)):
            two.append(M)
        z = steriles(D, M)
        for i in range(7):
            if not z - {i}:
                u[i, len(M)] += 1
        if not z - {6}:
            G[len(M)].append((set(D), set(M), d, m))
assert t == {4: 7, 5: 56, 6: 112, 7: 57}
assert s == {4: 7, 5: 7, 6: 7, 7: 7}
assert all((u[i, 4] == 452 and u[i, 5] == 167 for i in range(7)))
print('Outer diameters:', sorted(t.items()), 'six marks:', sorted(s.items()))
print('Single sterile masks for each of seven labels: 452, 167; double saturation:', len(two))
assert not two
assert len(G[4]) == 452 and len(G[5]) == 167

# Inner graphs and qualified deletion screens.
R = defaultdict(list)

def indep(E, q, n):
    for C in combinations(range(n), q):
        if not any((x in C and y in C for x, y in E)):
            yield set(C)

def eligibles(E, n):
    H = N(E, n)
    return any((sum((len(H[u] & T) <= 2 for u in set(range(n)) - T)) >= 2 for T in indep(E, n - 3, n)))
for b in (5, 6, 7, 8, 9):
    counts = Counter()
    for E in fam(b):
        if b <= 7:
            su = set().union(*indep(E, b - 3, b))
            counts[len(su)] += 1
        if b >= 6 and (not eligibles(E, b)):
            R[b].append((E, N(E, b)))
    if b <= 7:
        print('Independent-set union histogram', b, sorted(counts.items()))
R8 = [(E, q) for E, q in R[8] if all(q)]
assert [len(R[b]) for b in range(6, 10)] == [0, 1, 89, 1360]
print('After nine-set screen, sizes 6-9:', [len(R[b]) for b in range(6, 10)], 'eight active:', len(R8))
assert len(R8) == 81
assert all(all(j-i not in (1,7) for i,j in E) for E,H in R8)

# L lists contacts of six nonsterile centers. H is inner adjacency.
# Enforce good-center and directed two-list transfers.
def pairs(L, H, types=(4, 5)):
    bad_D, bad_M, forced = (set(), set(), set())
    for a, b in combinations(range(6), 2):
        if not len(L[a]) == len(L[b]) == 2:
            continue
        for i in (0, 1):
            u, v = (L[a][i], L[b][i])
            if u not in L[b] and v not in L[a] and (v in H[u]):
                forced.add((a, b))
    for a, x in enumerate(L):
        if len(x) < 2:
            continue
        for w in H[x[0]] & H[x[1]]:
            for b in range(6):
                if b == a:
                    continue
                bad_M.add(edge(a, b))
                if w not in L[b]:
                    bad_D.add(edge(a, b))
    for typ in types:
        Gm = G[typ]
        for D, M, d, m in Gm:
            if forced <= D and D.isdisjoint(bad_D) and M.isdisjoint(bad_M):
                yield (typ, D, M, d, m)

# Sixteen-spoke and one-nonvertex fifteen-spoke alignments.
c = Counter()
cert = Counter()
extra = []
for gap in combinations(range(1, 8), 2):
    L = [(i, (i + 1) % 8) for i in range(8) if i not in gap]
    t = int(gap[1] - gap[0] == 1)
    for E, H in R8:
        for typ, D, M, d, m in pairs(L, H):
            c[typ, t] += 1
            cert[typ, len(E)] += 1
            if typ == 5 and len(E) <= 5:
                assert all((k,k+4) in E for k in range(4))
                assert all(j-i in (3,4,5) for i,j in E)
            if typ == 5 and len(E) == 6:
                extra.append((gap, D, M, E))
            CP = [(x, p) for a, b in combinations(range(6), 2) for x in set(L[a]) & set(L[b]) for p in d[a] & d[b]]
            assert all(edge(a,b) not in D for a,b in combinations(range(6),2)
                       if set(L[a]) & set(L[b]) and d[a] & d[b])
            if any((p == 6 or not H[x].issubset(L[p]) or len(d[p]) != 2 for x, p in CP)):
                cert[typ, t, 'avg'] += 1
                continue
            if CP:
                count = sum((bool(d[a] & d[6]) and d[a] <= d[6] | m[6] and (d[6] <= d[a] | m[a]) for a in range(6)))
                assert 7 - len(d[6]) + count <= 9 - 2 * t
                cert[typ, t, 'min'] += 1
                continue
            assert t == 0 and len(E) <= 5
            assert all(j-i in (3,4,5) for i,j in E)
            assert all(((k, k + 4) in E for k in range(4)))
            cert[typ, t, 'keep', len(E)] += 1
assert [cert[k, 0, 'keep', e] for k in (4, 5) for e in (4, 5)] == [437, 390, 162, 128]
for k in (4, 5):
    for t in (0, 1):
        kept = sum((cert[k, t, 'keep', e] for e in (4, 5)))
        assert c[k, t] == cert[k, t, 'avg'] + cert[k, t, 'min'] + kept
        print('1250: marks, unsupported, aligned, averaging, minimum, retained:', k, t, c[k, t], cert[k, t, 'avg'], cert[k, t, 'min'], kept)
assert [cert[5, e] for e in (4, 5, 6)] == [1154, 599, 3]
assert sorted((g for g, D, M, E in extra)) == [(1, 6), (3, 7), (3, 7)]
print('1271: pre-minimum masks by inner edge count:', [cert[5, e] for e in (4, 5, 6)])
for gap, D, M, E in extra:
    print('Exceptional omitted gaps, diameters, marks, inner edges:', gap, sorted(D), sorted(M), E)

# Three nonvertices: six occupied junctions.
L = [(i, (i + 1) % 6) for i in range(6)]
x = Counter()
y = []
for E in fam(6):
    if not E:
        continue
    H = N(E, 6)
    if not any((typ == 5 for typ, *_ in pairs(L, H))):
        x['filtered'] += 1
        continue
    if any((all((len(H[a] & T) <= 2 for a in set(range(6)) - T)) for T in indep(E, 4, 6))):
        x['nine-set'] += 1
        continue
    x['exception'] += 1
    y.append(E)
assert x == {'filtered': 508, 'nine-set': 89, 'exception': 2}
print('1267:', sorted(x.items()), y)

# Strict inner twelve-set. Mark repeated junction events, then choose the
# positive advances via partial sums. A repeated wrap ends at label zero.
def cp(b):
    for single in range(6 if b == 8 else 1):
        for t in range(4):
            for shared in combinations(range(6), 3 + t):
                if b == 8 and single in shared and ((single + 5) % 6 in shared):
                    continue
                events = [(i, q) for i in range(6) for q in (0, 1) if not (b == 8 and i == single and (q == 1))]
                fixed = [k for k, (i, q) in enumerate(events) if i in shared and events[(k + 1) % len(events)][0] != i]
                gaps = [k for k in range(len(events)) if k not in fixed]
                assert len(gaps) == b - t
                for starts in combinations(range(1, b), b - t - 1):
                    vals = [0] * len(events)
                    for k, z in zip(gaps, (*starts, b)):
                        if k + 1 < len(events):
                            vals[k + 1] = z % b
                    for k in fixed:
                        if k + 1 < len(events):
                            vals[k + 1] = vals[k]
                    groups = [[] for _ in range(6)]
                    for (i, q), v in zip(events, vals):
                        groups[i].append(v)
                    skipped = set()
                    for g in groups:
                        if len(g) == 2:
                            skipped.update(((g[0] + a) % b for a in range(1, (g[1] - g[0]) % b)))
                    yield (groups, skipped)

# Insertion in the gap after the labeled vertex, then directional tests.
def between(x, gap, c, b):
    return (gap - x) % b < (c - x) % b

def bracket_ok(d, m, L, H):
    for a in range(6):
        for l, f in combinations(m[a] - {6}, 2):
            u, v = sorted(((l - a) % 7, (f - a) % 7))
            if any((u < (z - a) % 7 < v for z in d[a])):
                for x in L[a]:
                    if H[x] - set(L[l]) - set(L[f]):
                        return False
    return True
for b in (8, 9):
    counts = Counter()
    Ls = list(cp(b))
    for E, H in R[b]:
        K = [T for T in indep(E, b - 4, b) if any((len(H[a] & T) == 1 for a in set(range(b)) - T))]
        gaps = []
        for gap in range(b):
            pool = {v for v in range(b) if all((v in (a, c) or (a < v < c) != (a <= gap < c) for a, c in E))}
            if not any((T.isdisjoint(pool) for T in K)):
                gaps.append(gap)
        if not gaps:
            continue
        counts['eligible'] += 1
        for L, skipped in Ls:
            if any((H[v] for v in skipped)):
                continue
            for typ, D, M, d, m in pairs(L, H, (5,)):
                counts['align'] += 1
                ga = set(gaps)
                for a in d[6] | m[6]:
                    x, y = L[a]
                    assert y not in H[x]
                    ga = {g for g in ga if all((between(x, g, c, b) for c in H[x])) and all((between(c, g, y, b) for c in H[y]))}
                if not ga:
                    continue
                counts['dir'] += 1
                if bracket_ok(d, m, L, H):
                    counts['pass'] += 1
    assert (len(Ls), counts['eligible'], counts['align'], counts['dir'], counts['pass']) == ((726, 8, 0, 0, 0) if b == 8 else (364, 766, 58296, 142, 0))
    print('1275: sites, patterns, eligible graphs, aligned, directional, final:', b, len(Ls), counts['eligible'], counts['align'], counts['dir'], counts['pass'])
