"""Exact diagnostics for signed, grouped transport. Python 3.10+."""
from collections import Counter, defaultdict
from functools import lru_cache
from fractions import Fraction as Fr
from itertools import combinations, permutations, product
from math import gcd


def bits(v):
    while v:
        t = v & -v
        yield t.bit_length()-1
        v ^= t


def dense_rank(rows):
    """Fraction-free elimination over Q (no primality or rounding assumptions)."""
    piv = {}
    for row in rows:
        r = tuple(row)
        while any(r):
            j = next(i for i, x in enumerate(r) if x)
            if j not in piv:
                piv[j] = r
                break
            a = piv[j]
            r = tuple(x*a[j] - y*r[j] for x, y in zip(r, a))
            t = gcd(*r)
            if t > 1:
                r = tuple(x//t for x in r)
    return len(piv)


def signed(v):
    return 1 if v > 0 else -1


def core_experiment():
    # Group(v) rows read component differences v[A,i]-v[B,i].
    # For these test equations use a two-component state (i=0,1) per band.
    pairs = [(j, j+1) for j in range(3) for _ in range(4)] + [(1, 4)]
    g = len(pairs)
    lam = 2
    rows = []
    for a, b in pairs:
        rows.append([tuple(int(i == 2*a+j) - int(i == 2*b+j)
                           for i in range(10)) for j in range(2)])

    @lru_cache(None)
    def rank(S):
        return dense_rank(r for i in bits(S) for r in rows[i])

    universe = (1 << g) - 1
    core = max(range(1 << g), key=lambda S: (S.bit_count()-lam*rank(S), S))
    assert core == (1 << 12) - 1 and rank(core) == 6
    outside = universe ^ core
    sub = outside
    while True:
        assert sub.bit_count() <= lam*rank(sub)
        if not sub:
            break
        sub = (sub-1) & outside

    # Check codimension and support inequalities for every subset of core tiles.
    nonzero = {}
    for W in range(core+1):
        now = rank(core)-rank(W)
        ix = tuple(i for i in bits(core) if rank(W | (1 << i)) > rank(W))
        assert len(ix) >= lam*now
        nonzero[W] = ix
        assert core.bit_count()-W.bit_count() >= lam*now

    # Include simultaneous nonzero rows of opposite signs in a single tile.
    words = set()
    for z in product(product(range(2), repeat=2), repeat=4):
        words.add(tuple(tuple(z[a][j]-z[b][j] for j in range(2))
                        for a, b in pairs[:-1]))
    weights = Counter()
    both = 0

    @lru_cache(None)
    def survival(W, S):
        # A nonempty projected group may drop rank by two.
        r = rank(core)-rank(W)
        if lam*r <= 2*S.bit_count():
            return Fr(1)
        ix = nonzero[W]
        return sum((survival(W | (1 << i), S) for i in ix if not (S >> i) & 1),
                   Fr(0)) / len(ix)

    for w in words:
        S = sum(1 << i for i, h in enumerate(w) if any(h))
        if not S:
            continue
        s = S.bit_count()
        assert s >= lam
        weights[s] += 1
        # Count one designation per nonzero tile, despite overlapping tests.
        signs = []
        for i in bits(S):
            h = w[i]
            j = next(j for j, val in enumerate(h) if val)
            signs.append(signed(h[j]))
            both += (h[0]*h[1] < 0)
        largest = max(Counter(signs).values())
        assert 2*largest >= s
        # Exact lower product for survival, with no transcendental comparison.
        bound = Fr(1)
        for r in range(1, rank(core)+1):
            if lam*r > 2*s:
                bound *= 1-Fr(s, lam*r)
        assert survival(0, S) >= bound

    # For each target weight, enumerate all possible contraction outcomes
    # and count distinct words vanishing on the contracted rows.
    for s, number in weights.items():
        target = [w for w in words if sum(any(h) for h in w) == s]
        todo, seen = [0], set()
        while todo:
            W = todo.pop()
            if W in seen:
                continue
            seen.add(W)
            r = rank(core)-rank(W)
            if lam*r > 2*s:
                todo.extend(W | (1 << i) for i in nonzero[W])
            else:
                left = [w for w in target if all(not any(w[i]) for i in bits(W))]
                assert len(left) <= 3**r  # integer alphabet [-1,1]
        assert len(target) == number
    assert both and survival(0, 15) == Fr(2, 3)
    print("core", g, core.bit_count(), rank(core), len(nonzero),
          sorted(weights.items()), both, survival(0, 15))


def tests(P, source, D, k, b):
    """One common injective, order-preserving placement for each tested subset."""
    out = []
    for size in range(min(b, len(source))+1):
        for F in combinations(source, size):
            mask = sum(1 << u for u in F)
            e = set()
            for V in combinations(range(len(P)), size):
                if not all((P[F[i]] < P[F[j]]) == (P[V[i]] < P[V[j]])
                           for i, j in combinations(range(size), 2)):
                    continue
                S = range(-2*k, 2*k+1)
                X = [a for a in S if all(abs(k*(v-u)-D*a) <= D
                                         for u, v in zip(F, V))]
                Y = [a for a in S if all(abs(k*(P[v]-P[u])-D*a) <= D
                                         for u, v in zip(F, V))]
                e.update(product(X, Y))
            assert (0, 0) in e
            out.append((1, mask, frozenset(e)))
            out.append((-1, mask, frozenset((-x, -y) for x, y in e)))
    return out


@lru_cache(None)
def topo(k, forward, backward):
    w = 4*k+1
    size = 2*w
    reach = [1 << i for i in range(size)]
    for x, y in forward:
        reach[x+2*k] |= 1 << (w+y+2*k)
    for x, y in backward:
        reach[w+y+2*k] |= 1 << (x+2*k)
    for i in range(size):
        for j in range(size):
            if (reach[j] >> i) & 1:
                reach[j] |= reach[i]
    # Distinct SCCs have distinct reachable sets. Order them by descending size.
    order = sorted(set(reach), key=lambda z: (-z.bit_count(), z))
    pi = [order.index(z) for z in reach]
    assert pi[2*k] == pi[w+2*k]
    assert all(pi[i] <= pi[j] for i in range(size) for j in bits(reach[i]))
    vals = {}
    for x, y in product(range(-2*k, 2*k+1), repeat=2):
        i, j = x+2*k, w+y+2*k
        h = pi[i] - pi[j]
        assert -8*k-1 <= h <= 8*k+1
        assert (h == 0) == bool(((reach[i] >> j) & (reach[j] >> i)) & 1)
        if h > 0:
            assert (x, y) not in forward
        if h < 0:
            assert (x, y) not in backward
        vals[x, y] = h
    return vals


def tile_rows(P, source, D, k, b):
    info = tests(P, source, D, k, b)
    rows = []
    for i, j in product(range(len(info)), repeat=2):
        f, g = info[i], info[j]
        vals = topo(k, f[2], g[2])
        rows.append((vals, f, g))
    return rows, frozenset.intersection(*(edge for s, _, edge in info if s == 1))

def tile_system(P, D, k, b, q):
    g = defaultdict(list)
    for u in range(len(P)):
        g[u//D, P[u]//D].append(u)
    return [(i//q, j//q, *tile_rows(P, F, D, k, b)) for (i, j), F in sorted(g.items())]


def tag(h, f, g):
    assert h
    return (f if h > 0 else g)[:2]


def routing_stress():
    # Three deliberately overlapping tests per nonempty two-element source set.
    P = (1, 0, 3, 2, 5, 4, 7, 6)
    k, b = 1, 2
    groups = tile_system(P, 2, k, b, 2)
    assert len(groups) == 4
    words = {}
    lists = defaultdict(list)
    for u, (i, j, rows, _) in enumerate(groups):
        for axis, a in product(range(2), (-2, -1, 1, 2)):
            s = (a, 0) if axis == 0 else (0, a)
            ftag = next((tag(v[s], f, g) for v, f, g in rows if v[s]), None)
            if ftag:
                side, T = ftag
                lists[axis, (i, j)[axis], a, side].append((u, T))
    for assignment in product(range(-2, 3), repeat=4):
        output, tags = [], []
        for i, j, rows, _ in groups:
            st = assignment[i], assignment[2+j]
            # Reconstruct the full word by linear superposition of single-band outputs.
            h = tuple(v[st] for v, _, _ in rows)
            assert h == tuple(v[st[0], 0]+v[0, st[1]] for v, _, _ in rows)
            output.append(h)
            if any(h):
                idx = next(t for t, v in enumerate(h) if v)
                tags.append(tag(h[idx], *rows[idx][1:]))
        output = tuple(output)
        assert output not in words or words[output] == tags
        words[output] = tags
    U = 1 << len(P)
    used, trials = 0, 0
    for tags in words.values():
        if not tags:
            continue
        side = 1 if sum(s == 1 for s, _ in tags)*2 >= len(tags) else -1
        subsets = [T for a, T in tags if a == side]
        used += 1
        assert len(subsets)*2 >= len(tags)
        assert all(not x & y for x, y in combinations(subsets, 2))
        actual = Fr(sum(all((X & T) != T for T in subsets) for X in range(U)), U)
        theoretical = Fr(1)
        for T in subsets:
            theoretical *= 1-Fr(1, 1 << T.bit_count())
        assert actual == theoretical and actual**2 <= (1-Fr(1, 1 << b))**len(tags)
        trials += U
    # Check the crossing-list implication on every mask and local active set.
    boundaries = 0
    for items in lists.values():
        for X in range(U):
            hits = {u for u, T in items if (X & T) == T}
            for mask in range(16):
                internal = {u for u, (i, j, _, _) in enumerate(groups)
                            if ((mask >> i) & 1) and ((mask >> (2+j)) & 1)}
                if hits <= internal and (1 << (b+1))*len(hits) >= len(items):
                    assert len(items) <= (1 << (b+1))*len(internal)
                    boundaries += 1
    assert used and trials and boundaries
    print("routing", len(groups), len(groups[0][2]), len(words), used,
          trials, len(lists), boundaries)


def regressions():
    S = range(-2, 3)
    E = frozenset((i, j) for i in S for j in S if i <= j)
    R = frozenset((-i, -j) for i, j in E)
    # One relation is connected, yet the signed graph has multiple SCCs.
    assert topo(1, E, E)[2, 0] == 0 and topo(1, E, R)[2, 0] > 0
    # Reversed arcs can also rejoin forward components: a synthetic relation.
    example = None
    for F in combinations(sorted(set(product(S, S))-{(0, 0)}), 3):
        A = frozenset(set(F) | {(0, 0)})
        B = frozenset((-i, -j) for i, j in A)
        u, v = topo(1, A, A), topo(1, A, B)
        example = next((p for p in product(S, S) if u[p] and not v[p]), None)
        if example:
            break
    assert example is not None
    # Host allowing a three-edge alternating path but no direct edge.
    A = tests((0, 1), [0], 1, 1, 1)[2][2]
    assert (2, -1) not in A and topo(1, A, A)[2, -1] == 0
    # Never replace minus the first rounded shift by independently rounding backwards.
    ties = 0
    for D in range(1, 33):
        for k in range(1, 9):
            for c in range(-D, D+1):
                a = (4*k*c+D)//(2*D)
                b = (-4*k*c+D)//(2*D)
                assert abs(2*(2*k*c-D*a)) <= D  # both directions use this error
                if a != -b:
                    assert abs(2*(2*k*c-D*a)) == D
                    ties += 1
    assert ties
    print("direction, reverse-arc rejoining, half ties", True, bool(example), ties)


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
                if D not in tm:
                    tm[D] = tile_system(P, D, k, b, q)
                groups = tm[D]
                obtained = set()
                for X in W:
                    for z in bits(((1 << m)-1) ^ X):
                        if len(fibers[key[X | (1 << z)]]) == 1:
                            pair = (pre[X][0][z+1], pre[X][1][P[z]+1])
                            assert pair not in obtained
                            obtained.add(pair)
                    for Y in W:
                        count["ordered"] += 1
                        s = [[(4*k*(pre[X][o][g]-pre[Y][o][g])+D)//(2*D)
                              for g in range(0, m, D)] for o in range(2)]
                        transport = True
                        for u, v in zip(bits(X), bits(Y)):
                            for o, w, t in ((0, u, v), (1, P[u], P[v])):
                                assert pre[X][o][w+1] == pre[Y][o][t+1]
                                for site in (w, t):
                                    if abs(k*(t-w)-D*s[o][site//D]) > D:
                                        transport = False
                        if not transport:
                            count["local_error_too_large"] += 1
                            continue
                        count["valid"] += 1
                        for i, j, rows, whole in groups:
                            state = s[0][i], s[1][j]
                            old = bool(topo(k, whole, whole)[state])
                            separate = False
                            for val, f, g in rows:
                                h = val[state]
                                if h:
                                    side, T = tag(h, f, g)
                                    mask = X if side == 1 else Y
                                    assert (mask & T) != T
                                    count["first" if side == 1 else "second"] += 1
                                    separate = True
                            count["separated"] += separate
                            count["new_only"] += separate and not old
                            rev = frozenset((-a, -c) for a, c in whole)
                            count["strict"] += separate and not old and not topo(k, rev, rev)[state]

                            # Full-tile test is present whenever tile size <= b.
                            site_count = sum(u//D == i and P[u]//D == j for u in range(m))
                            if site_count <= b:
                                assert not old or separate
                count["pivots"] += len(obtained)
    assert min(count[k] for k in ("first", "second", "new_only", "strict")) > 0
    print("fibers", sorted(count.items()))


if __name__ == "__main__":
    assert __debug__
    core_experiment()
    routing_stress()
    regressions()
    fiber_models(5)
