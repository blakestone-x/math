"""Small exact diagnostics. These are not the proof of asymptotic rates."""
from itertools import permutations, combinations
from collections import defaultdict

if not __debug__:
    raise SystemExit("Run without -O: tests require assertions.")


def type_of(p, mask):
    a = [v for i, v in enumerate(p) if mask >> i & 1]
    return tuple(sum(w < v for w in a) for v in a)


def fibers(p):
    ans = defaultdict(list)
    for mask in range(1 << len(p)):
        ans[type_of(p, mask)].append(mask)
    return ans


def prefix(mask, gap):
    return (mask % (1 << gap)).bit_count()


def score(p, groups):
    m = len(p)
    types = set(groups)
    W = T = 0
    for g in range(m+1):
        inc = len(fibers(p[:g]+(m,)+p[g:])) - 2*len(types)
        ranks = old = 0
        for a, group in groups.items():
            R = {prefix(x, g) for x in group}
            ranks += len(R)-1
            old += sum(a[:r]+(len(a),)+a[r:] in types for r in R)
        assert inc == ranks-old
        W += ranks
        T += max(inc, 0)
    assert 0 <= T <= W
    return W, T


def valid(img, p):
    if len(set(img.values())) != len(img):
        return False
    for i, j in combinations(img, 2):
        a, b = img[i], img[j]
        if (i < j) != (a < b) or (p[i] < p[j]) != (p[a] < p[b]):
            return False
    return True


def guard(p, group, chosen, width=2):
    """All ordered pairs in a fiber, given an arbitrary unsafe-gap set."""
    n = len(p)
    S = {x for x in range(n) if x in chosen or x+1 in chosen}
    outside = set(range(n))-S
    checks = {g for g in range(n+1) if ((g-1 in S) != (g in S))}
    V = set(S)
    lists = []
    for x in S:
        for s in (-1, 1):
            labels = sorted((w for w in outside if s*(p[w]-p[x]) > 0),
                            key=lambda w: s*p[w])[:width]
            V.update(labels)
            if len(labels) == width:
                lists.append(labels)
            for w in labels:
                checks.update((w, w+1))
    assert not (checks & chosen)
    if any(len({prefix(x, g) for x in group}) != 1 for g in checks):
        return (0, 0, 0)
    used = short = forced = 0
    for X, Y in permutations(group, 2):
        if not any(prefix(X, j) != prefix(Y, j) for j in chosen):
            continue
        if any(not any(X >> v & 1 for v in labels) for labels in lists):
            continue
        A = [v for v in range(n) if X >> v & 1]
        C = [v for v in range(n) if Y >> v & 1]
        M = dict(zip(A, C))
        assert valid(M, p)
        img = {v: M[v] if v in S else v for v in A}
        for v in range(n):
            if v not in V:
                img[v] = v
        assert valid(img, p) and any(i != j for i, j in img.items())
        # Greedily extend to a maximal partial symmetry. Incompatibility
        # with the current matching persists when further pairs are added.
        for i in range(n):
            if i in img:
                continue
            for j in range(n):
                if j in img.values():
                    continue
                enlarged = dict(img)
                enlarged[i] = j
                if valid(enlarged, p):
                    img = enlarged
                    break
        k = n-len(img)
        breadth = min(j-i+abs(p[i]-p[j]) for i, j in combinations(range(n), 2))
        assert 2*k >= breadth and valid(img, p)
        assert all(img.get(u) == u for u in range(n) if u not in V)
        used += 1
        short += int(len(V) < n)
        forced += int(any(v not in A and v not in V for v in range(n)))
    return used, short, forced


def small():
    print("m hosts W_sum T_sum localized proper_region missing_identity_added")
    for n in range(2, 6):
        count = W = T = done = proper = forced = 0
        for p in permutations(range(n)):
            count += 1
            groups = fibers(p)
            w, t = score(p, groups)
            W += w
            T += t
            for group in groups.values():
                if len(group) < 2:
                    continue
                for bits in range(1, 1 << (n-1)):
                    chosen = {j for j in range(1, n) if bits >> (j-1) & 1}
                    u, v, a = guard(p, group, chosen)
                    done += u
                    proper += v
                    forced += a
        print(n, count, W, T, done, proper, forced)


def graphs():
    # Five host sites; v of them have a candidate pair, 0 <= v <= 5.
    n = 5
    cases = checks = 0
    for v in range(n+1):
        edges = [(1 << i) | (1 << j) for i, j in combinations(range(v), 2)]
        for bits in range(1 << len(edges)):
            graph = [e for i, e in enumerate(edges) if bits >> i & 1]
            indep = [S for S in range(1 << v) if all(S & e != e for e in graph)]
            maxes = [S for S in indep
                     if not any(S != I and S & I == S for I in indep)]
            for k in range(n+1):
                family = [I for I in maxes if n-I.bit_count() == k]
                if not family:
                    continue
                num = sum(any(S & I == S for I in family) for S in range(1 << n))
                assert num**3 * 4**k <= (1 << n)**3 * 3**k
                checks += 1
            cases += 1
    print(f"Candidate graphs: {cases}, nonempty omission classes: {checks}")


def decoder(q):
    # q by q grid. Translate each column except the last one right by
    # one; every target column except the first is used. Scaled l,T.
    n = q*q
    l, T = q//128, q//8
    X = list(range(n))
    Y = sorted(X, key=lambda x: (x % q, -(x // q)))
    orders = [X, Y]
    img = {x: x+q for x in X if x < n-q}
    I = set(img.values())
    M_I, M_D = set(), set()
    A, C = [], []
    for order in orders:
        def approx(kept):
            omitted = 0
            counts = [0]
            by_site = [0]*n
            for j, u in enumerate(order, start=1):
                omitted += int(u not in kept)
                val = j-l*(omitted//l)
                assert 0 <= val-(j-omitted) < l
                counts.append(val)
                by_site[u] = val
            return counts, by_site
        _, a = approx(img)
        c_gap, c = approx(I)
        A.append(a)
        C.append(c)
        flagged = {c_gap[j] for j in range(0, n-T+1, T)
                   if c_gap[j+T]-c_gap[j] <= 4*l}
        M_I.update(u for u in X if any(abs(c[u]-j) <= 4*l for j in flagged))
        M_D.update(u for u in X if any(abs(a[u]-j) <= 5*l for j in flagged))
    marked = I & M_I
    forced = {u for u in img if img[u] in marked}
    assert forced <= M_D and all(img[u] == y
                                  for u, y in zip(sorted(forced), sorted(marked)))
    cand = defaultdict(list)
    for v in X:
        if v not in M_I:
            cand[C[0][v]].append(v)
    for u in X:
        possible = [v for t in range(A[0][u]-l+1, A[0][u]+l) for v in cand[t]
                    if abs(A[1][u]-C[1][v]) < l]
        assert len(possible) <= 1
        if u in img:
            assert all(abs(a[u]-c[img[u]]) < l for a, c in zip(A, C))
            if u not in forced:
                assert possible == [img[u]]
    print(f"Grid q={q}: domain {len(img)}, sampled stride {l}, "
          f"marked true pairs {len(forced)}")


if __name__ == "__main__":
    small()
    graphs()
    for side in (128, 256, 384):
        decoder(side)
