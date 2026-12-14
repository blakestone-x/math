"""Finite checks for the two-order excursion cutoff; Python >= 3.10."""
from collections import defaultdict
from itertools import combinations, permutations


def through(p):
    a = [0]
    for x in p:
        a.append(a[-1] | (1 << x))
    return a


def prepare(p):
    n = len(p)
    pos = [p.index(i) for i in range(n)]
    gaps = through(p) + through(range(n))
    spans = [[sum(1 << w for w in p if
                  (x-w)*(z-w) <= 0 or (pos[x]-pos[w])*(pos[z]-pos[w]) <= 0)
              for z in range(n)] for x in range(n)]
    return pos, gaps, spans


def discrepancy(A, B, gaps):
    return max(abs((A & g).bit_count() - (B & g).bit_count()) for g in gaps)


def verify_pair(p, info, X, Z):
    pos, gaps, spans = info
    A, B = sum(1 << x for x in X), sum(1 << z for z in Z)
    K = discrepancy(A, B, gaps)
    moves = [(x, z) for x, z in zip(X, Z, strict=True) if x != z]
    S = [spans[x][z] for x, z in moves]
    for g in gaps:
        deltas = [int(bool(g >> x & 1)) - int(bool(g >> z & 1)) for x, z in moves]
        assert abs(sum(deltas)) == sum(map(abs, deltas)) <= K
    assert all((s & A).bit_count() <= 2 * K + 2 for s in S)
    assert max(sum(s >> i & 1 for s in S) for i in p) <= 2 * K + 2
    return K, moves, S


def small(p):
    n = len(p)
    info = prepare(p)
    by_type = defaultdict(list)
    words, types = [], []
    for M in range(1 << n):
        X = [i for i in p if M >> i & 1]
        a = tuple((M & ((1 << i) - 1)).bit_count() for i in X)
        by_type[a].append(M)
        words.append(X)
        types.append(a)
    total = closed = pivots = 0
    for F in by_type.values():
        for A, B in permutations(F, 2):
            K, moves, S = verify_pair(p, info, words[A], words[B])
            total += 1
            for mask in range(1, 1 << len(moves)):
                take = [i for i in range(len(moves)) if mask >> i & 1]
                if any(S[i] >> x & 1 for i in take
                       for j, (x, _) in enumerate(moves) if j not in take):
                    continue
                new = (A & ~sum(1 << moves[i][0] for i in take)) | sum(
                       1 << moves[i][1] for i in take)
                assert types[new] == types[A] and new != A
                assert discrepancy(A, new, info[1]) <= K
                assert new & ~A & ~B == 0
                closed += 1
            for z in p:
                if not A >> z & 1 and len(by_type[types[A | (1 << z)]]) == 1:
                    assert any(s >> z & 1 for s in S)
                    pivots += 1
    return 1, total, closed, pivots


def gather(p, info, X, Z):
    K, moves, S = verify_pair(p, info, X, Z)
    assert K == 2 and len(moves) >= 4 * (K + 1)
    for root in range(len(S)):
        reached = {root}
        stack = [root]
        while stack:
            i = stack.pop()
            for j, (x, _) in enumerate(moves):
                if j not in reached and S[i] >> x & 1:
                    reached.add(j)
                    stack.append(j)
        assert len(reached) == len(S)
    tested = 0
    for z in set(Z) - set(X):
        L = 4 * (K + 1)
        J = [next(i for i, s in enumerate(S) if s >> z & 1)]
        W = S[J[0]]
        while len(J) < L:
            j = next(j for j, s in enumerate(S) if j not in J and s & W)
            J.append(j)
            W |= S[j]
        r, s = min(S[j].bit_count() for j in J), max(S[j].bit_count() for j in J)
        assert W >> z & 1 and W.bit_count() >= max(2*r, s)
        assert 4 * W.bit_count() >= 6*r + s
        tested += 1
    return tested


def families(n):
    # Family A: inversion path. Check all length 2n-2 and 2n-1 masks.
    raw = [j for i in range(n) for j in (2*i+3, 2*i)]
    order = sorted(raw)
    p = [order.index(x) for x in raw]
    A = p[:-2]
    def pattern(q):
        rank = {v: i for i, v in enumerate(sorted(q))}
        return tuple(rank[x] for x in q)
    a = pattern(A)
    assert sum(pattern(q) == a for q in combinations(p, len(p)-2)) == 2
    assert len({pattern(q) for q in combinations(p, len(p)-1)}) == len(p)
    t = gather(p, prepare(p), A, p[2:])
    # Family B: two disjoint increasing masks. Check cross comparisons and slots.
    x = [2*i for i in range(n)]
    z = [2*i+1 for i in range(n)]
    word = [x[0]] + [w for i in range(1, n) for w in (x[i], z[i-1])] + [z[-1]]
    order = [w ^ 1 for w in word]
    p = [order.index(w) for w in word]
    a, b = [[order.index(w) for w in u] for u in (x, z)]
    assert all(((u-v)*(p.index(u)-p.index(v)) > 0) == (abs(i-j) >= 2)
               for i, u in enumerate(a) for j, v in enumerate(b))
    slots = lambda M, w: (sum(p.index(u) < p.index(w) for u in M), sum(u < w for u in M))
    assert len({slots(a, w) for w in b} | {slots(b, w) for w in a}) == 2*n
    return n, t, gather(p, prepare(p), a, b)


print('n hosts ordered_equal_pairs closed_submoves pivot_alternative_triples')
for n in range(1, 7):
    print(n, *(sum(c) for c in zip(*(small(p) for p in permutations(range(n))), strict=True)))
print('parameter inversion_path_roots disjoint_roots')
for n in [12, 16, 24, 32, 48, 64]:
    print(*families(n))
