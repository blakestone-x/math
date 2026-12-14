"""2806. Exhaustive binary direction and population tests.

Standard library only. Adapted kernel/word routines from 2753.
"""
from collections import Counter, defaultdict
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("enable assertions")


def span(rows):
    space = {0}
    for x in rows:
        space |= {x ^ y for y in space}
    return space


def prod4(u,v):
    # Symmetric formal products on 1,A,B,C, in upper row order.
    i = p = 0
    for a in range(4):
        for b in range(a,4):
            if (u >> a) & (v >> b) & 1:
                p ^= 1 << i
            if a != b and (u >> b) & (v >> a) & 1:
                p ^= 1 << i
            i += 1
    return p


def large_span():
    # Formal products Q on the order-16 diagram, slots
    # 1,y,x,v,u,xy,uv,xv+yu for extra vectors (x,y),(u,v).
    D = []
    for i in range(16):
        a,b,c,d = [(i >> j) & 1 for j in range(4)]
        D.append(sum(t << j for j,t in enumerate(
            [a*b,a*c,b*c,a*d,b*d,c,d,c*d])))
    assert len(span(D)) == 256
    F = {prod4(i,j) for i in range(1,16) for j in range(1,16)}
    assert len(F) == 120
    T = [(i, (1<<i)+(1<<j)+(1<<k), (D[i]^D[j],D[i]^D[k]))
         for i,j,k in combinations(range(3,16),3)]
    disjoint = partial = 0
    for x,y,z in combinations(T,3):
        if x[1]&y[1] or x[1]&z[1] or y[1]&z[1]:
            continue
        disjoint += 1
        H = span(x[2] + y[2] + z[2])
        if len(H) > 16 or 1 in H:
            continue
        q = [min(e ^ r for r in H) for e in D]
        if len({q[w[0]] for w in (x,y,z)} - {0}) < 3:
            continue
        partial += 1
        assert len(H) == 16
        # Choose binary quotient coordinates with first basis member 1.
        which = [0,1]
        for e in q:
            if e not in which:
                which += [e ^ t for t in which]
        assert len(which) == 16
        g = [which.index(e) for e in q]
        # Polarization with 1 and 2 (the axis vectors) gives the
        # two factor coordinates in the quotient. Multiplication must fit.
        req = span(prod4(g[i^1]^g[i],g[i^2]^g[i]) ^ g[i] for i in range(16))
        assert F & req
    print("disjoint triples / dimension-four quotients / compatible",
          disjoint,partial,0)


def prod(a, b):
    # Multiply formal binary linear combinations of 1,A,B.
    # Product slots, in order: 1,A,B,A^2,AB,B^2.
    table = ((1, 2, 4), (2, 8, 16), (4, 16, 32))
    value = 0
    for i in range(3):
        for j in range(3):
            if (a >> i) & (b >> j) & 1:
                value ^= table[i][j]
    return value


def extend(space, universe):
    for x in universe:
        if x not in space:
            yield space | {x ^ y for y in space}


def kernels():
    forbidden = {prod(i, j) for i in range(1, 8) for j in range(1, 8)}
    print("forbidden nonzero products", len(forbidden))
    levels = [{frozenset({0})}]
    for _ in range(3):
        levels.append({T for S in levels[-1] for T in extend(S, range(64))
                       if T.isdisjoint(forbidden)})
    print("kernels by dimension", [len(layer) for layer in levels])
    return set.union(*levels)


base = frozenset({0, 1, 8, 9})


def spaces(T):
    red = {x ^ t: x for x in range(8) for t in T}
    assert len(red) == 8 * len(T)
    q = {u: red.get(prod(u & 7, u >> 3)) for u in range(64)}
    legal = {u for u in q if q[u] is not None}
    assert base <= legal
    layer = {base}
    for d in (2, 3, 4):
        for U in layer:
            yield d, U, q
        if d < 4:
            layer = {V for U in layer for V in extend(U, legal) if V <= legal}


def small_board(T, U):
    # The binary subboard, or both coordinates in the same F4.
    if U == base:
        return True
    for z in range(2, 8):
        if prod(z, z) ^ z ^ 1 in T:
            low = {0, 1, z, z ^ 1}
            if all((u & 7) in low and (u >> 3) in low for u in U):
                return True
    return False


def word(U, q):
    def ordered(P):
        if len(P) == len(U):
            names = {0: 0}
            yield tuple(names.setdefault(q[x], len(names)) for x in P)
        else:
            for u in U:
                if u not in P:
                    yield from ordered(P + [u ^ x for x in P])
    return min(ordered([0, 1, 8, 9]))


def words():
    all_spaces, transferred = Counter(), Counter()
    result = set()
    for T in kernels():
        for d, U, q in spaces(T):
            all_spaces[d] += 1
            if small_board(T, U):
                transferred[d] += 1
            else:
                result.add(word(U, q))
    print("kernel-space pairs by dimension", sorted(all_spaces.items()))
    print("transferred pairs by dimension", sorted(transferred.items()))
    print("remaining words by order", sorted(Counter(map(len, result)).items()))
    return result


def supports(Q):
    for mask in range(1 << (len(Q) - 3)):
        B = (0, 1, 2) + tuple(i for i in range(3, len(Q))
                              if (mask >> (i-3)) & 1)
        if len(span(B)) == len(Q):
            yield B


def directions(B, Q):
    D = defaultdict(set)
    for i, j in combinations(B, 2):
        color = Q[i ^ j]
        if color:
            D[color].add(i ^ j)
    return D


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


def marked_test(E):
    deg = Counter(z for edge in E for z in edge)
    h = sum(r>=2 for r in deg.values())
    a = sum(deg[i]>=2 and deg[j]>=2 for i,j in E)
    assert a <= h


def powers(k,total):
    if k == 1:
        yield (total,)
    else:
        for i in range(1,total-k+2):
            for tail in powers(k-1,total-i):
                yield (i,)+tail


def population(Q,B,D,E,d,tally):
    colors = [0]+sorted(D)
    N = {(x,c): [y for y in B if Q[x ^ y] == c] for x in B for c in D}
    E[0] = [(i,j) for i,j in combinations(B,2) if not Q[i ^ j]]
    for labels in powers(len(colors),10):
        T = dict(zip(colors,labels))
        if min(T[c] for c in D)<2:
            continue
        tally[0] += 1
        assert T[0] <= 4
        M = (0,3,5,7,9)[T[0]]
        high = {x: M for x in B}
        for x in B:
            for c in D:
                if len(N[x,c]) >= 2:
                    high[x] = min(high[x], T[c]**2)
        if sum(high.values()) < 21:
            continue
        for sizes in product(*(range(1,high[x]+1) for x in B)):
            n = sum(sizes)
            if n < 21:
                continue
            A = dict(zip(B,sizes))
            if any(A[x]+A[y]>M for x,y in E[0]):
                continue
            tally[1] += 1
            internal = sum(i*(i-1)//2 for i in sizes)
            if any(sum(A[x]*A[y] for x,y in E[c]) + (internal if c==0 else 0) <
                   T[c]*(n+1) - (n-3)*(c==d) for c in T):
                continue
            tally[2] += 1
            # Two distances across a cell versus the union of its neighbors.
            if any(min(m,l)>=2 and m*l>20 for x in B for c in D if T[c]==2
                   for m,l in [(A[x],sum(A[y] for y in N[x,c]))]):
                continue
            raise AssertionError((Q,B,d,T,A))


def search():
    raw = short = blocks = 0
    tally = [0,0,0]
    cases = Counter()
    for Q in sorted(words()):
        for B in supports(Q):
            raw += 1
            D = directions(B,Q)
            if sum(len(A)<=2 for A in D.values()) >= 2:
                continue
            short += 1
            E = {c:[(i,j) for i,j in combinations(B,2) if Q[i^j] == c] for c in D}
            forced = {c for c in D if all_complete(E[c])}
            if len(forced) >= 2:
                continue
            assert len(forced) == 1 and len(D)>=3
            d, = forced
            blocks += 1
            for c in D:
                if c!=d:
                    marked_test(E[c])
            cases[len(B),len(D)] += 1
            population(Q,B,D,E,d,tally)
    print('supports / short-direction / complete blocks',raw,short,blocks)
    print('terminals by (cells, root colors)',sorted(cases.items()))
    print('label assignments / populations / pair counts / final',*tally,0)


if __name__ == '__main__':
    large_span()
    search()
