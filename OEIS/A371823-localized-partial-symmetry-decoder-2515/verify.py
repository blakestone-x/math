"""Finite diagnostics, Python 3.10+. The theorem constants are analytic."""
from collections import defaultdict
from itertools import permutations
from math import ceil


def is_map(order, phi):
    p, v = order
    if len(set(phi.values())) != len(phi):
        return False
    return all(all(P[phi[x]] < P[phi[y]] for x, y in zip(keys, keys[1:]))
               for P in (p, v) for keys in [sorted(phi, key=P.__getitem__)])


def maximal(order, phi):
    P = order[0]
    targets = set(phi.values())
    return all(not is_map(order, {**phi, x: y})
               for x in P if x not in phi for y in P if y not in targets)


def counts(P, selected):
    A = [0]
    for x in P:
        A.append(A[-1] + int(x in selected))
    return A


def components(order, phi):
    arcs = {}
    for x, y in phi.items():
        if x != y:
            arcs[x] = {z for P in order for z in P if
                       (P[x]-P[z])*(P[y]-P[z]) <= 0}
    while arcs:
        _, S = arcs.popitem()
        while True:
            x = next((x for x, Q in arcs.items() if Q & S), None)
            if x is None:
                break
            S |= arcs.pop(x)
        yield S


def code(order, phi, B, close, L, T, full=False):
    # Compressed-order decoder. The rescaled diagnostics use smaller blocks.
    D, I = set(phi), set(phi.values())
    m = len(order[0])
    k = m - len(D)
    raw = [[counts(P, mask) for P in order] for mask in (D, I)]
    samples = [[tuple(x for x in P if x not in mask)[L-1::L] for P in order]
               for mask in (D, I)]
    approx = [[None, None], [None, None]]
    for i in (0, 1):
        for j, P in enumerate(order):
            c = counts(P, set(samples[i][j]))
            approx[i][j] = [g - L*u for g, u in enumerate(c)]
            assert all(0 <= v-w < L for v, w in zip(approx[i][j], raw[i][j], strict=True))

    A, C = approx
    MD, MI = set(), set(close)
    flags = 0
    for j, P in enumerate(order):
        low = [u for u in range(0, m-T+1, T) if C[j][u+T]-C[j][u] <= 4*L]
        assert all(raw[1][j][u+T]-raw[1][j][u] <= 5*L for u in low)
        cc = {C[j][u] for u in low}
        flags += len(low)
        WD = {c+r for c in cc for r in range(-5*L, 5*L+1)}
        WI = {c+r for c in cc for r in range(-4*L, 4*L+1)}
        if j == 0:
            WD.update(C[j][P[y]]+r for y in close for r in range(-L, L+1))
        MD.update(x for x in P if A[j][P[x]] in WD)
        MI.update(y for y in P if C[j][P[y]] in WI)
    J = MI & I
    F = {x for x in D if phi[x] in J}
    assert F <= MD
    assert len(J) <= flags*(10*L+1) + len(close)
    assert len(MD & D) <= flags*(12*L+1) + (4*L+1)*len(close)

    # Reconstruct the candidate graph only from sorted marked subsets and counts.
    p, v = order
    out = dict(zip(sorted(F, key=p.__getitem__), sorted(J, key=p.__getitem__), strict=True))
    index = defaultdict(list)
    for y in set(p) - MI:
        index[C[0][p[y]], C[1][v[y]]].append(y)
    for x in set(p)-F:
        targets = [y for a in range(1-L, L) for b in range(1-L, L)
                   for y in index.get((A[0][p[x]]+a, A[1][v[x]]+b), ())]
        assert len(targets) <= 1
        if targets:
            out[x] = targets[0]
    assert all(out[x] == y for x, y in phi.items())
    if full:
        # Exact independence and maximality; cover all domains in this code graph.
        sources = list(out)
        cover = set()
        for mask in range(1 << len(sources)):
            A0 = {x: out[x] for i, x in enumerate(sources) if mask >> i & 1}
            if len(A0) != m-k or not is_map(order, A0):
                continue
            if any(is_map(order, {**A0, x: out[x]}) for x in out if x not in A0):
                continue
            H = sum(1 << x for x in A0)
            W = H
            while True:
                cover.add(W)
                if W == 0:
                    break
                W = (W-1) & H
        assert (sum(1 << x for x in phi)) in cover
        assert (len(cover)**3) * (4**k) <= (1 << (3*m)) * (3**k)
    return flags, len(J), k


def region(order, phi, S, B, close):
    m, s, k = len(order[0]), len(S), len(order[0])-len(phi)
    h = (B*s+k-1)//k
    blocks = []
    marker = set()
    for j, P in enumerate(order):
        sites = tuple(P)
        a, b = [counts(P, C) for C in (phi, set(phi.values()))]
        Z = [g for g in range(m+1) if a[g] == b[g]]
        omitted = []
        for u, v in zip(Z, Z[1:]):
            if v-u == 1:
                continue
            segment = set(sites[u:v])
            assert segment <= S
            if any(2*abs(P[x]-P[phi[x]]) >= B for x in segment if x in phi):
                d = max(v-u-(a[v]-a[u]), v-u-(b[v]-b[u]))
                assert 2*d >= B
                omitted.append(d)
                marker.update((j, g//h) for g in range(u, v))
        assert sum(omitted) <= k
    assert len(marker)*B <= 18*k
    def enlarge(G):
        return {x for P in order for x in P if any(abs(P[x]-P[y]) <= B for y in G)}
    buf = enlarge(close)
    blocks = [enlarge(tuple(order[j])[a*h:(a+1)*h]) for j, a in marker]
    assert S <= set.union(buf, *blocks)
    groups = []
    while blocks:
        C = blocks.pop()
        while True:
            i = next((i for i, E in enumerate(blocks) if C & E), None)
            if i is None:
                break
            C |= blocks.pop(i)
        groups.append(C)
    assert len(groups) <= 1 or all(C & buf for C in groups)


def test(p):
    n = len(p)
    pos = {x: i+1 for i, x in enumerate(p)}
    order = pos, {i: i+1 for i in range(n)}
    b = min(abs(pos[x]-pos[y])+abs(x-y) for x, y in permutations(p, 2))
    masks = defaultdict(list)
    for M in range(1 << n):
        X = tuple(x for x in p if M >> x & 1)
        a = tuple((M & ((1 << x)-1)).bit_count() for x in X)
        masks[a].append(X)
    maps = restricted = crossings = 0
    for F in masks.values():
        for X, Y in permutations(F, 2):
            phi = dict(zip(X, Y, strict=True))
            if not maximal(order, phi):
                continue
            maps += 1
            for S in components(order, phi):
                sub = {x: phi[x] if x in S else x for x in p if x not in S or x in phi}
                assert is_map(order, sub) and maximal(order, sub) and set(phi) <= set(sub)
                restricted += 1
                for P in order:
                    for g in range(n+1):
                        old = {x for x, y in phi.items() if (P[x] <= g) != (P[y] <= g)}
                        if old & S:
                            assert old <= S
                            assert len(old) <= n - len(sub)
                            crossings += 1
                for B in (b, b+1):
                    close = {x for x, y in permutations(p, 2) if
                             abs(pos[x]-pos[y])+abs(x-y) < B}
                    region(order, sub, S, B, close)
                    code(order, sub, B, close, 1, 1, True)
    return 1, maps, restricted, crossings


def grid(q):
    # Entire-row translation on the transpose grid.  Actual scaled T>=8L.
    p = {x: x+1 for x in range(q*q)}
    v = {x: (x % q)*q + x//q + 1 for x in range(q*q)}
    v = dict(sorted(v.items(), key=lambda kv: kv[1]))
    phi = {x: x+q for x in range(q*(q-1))}
    return code((p, v), phi, q+1, set(), q//128, q//16)


print('n hosts maximal_maps component_maps crossed_gaps')
for n in range(2, 6):
    print(n, *(sum(c) for c in zip(*(test(p) for p in permutations(range(n))), strict=True)))
print('q flags marked omissions')
for q in (128, 256, 384):
    print(q, *grid(q))
