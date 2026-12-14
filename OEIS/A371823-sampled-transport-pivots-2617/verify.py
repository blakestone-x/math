"""Finite checks for the sampled transport argument. Python 3.10+, no dependencies."""
from collections import defaultdict, Counter
from itertools import combinations, permutations, product


def bits(mask):
    while mask:
        t = mask & -mask
        yield t.bit_length() - 1
        mask ^= t


def rows_extend(span, rows):
    span = dict(span)
    for row in rows:
        while row:
            k = row.bit_length() - 1
            if k not in span:
                span[k] = row
                break
            row ^= span[k]
    return span


def component_rows(edge, A, B, k):
    """Tagged vertices (side, state); component closure is not edge closure."""
    S = range(-2*k, 2*k+1)
    adj = {(o, a): set() for o in range(2) for a in S}
    for a, b in edge:
        adj[0, a].add((1, b))
        adj[1, b].add((0, a))
    root, row = {}, []
    for v in adj:
        if v in root:
            continue
        root[v] = v
        todo = [v]
        while todo:
            for w in adj[todo.pop()]:
                if w not in root:
                    root[w] = v
                    todo.append(w)
        r = 0
        for o, band in enumerate((A, B)):
            for a in S:
                if a and ((root.get((o, a)) == v) != (root.get((o, 0)) == v)):
                    r |= bit(band, a, k)
        if r:
            row.append(r)
    linked = {(a, b) for a, b in product(S, repeat=2)
              if root[0, a] == root[1, b]}
    assert edge <= linked and (0, 0) in edge
    # Independent truth table on all pairs, including isolated vertices.
    for a, b in product(S, repeat=2):
        vec = bit(A, a, k) | bit(B, b, k)
        assert all((r & vec).bit_count() % 2 == 0 for r in row) == ((a, b) in linked)
    return row, linked


def bit(band, a, k):
    return 0 if a == 0 else 1 << (4*k*band + (a+2*k if a < 0 else a+2*k-1))


def tile(P, source, A, B, D, k, b):
    """Zero-based coordinates. Exact integer test for each candidate injection."""
    n = len(P)
    T = 0
    edge = set()
    for a, c in product(range(-2*k, 2*k+1), repeat=2):
        allowed = {u: [v for v in range(n)
                       if abs(k*(v-u)-D*a) <= D
                       and abs(k*(P[v]-P[u])-D*c) <= D]
                   for u in source}

        def image(F):
            for g in product(*(allowed[u] for u in F)):
                if all(g[i] < g[j] and ((P[F[i]] < P[F[j]]) == (P[g[i]] < P[g[j]]))
                       for i, j in combinations(range(len(F)), 2)):
                    return True
            return False

        bad = next((F for h in range(1, min(b, len(source))+1)
                    for F in combinations(source, h) if not image(F)), None)
        if bad is None:
            edge.add((a, c))
        else:
            T |= sum(1 << i for i in bad)
    assert T.bit_count() <= b*(4*k+1)**2
    row, linked = component_rows(edge, A, B, k)
    return (A, B, T, row, linked, edge)


def tiles(P, D, k, b, q):
    t = defaultdict(list)
    R = (len(P)+D*q-1)//(D*q)
    for u in range(len(P)):
        t[u//D, P[u]//D].append(u)
    out = [tile(P, S, i//q, R+j//q, D, k, b)
           for (i, j), S in sorted(t.items())]
    T = 0
    for _, _, t, *_ in out:
        assert not t & T
        T |= t
    return out


def strip(groups, steps):
    left, rounds, ranks = list(range(len(groups))), [], []
    for step in range(steps):
        span, reps, take, skip = {}, {}, [], []
        for i in left:
            rows = groups[i][3]
            enlarged = rows_extend(span, rows)
            if len(enlarged) > len(span):
                r = next(r for r in rows if len(rows_extend(span, [r])) > len(span))
                reps = rows_extend(reps, [r])
                take.append(i)
                span = enlarged
            else:
                skip.append(i)
        assert len(reps) == len(take)
        assert len(rows_extend(span, (r for i in left for r in groups[i][3]))) == len(span)
        rounds.append(take)
        ranks.append(len(span))
        left = skip
    rounds.append(left)
    ranks.append(len(rows_extend({}, (r for i in left for r in groups[i][3]))))
    assert all(a >= b for a, b in zip(ranks, ranks[1:]))
    return rounds, ranks


def samples(groups, n, k, nb, steps, exhaustive=True):
    """Check every mask and earlier-round conditioning; actual min activation p."""
    rounds, ranks = strip(groups, steps)
    Q = 1 << max(g[2].bit_count() for g in groups)
    E = [i for step in rounds[:-1] for i in step]
    after = [rows_extend({}, (r for i in rnd for r in groups[i][3]))
             for rnd in rounds]
    lists = defaultdict(list)
    for i in E:
        A, B, _, _, linked, _ = groups[i]
        for a in range(-2*k, 2*k+1):
            if (a, 0) not in linked:
                lists[A, a].append(i)
            if (0, a) not in linked:
                lists[B, a].append(i)

    # Internal restriction must hold for every choice of active bands.
    for active in range(1 << nb):
        for rnd in rounds[:-1]:
            count = sum(1 for i in rnd if all((active >> a) & 1 for a in groups[i][:2]))
            assert count <= 4*k*active.bit_count()

    byround = [defaultdict(lambda: [0, 0, 0]) for _ in range(steps)]
    good = bad = boundaries = 0
    cache = {}
    for X in range(1 << n):
        on = frozenset(i for i, g in enumerate(groups) if (X & g[2]) == g[2])
        H, past = {}, ()
        h = ranks[0]
        for j in range(steps):
            z = tuple(i for i in rounds[j] if i in on)
            H = rows_extend(H, (r for i in z for r in groups[i][3]))
            next_h = len(rows_extend(H, after[j+1].values())) - len(H)
            a = byround[j][past]
            a[0] += h
            a[1] += next_h
            a[2] += 1
            past += (z,)
            h = next_h
        if h:
            bad += 1
            continue
        good += 1
        if not exhaustive:
            continue
        if on not in cache:
            valid = []
            for word in product(range(-2*k, 2*k+1), repeat=nb):
                if all((word[groups[i][0]], word[groups[i][1]]) in groups[i][4]
                       for i in on):
                    valid.append(word)
            cache[on] = valid
        for word in cache[on]:
            active = {a for a in range(nb) if word[a]}
            internal = {i for i in E if set(groups[i][:2]) <= active}
            for i, (A, B, _, _, linked, _) in enumerate(groups):
                if (word[A], word[B]) not in linked:
                    assert i in E
                    if i not in internal:
                        a = A if A in active else B
                        assert i in lists[a, word[a]]
                        boundaries += 1
            for a in active:
                f = lists[a, word[a]]
                assert set(f) & on <= internal
                if len(f) <= 2*Q*len(set(f) & on):
                    assert len(f) <= 2*Q*sum(a in groups[i][:2] for i in internal)
    for rnd in byround:
        for h, h2, count in rnd.values():
            assert count and Q*h2 <= (Q-1)*h
    assert bad*Q**steps <= (1 << n)*ranks[0]*(Q-1)**steps
    print("sampling", n, Q, tuple(ranks), tuple(map(len, rounds)),
          tuple(map(len, byround)), good, bad, boundaries)

def fiber_models(N):
    count = Counter()
    for m in range(2, N+1):
        for P in permutations(range(m)):
            count["hosts"] += 1
            fibers = defaultdict(list)
            key, pre = {}, {}
            for X in range(1 << m):
                loc = tuple(bits(X))
                y = sorted(P[u] for u in loc)
                key[X] = tuple(y.index(P[u]) for u in loc)
                fibers[key[X]].append(X)
                pre[X] = [[sum(u < g for u in seq) for g in range(m+1)]
                          for seq in (loc, y)]
            tm = {}
            for a, W in fibers.items():
                if len(W) == 1:
                    continue
                count["repeated"] += 1
                D = max(max(pre[X][o][g] for X in W)-min(pre[X][o][g] for X in W)
                        for o in range(2) for g in range(m+1))
                k, b, q = (2 if m <= 4 else 1), 2, 1
                R = (m+D-1)//D
                if D not in tm:
                    groups = tiles(P, D, k, b, q)
                    tm[D] = groups, strip(groups, 1)[0]
                groups, rounds = tm[D]
                obtained, alerts = set(), set()
                for X in W:
                    for z in bits(((1 << m)-1) ^ X):
                        if len(fibers[key[X | (1 << z)]]) == 1:
                            pair = (pre[X][0][z+1], pre[X][1][P[z]+1])
                            assert pair not in obtained
                            obtained.add(pair)
                    H = rows_extend({}, (r for i in rounds[0] if (X & groups[i][2]) == groups[i][2]
                                         for r in groups[i][3]))
                    test = len(rows_extend(H, (r for i in rounds[1] for r in groups[i][3]))) == len(H)
                    for Y in W:
                        count["ordered"] += 1

                        def slot(o, g):
                            v = 4*k*(pre[X][o][g]-pre[Y][o][g])
                            j = (v+D)//(2*D)
                            assert -D <= v-2*D*j < D
                            return j

                        s = [slot(o, g) for o in range(2) for g in range(0, m, D)]
                        assert max(map(abs, s)) <= 2*k
                        transport = True
                        for u, v in zip(bits(X), bits(Y)):
                            for o, w, t in ((0, u, v), (1, P[u], P[v])):
                                delta = t-w
                                double = 2*(pre[X][o][w+1]-pre[Y][o][w+1])
                                assert double == 2*(pre[Y][o][t+1]-pre[Y][o][w+1])
                                assert (delta-double)**2 <= abs(delta)**2
                                if abs(k*delta-D*s[R*o+w//D]) > D:
                                    transport = False
                        if not transport:
                            count["local_error_too_large"] += 1
                            continue
                        count["valid"] += 1
                        count["nonzero"] += any(s)
                        for i, (A, B, T, row, linked, edge) in enumerate(groups):
                            pair = s[A], s[B]
                            assert pair in edge or (X & T) != T
                            if pair not in linked:
                                alerts.add(i)
                                count["separated_pairs"] += 1
                                if test:
                                    assert i in rounds[0]
                                    count["charged_pairs"] += 1
                            elif pair not in edge:
                                count["indirect_pairs"] += 1
                count["pivots"] += len(obtained)
                count["tiles_with_alerts"] += len(alerts)
    assert min(count[k] for k in ("charged_pairs", "indirect_pairs", "nonzero")) > 0
    print("fibers", sorted(count.items()))


def diagnostics():
    # Includes fractional scales and exact half-integers of both signs.
    ties = 0
    for D in range(1, 33):
        for k in range(1, 9):
            for c in range(-D, D+1):
                v = 4*k*c
                j = (v+D)//(2*D)
                assert abs(j) <= 2*k and -D <= v-2*D*j < D
                ties += (c < 0 and v-2*D*j == -D)
    assert ties
    print("negative rounding ties", ties)
    P = (7, 1, 3, 2, 6, 4, 8, 0, 5)
    for D, q, steps in [(1, 5, 1), (2, 3, 2), (3, 1, 2)]:
        samples(tiles(P, D, 1, 2, q), len(P), 1,
                2*((len(P)+D*q-1)//(D*q)), steps, D <= 2)

    # A three-edge path need not certify a direct translation.
    A = tiles((0, 1), 1, 1, 1, 1)[0]
    assert (2, -1) in A[4] - A[5]
    assert {(2, 1), (0, 1), (0, -1)} <= A[5]

    # The two sites have singleton destinations but no compatible pair.
    B = tiles((1, 0, 2), 2, 2, 1, 1)[0]
    C = tiles((1, 0, 2), 2, 2, 2, 1)[0]
    assert (2, 2) in B[5] and (2, 2) not in C[4]

    # Pure linear model: one center band can touch many independent groups.
    degree = 40
    edge = {(j, j) for j in range(-2, 3)}
    G = []
    for i in range(degree):
        r, link = component_rows(edge, 0, i+1, 1)
        G.append((0, i+1, 1 << i, r, link, edge))
    rr, rk = strip(G, 1)
    assert len(rr[0]) == degree and rk[0] == 4*degree
    assert all((1, 0) not in g[4] for g in G)
    print("indirect, subset, crossing star", (2, -1), (2, 2), degree, rk[0])


if __name__ == "__main__":
    assert __debug__
    diagnostics()
    fiber_models(5)
