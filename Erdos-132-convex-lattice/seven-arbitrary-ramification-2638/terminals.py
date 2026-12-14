"""Exact terminal checks: large stripes, diameter exceptions and red-rich cliques."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product, permutations
from fractions import Fraction


def bits(x):
    while x:
        b = x & -x
        yield b.bit_length()-1
        x ^= b


def decode(i):
    return i//49 % 7, i % 7, i//343, i//7 % 7


T = [decode(i) for i in range(2401)]
code = {(c, d): pow(c, 7, 49)*(1+7*d) % 49
        for c, d in product(range(1, 7), range(7))}
flat = sum(1 << code[c, 6] for c in range(1, 7))


def prepare():
    # Same indexing as cliques.cpp. Zero = coincident residue.
    table = []
    base = [pow(c, 7, 49) for c in range(7)]
    for x, y, u, v in T:
        row = bytes((base[((x-a)**2+(y-b)**2) % 7] + 14*((x-a)*(u-i)+(y-b)*(v-j))) % 49
                    for a, b, i, j in T)
        table.append(row)
    return table


def graph(m):
    allowed = [m >> i & 1 for i in range(49)]
    P = [i for i in range(2401) if allowed[D[0][i]] and allowed[D[49][i]]]
    A = [sum(1 << j for j, p in enumerate(P) if allowed[D[i][p]]) for i in P]
    return P, A


def maximal(P, A, colored, target, required):
    # Maximal cliques including the two anchors with at least
    # 'target' colored extra sites, one of them in 'required'.
    def rec(S, R, X):
        f = target-(S & colored).bit_count()
        if (R & colored).bit_count() < f or not ((R | S) & required):
            return
        while True:
            old = R
            for j in bits(R):
                if (A[j] & R & colored).bit_count() + (colored >> j & 1) < f:
                    R &= ~(1 << j)
            if (R & colored).bit_count() < f:
                return
            if R == old:
                break
        if not R:
            if not X:
                yield S
            return
        j = max(bits(R | X), key=lambda i: (A[i] & R).bit_count())
        for i in bits(R & ~A[j]):
            yield from rec(S | 1 << i, R & A[i], X & A[i])
            R &= ~(1 << i)
            X |= 1 << i
            if (R & colored).bit_count() < f:
                return

    return rec(0, (1 << len(P))-1, 0)


def anchored(P, A, size):
    allbits = (1 << len(P))-1
    for V in maximal(P, A, allbits, size-2, allbits):
        yield [0, 49]+[P[i] for i in bits(V)]


def rows(U):
    # Two distinct equal-residue-sum diagonals. Both side
    # labels must be forced, and the residue area nonzero.
    groups = {}
    for i, j in combinations(range(len(U)), 2):
        x, y = T[U[i]][:2]
        a, b = T[U[j]][:2]
        t = (x+a) % 7, (y+b) % 7
        for k, l in groups.get(t, ()):
            u, v = T[U[k]][:2]
            if ((u-x)*(v-b)-(v-y)*(u-a)) % 7 == 0:
                continue
            p, q = D[U[i]][U[k]], D[U[j]][U[k]]
            if p != D[U[j]][U[l]] or q != D[U[i]][U[l]]:
                continue
            yield (1 << i | 1 << j | 1 << k | 1 << l), (p, q), (i, j), (k, l)
        groups.setdefault(t, []).append((i, j))


def nullity(E, S, bad=None):
    basis = {}
    for u, h, _, _ in E:
        if u & S != u or bad in h:
            continue
        while u:
            j = u.bit_length()-1
            if j not in basis:
                basis[j] = u
                break
            u ^= basis[j]
    return S.bit_count() - len(basis)


def stripes():
    masks = Counter()
    nmax = n18 = n20 = 0
    for line in open("tangent.out"):
        r, m = map(int, line.split())
        masks[r] += 1
        assert r in (8, 9)
        count = 0
        for U in anchored(*graph(m), 2*r+2):
            count += 1
            assert len(U) == 21
            E = list(rows(U))
            wt = Counter(D[i][j] for i, j in combinations(U, 2))
            assert len(wt) == 9
            # Each digit survives deletion of any three sites.
            for q, w in wt.items():
                assert w > 3*max(sum(D[i][j] == q for j in U) for i in U)
            good = []
            for a, b in [(1, k) for k in range(7)]+[(0, 1)]:
                h = [(a*T[t][0]+b*T[t][1]) % 7 for t in U]
                if len(set(h)) != 3:
                    continue
                if all(sorted(h[i] for i in p) == sorted(h[i] for i in q)
                       for _, _, p, q in E):
                    good.append(h)
            assert len(good) == 1 and set(Counter(good[0]).values()) == {7}
            S = (1 << 21)-1
            if r == 8:
                for omit in combinations(range(21), 3):
                    assert nullity(E, S ^ sum(1 << i for i in omit)) == 3
                    n18 += 1
            for bad in wt:
                for i in range(21):
                    assert nullity(E, S ^ (1 << i), bad) == 3
                    n20 += 1
        assert count == 8
        nmax += count
    print('stripe masks', sorted(masks.items()), 'maximal', nmax, 'rank tests', n18, n20)
    assert masks == {8: 6, 9: 12}


def exceptions():
    # Size two itself is trivial; every larger exceptional
    # clique extends to a maximal anchored clique.
    P, A = graph(flat | 2)
    hist = Counter()
    for S in anchored(P, A, 3):
        assert len(S) <= 9
        for m in range(3, len(S)+1):
            for V in combinations(S[2:], m-2):
                U = [0, 49]+list(V)
                h = Counter(D[i][j] for i, j in combinations(U, 2))
                del h[1]
                hist[m, max(h.values(), default=0)] += 1
                if m < 6:
                    continue
                F = [(i, j) for i, j in combinations(U, 2) if D[i][j] == 1]
                for i, j in combinations(U, 2):
                    x, y = T[i][:2]
                    u, v = T[j][:2]
                    line = {a for a in U if ((u-x)*(T[a][1]-y)-(v-y)*(T[a][0]-x)) % 7 == 0}
                    d = len(U)-len(line)
                    marked = {a for e in F for a in e if a in line}
                    if d not in (1, 2) or any(len(line & set(e)) != 1 for e in F):
                        continue
                    if len(marked)+d <= 3 and len(line-marked) >= 2:
                        break
                else:
                    raise AssertionError(U)
    assert len(P) == 54 and max(Fraction(b, a) for a, b in hist) == Fraction(4, 3)
    print('D candidates', len(P), 'size and max ordinary', sorted(hist.items()))


def red_cliques(m, red, k):
    P, A = graph(m)
    n = len(P)
    full = P+[0, 49]
    W = sum(1 << j for j, v in enumerate(P) if red >> D[0][v] & 1)
    required = W & sum(1 << j for j, v in enumerate(P) if T[v][2:] != (0, 0))
    B = [sum(1 << j for j, z in enumerate(full) if red >> D[u][z] & 1) for u in full]
    seed = 3 << n

    def trim(S):
        while S:
            low = sum(1 << i for i in bits(S) if (B[i] & S).bit_count() <= k)
            if not low:
                break
            S ^= low
        return S

    def sub(S, X):
        if not S & required or (S & W).bit_count() < 2*k or S & seed != seed:
            return
        if all((B[i] & S).bit_count() <= 2*k for i in bits(S)):
            return
        e = sum((S & B[i]).bit_count() for i in bits(S))//2
        if e > k*S.bit_count():
            yield [full[j] for j in bits(S)], e
        for i in bits(S & X):
            X ^= 1 << i
            yield from sub(trim(S ^ (1 << i)), X)

    for S in maximal(P, A, W, 2*k, required):
        yield from sub(trim(S | seed), S)


def certify(U, k, m, red):
    E = list(bits(m & ~flat))
    assert len(E) == k+1 and red.bit_count() == k and red & flat == 0
    diameter = (m & ~flat) ^ red
    assert diameter.bit_count() == 1
    F = [(a, b) for a, b in combinations(U, 2) if diameter >> D[a][b] & 1]
    assert F
    p = {u: u for u in U}

    def root(i):
        while p[i] != i:
            i = p[i]
        return i

    for a, b in F:
        x, y = root(a), root(b)
        if x == y:
            return len(F), 'D-cycle'
        p[x] = y

    # Mixed minors of twice the anchored Gram matrix, using
    # only entries determined by the nonflat digits.
    assert k == 3
    M = list(combinations_with_replacement(range(len(E)), 3))
    basis = {}
    Q = [[E.index(D[a][b]) if D[a][b] in E else -1 for b in U] for a in U]
    for i in range(len(U)):
        def entry(a, b):
            return [(Q[i][a], 1), (Q[i][b], 1)]+([(Q[a][b], -1)] if a != b else [])
        W = [j for j in range(len(U)) if Q[i][j] >= 0]
        for A, B in combinations_with_replacement(combinations(W, 3), 2):
            if any(u != v and Q[u][v] < 0 for u, v in product(A, B)):
                continue
            row = [0]*len(M)
            for L in permutations(B):
                s = (-1)**sum(x > y for x, y in combinations(L, 2))
                for (a, e), (b, f), (c, g) in product(*(entry(u, v) for u, v in zip(A, L))):
                    row[M.index(tuple(sorted((a, b, c))))] += s*e*f*g
            for j in range(len(M)):
                a = row[j] % 101
                if not a:
                    continue
                if j not in basis:
                    basis[j] = [x*pow(a, -1, 101) % 101 for x in row]
                    break
                row = [(x-a*y) % 101 for x, y in zip(row, basis[j])]
            if len(basis) == 20:
                return len(F), 'full-rank'
    raise AssertionError((k, m, red, U, len(basis)))


def residual():
    hist, masks = Counter(), Counter()
    for line in open("red.out"):
        k, m, r = map(int, line.split())
        assert 1 <= k <= 4
        masks[k] += 1
        for W, e in red_cliques(m, r, k):
            assert e <= (k+1)*len(W)
            hist[k, len(W), e, *certify(W, k, m, r)] += 1
    print('red masks', sorted(masks.items()))
    print('terminals by lower threshold, size, red, D-only and verdict', sorted(hist.items()))
    assert masks == {1: 9, 2: 200, 3: 822, 4: 143}
    assert sum(hist.values()) == 60


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions')
    D = prepare()
    stripes()
    exceptions()
    residual()
