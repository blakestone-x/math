"""2851: small-support elimination at five binary dimensions."""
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


def product(a, b, w):
    # Formal binary monomials in upper-triangle order; the low row is 1 times W.
    z = 0
    bit = 1
    for i in range(w):
        for j in range(i,w):
            if (a >> i) & (b >> j) & 1:
                z ^= bit
            if i != j and (a >> j) & (b >> i) & 1:
                z ^= bit
            bit <<= 1
    return z


def formal(w, C):
    q = 1<<w
    P = {product(i,j,w)for i in range(1,q)for j in range(i,q)}
    assert len(P) == q*(q-1)//2
    base = (0,1,q)
    D = [product(x&(q-1),x>>w,w)for x in range(q*q)]

    @lru_cache(maxsize=32768)
    def extend(T,v):
        if v in T:
            return T
        if any(x^v in P for x in T):
            return None
        return T | {x^v for x in T}

    # Candidate cell and the relation imposing its color to the origin.
    pos = sorted((x, D[x] ^ z) for x in range(q*q) if x not in base for z in C
                 if (z ^ (x & (q-1))) in C and (z ^ (x >> w)) in C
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
        H = span(sites)
        if len(H) == 32:
            colors = tuple(next(z for z in C if (z ^ D[x ^ y]) in T)
                           for x, y in combinations(sites, 2))
            if set(colors) == C:
                yield sites, colors
            choices = [(x,r) for x,r in choices if x in H]
        feasible = [(x, eq, ext) for x, eq in choices
                    if (ext := attach(T, B, x, eq))]
        for i, (x, eq, ext) in enumerate(feasible):
            rest = [(y, r) for y, r, _ in feasible[i+1:] if x != y and rel[x ^ y]]
            for U in ext:
                yield from visit(U, B + (x,), rest)

    yield from visit(frozenset({0}), (), pos)


def one_complete_bipartite(B, E):
    a, b = E[0]
    X = {x for x in B if (min(x, b), max(x, b)) in E}
    Y = {y for y in B if (min(y, a), max(y, a)) in E}
    return X.isdisjoint(Y) and set(E) == {
        (min(x, y), max(x, y)) for x in X for y in Y}


def all_complete(E):
    # Check every nontrivial component separately.
    while E:
        C = set(E[0])
        while True:
            old = set(C)
            for edge in E:
                if not C.isdisjoint(edge):
                    C.update(edge)
            if old == C:
                break
        if not one_complete_bipartite(C, [e for e in E if e[0] in C]):
            return False
        E = [e for e in E if e[0] not in C]
    return True



def bipartite(B, edges):
    adj = {x: [] for x in B}
    for i,j in edges:
        adj[i].append(j)
        adj[j].append(i)
    part = {}
    for x in B:
        if x in part:
            continue
        part[x] = 0
        todo = [x]
        while todo:
            z = todo.pop()
            for y in adj[z]:
                if y not in part:
                    part[y] = part[z] ^ 1
                    todo.append(y)
                elif part[y] == part[z]:
                    return False
    return True


@lru_cache(None)
def assignments(k):
    return [tuple(b-a for a,b in zip((0,)+P, P+(10,)))
            for P in combinations(range(1,10), k)]


def populations(B, C, T, D, E, L, m, U):
    """Exhaust positive cell populations below U; retain actual n in tests."""
    order = sorted(B, key=lambda i: (U[i],-len(L[0][i])))
    P = {}

    def dfs(at, total, remain):
        if total + remain < 21:
            return
        if at == len(B):
            for c in C:
                pairs = sum(P[i]*P[j] for i,j in E[c])
                if not c:
                    pairs += sum(y*(y-1)//2 for y in P.values())
                if pairs < T[c]*(total+1) - (total-3)*(D==c):
                    return
            raise AssertionError(("unexcluded population", B,T,D,P))
        i = order[at]
        cap = U[i]
        for j in L[0][i]:
            if j in P:
                cap = min(cap, m-P[j])
        for c in C[1:]:
            if T[c] > 2:
                continue
            # Compare with a lower bound on total neighbors, not their cell count.
            nb = sum(P.get(j,1) for j in L[c][i])
            if nb >= 2:
                if T[c] == 1:
                    cap = min(cap, 2 if nb == 2 else 1)
                else:
                    cap = min(cap, max(1,20//nb))
        remaining = remain - U[i]
        for x in range(max(1, 21-total-remaining),cap+1):
            P[i] = x
            dfs(at+1, total+x, remaining)
            del P[i]

    dfs(0, 0, sum(U.values()))


def gate(B, colors, stats, w):
    roots = sorted(set(colors)-{0})
    k = len(roots)
    stats[k,'total'] += 1
    directions = defaultdict(set)
    E = defaultdict(list)
    for (i,j),c in zip(combinations(B,2), colors, strict=True):
        directions[c].add(i^j)
        E[c].append((min(i,j),max(i,j)))
    if sum(len(directions[c])<=2 for c in roots)>1:
        return
    stats[k,'directions'] += 1
    S = {c for c in roots if all_complete(E[c])}
    if len(S)>1:
        return
    stats[k,'complete'] += 1

    # All colors in R would force rarity if they had a single label.
    R = set()
    L = defaultdict(lambda: defaultdict(set))
    for c,G in E.items():
        for i,j in G:
            L[c][i].add(j)
            L[c][j].add(i)
        if c:
            high = {i for i in B if len(L[c][i])>1}
            r = sum(i in high and j in high for i,j in G)
            if r <= len(high):
                R.add(c)
    deep = 2 if w==3 else 1
    if k+len(R)-int(not S)+deep>10:
        return
    stats[k,'budget'] += 1

    # Every smaller subunion lies within one maximal test for its label bound.
    cuts = []
    for j in range(4,0,-1):
        for A in combinations(roots,j):
            if any(set(A)<=set(T) for T in cuts):
                continue
            if bipartite(B,sum((E[c] for c in A),[])):
                if j==4:
                    return
                cuts.append(A)
    C = [0]+roots
    for t in assignments(k):
        if t[0]<deep or sum(z*(z-1) for z in t)<7:
            continue
        T = dict(zip(C,t,strict=True))
        if any(T[c]==1 for c in S):
            continue
        forced = S | {c for c in R if T[c]==1}
        if len(forced)>1:
            continue
        if any(sum(T[c] for c in A)>3 for A in cuts):
            continue
        if any(T[c]<=2 and one_complete_bipartite(B,E[c]) for c in roots):
            continue
        stats[k,'labels'] += 1
        assert 1 <= t[0] <= 6
        m = (0,3,5,7,9,9,9)[t[0]]
        U = {x: min([m]+[T[c]**2 for c in roots if len(L[c][x])>1])
             for x in B}
        for x in B:
            if L[0][x]:
                U[x] = min(U[x], 1 if t[0]==1 else m-1)
        if sum(U.values()) < 21:
            continue
        stats[k,'caps'] += 1
        for D in forced or C:
            if any(22*T[c]-18*(D==c) > sum(U[i]*U[j] for i,j in E[c])
                   + (not c)*sum(y*(y-1)//2 for y in U.values()) for c in C):
                continue
            stats[k,'multiplicity'] += 1
            populations(B,C,T,D,E,L,m,U)


def report(w, name, boards):
    h = Counter()
    for B,C in boards:
        gate(B,C,h,w)
    for k in range(3,6):
        if h[k,'total']:
            print(name, k, *(h[k,s] for s in columns), 0, flush=True)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    columns = 'total directions complete budget labels caps multiplicity'.split()
    print('case k', *columns, 'left', flush=True)
    report(3, 'W3', f8_boards())
    for c in [0,3,6,7,14,15]:
        report(4, 'W4-'+str(c), formal(4,{0,1,2,4,8,c}))
    report(5, 'W5', formal(5,{0,1,2,4,8,16}))
