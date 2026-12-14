"""Elbows and repeated cells in the split F_16 diagram."""
from collections import Counter,defaultdict
from functools import lru_cache
from itertools import combinations


def mul(a,b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        a <<= 1
        if a & 16:
            a ^= 19
        b >>= 1
    return z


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
            raise AssertionError(('surviving population',B,T,D,P))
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


def gate(B, colors, stats):
    roots = sorted(set(colors)-{0})
    k = len(roots)
    E = defaultdict(list)
    for (i,j),c in zip(combinations(B,2), colors, strict=True):
        E[c].append((min(i,j),max(i,j)))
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
    if k+len(R)-int(not S)+1>10:
        return
    stats[k,'budget'] += 1

    C = [0]+roots
    for t in assignments(k):
        if sum(z*(z-1) for z in t)<8:
            continue
        T = dict(zip(C,t,strict=True))
        if any(T[c]==1 for c in S):
            continue
        forced = S | {c for c in R if T[c]==1}
        if len(forced)>1:
            continue
        if any(T[c]<=2 and one_complete_bipartite(B,E[c]) for c in roots):
            continue
        stats[k,'labels'] += 1
        assert 1 <= t[0] <= 4
        m = (0,3,5,7,9)[t[0]]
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


def run():
    for a in range(1,16):
        assert {mul(a,b) for b in range(16)}==set(range(16))
    F4 = {0,1,6,7}
    assert F4=={a for a in range(16) if mul(mul(a,a),mul(a,a))==a}
    Q = [mul(z&15,z>>4) for z in range(256)]
    base = (0,1,16)
    small = {a+16*b for a in F4 for b in F4}
    masks = [sum(1<<i for i in range(256) if Q[i]==c) for c in range(16)]
    bit = [1<<i for i in range(256)]
    stats = Counter()
    keys = 'lists supports exact directions complete budget labels caps multiplicity'.split()
    print("k",*keys,"left")
    for k in range(1,7):
        seen = set()
        for tail in combinations(range(2,16),k-1):
            C = frozenset((0,1)+tail)
            if C in seen:
                continue
            D = C
            for _ in range(4):
                seen.add(D)
                D = frozenset(mul(a,a) for a in D)
            if C<=F4:
                continue
            stats[k,'lists'] += 1
            roots = [masks[c] for c in C if c]
            U = sorted((x for x in range(256) if x not in base and
                        all(Q[x^z] in C for z in base)), key=lambda x:(x in small,x))
            links = [[j for j in range(i+1,len(U)) if Q[x^U[j]] in C]
                     for i,x in enumerate(U)]
            adj = [sum(1<<j for j in row) for row in links]

            def visit(B, pool, directions):
                stats[k,'supports'] += 1
                counts = [(directions & m).bit_count() for m in roots]
                if min(counts)>0:
                    stats[k,'exact'] += 1
                    if sum(x<=2 for x in counts)<=1:
                        stats[k,'directions'] += 1
                        gate(B,tuple(Q[x^y] for x,y in combinations(B,2)),stats)
                while pool:
                    b = pool & -pool
                    pool ^= b
                    i = b.bit_length()-1
                    x = U[i]
                    visit(B+(x,),pool & adj[i],
                          directions | sum(bit[x^z] for z in B))

            for i,x in enumerate(U):
                if x not in small:
                    visit(base+(x,),adj[i],
                          bit[1]|bit[16]|bit[17]|sum(bit[x^z] for z in base))
        print(k,*(stats[k,key] for key in keys),0,flush=True)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    run()
