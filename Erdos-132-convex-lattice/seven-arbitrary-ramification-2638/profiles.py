"""Generate the four exact streams. Run in an empty scratch directory with assertions enabled."""
from collections import Counter, defaultdict
from functools import cache
from itertools import combinations, combinations_with_replacement, product
from hashlib import sha256
from math import comb
import sys


F = range(7)
C = (1, 2, 4)
PLANE = tuple(product(F, repeat=2))


def note(*args):
    print(*args, flush=True)


def bits(U):
    while U:
        b = U & -U
        yield b.bit_length()-1
        U -= b


def color(a, b):
    return ((a[0]-b[0])**2 + (a[1]-b[1])**2) % 7


def clique(U, k, adj):
    # Greedily remove k-1 independent classes; any k-clique must
    # meet the remainder. Recurse on its first remaining member.
    if U.bit_count() < k:
        return False
    if k == 1:
        return True
    W = U
    for i in range(1, k):
        V = W
        while V:
            b = V & -V
            W -= b
            V = (V-b) & ~adj[b.bit_length()-1]
        if W.bit_count() < k-i:
            return False
    for v in bits(W):
        if clique(U & adj[v], k-1, adj):
            return True
        U ^= 1 << v
    return False


def normalized(m, k):
    # All m-subsets containing (0,0),(1,0) with at most k colors.
    def rec(T, W):
        if len(T) == m:
            yield T
            return
        while len(W)+len(T) >= m:
            p = W.pop()
            yield from rec(T+[p], [u for u in W if color(p, u) in palette])
    for extra in combinations(range(2, 7), k-1):
        palette = {1, *extra}
        T = [(0, 0), (1, 0)]
        yield from rec(T, [x for x in PLANE if all(color(x, p) in palette for p in T)])


def singular_test(T, colors, carry):
    # Axis pair fixed. For each color other than 1 allow one free
    # 7-adic coordinate of its common squared norm.
    n = len(T)
    labels = sorted(set(colors)-{1})
    d = 2*n + len(labels)
    piv = {}
    for i, j in combinations(range(n), 2):
        x, y = T[i]
        z, w = T[j]
        h, k = x-z, y-w
        c = color(T[i], T[j])
        row = [0]*(d+1)
        row[-1] = (h*h+k*k-c)//7 if carry else 0
        if i >= 2:
            row[2*i:2*i+2] = 2*h, 2*k
        if j >= 2:
            row[2*j:2*j+2] = -2*h, -2*k
        if c != 1:
            row[2*n + labels.index(c)] = -1
        for r in range(d+1):
            if not row[r] % 7:
                continue
            if r == d:
                return True
            if r not in piv:
                piv[r] = [b*pow(row[r], -1, 7) % 7 for b in row]
                break
            row = [(b-a*row[r]) % 7 for b, a in zip(row, piv[r])]
    return False if carry else d-4-len(piv)


def small():
    for m, k in [(3, 1), (5, 2), (8, 3), (10, 4)]:
        assert not any(normalized(m, k))
    # A set missing a color may be translated to contain 0, with
    # the missing color normalized to 1.
    adj = [sum(1 << j for j, b in enumerate(PLANE) if color(a, b) > 1)
           for a in PLANE]
    assert not clique(adj[0], 14, adj)
    note('min colors at sizes 3,5,8,10,15:', 2, 3, 4, 5, 6)
    for m in (6, 7, 8, 9):
        r = (m-2)//2
        count = ruled = 0
        for T in normalized(m, r+1):
            count += 1
            h = Counter(color(x, y) for x, y in combinations(T, 2))
            assert len(h) == r+1
            if min(h.values()) < comb(m, 2)-r*m:
                assert singular_test(T, h, False) == 0
                assert singular_test(T, h, True)
                ruled += 1
        note('sparse size', m, 'sets', count, 'inconsistent lifts', ruled)


def patterns(tangent=True, local=False):
    # The first two lifted positions may be fixed at their residue integers
    # by an affine unit change; undo its common digit shift afterwards.
    data = defaultdict(set)
    for m in range(2, 8):
        for I in combinations(F, m):
            for Y in product(F, repeat=m-2):
                X = [i+7*y for i, y in zip(I, (0, 0)+Y)]
                h = Counter()
                for a, b in combinations(X, 2):
                    c = (b-a)**2 % 7
                    if tangent:
                        d = 2*(b//7-a//7)*pow((b-a) % 7, -1, 7) % 7
                    else:
                        z = (b-a)**2 % 49
                        d = (z*pow(pow(c, 7, 49), -1, 49) % 49 - 1)//7
                    assert c in C and d in F
                    h[c, d] += 1
                if any(sum(k == c for k, d in h) > (4 if local or c == 1 else 3) for c in C):
                    continue
                for j in F:
                    values = tuple(sorted(((c, (d+j) % 7), n) for (c, d), n in h.items()))
                    support = tuple(frozenset(d for (k, d), n in values if k == c)
                                    for c in C)
                    data[support].add((m, values))
    return data


@cache
def containing(T, m):
    return [v for v in combinations_with_replacement(F, m) if T.issubset(v)]


@cache
def subsets(v):
    return [frozenset(T) for m in range(len(set(v))+1)
            for T in combinations(sorted(set(v)), m)]


def eligible(q, data, marked):
    # The three digit multisets count rich labels only; (1,0) may
    # be used also, or solely, by the exceptional label.
    b = Counter((c, d) for c, B in zip(C, q) for d in B)
    entries = sorted(b)
    s = ((0,)+q[0],)+q[1:] if marked else q
    rows = []
    for T in product(*map(subsets, s)):
        for m, values in data.get(T, ()):
            h = dict(values)
            rows.append(tuple(4*h.get(x, 0) - m*b[x] for x in entries))
    if not rows or all(sum(row) <= 0 for row in rows):
        return False
    for k in range(1, len(entries)):
        for I in combinations(range(len(entries)), k):
            if all(sum(row[i] for i in I) <= 0 for row in rows):
                return False
    return True


def profiles(data, marked):
    # Record the minimum number of rich labels for each support.
    flat = set()
    answer = {}
    count = passed = 0
    for sizes in product(range(4) if marked else range(1, 4), range(4), range(4)):
        if int(marked or sizes[0] > 0) + int(sizes[1] > 0) + int(sizes[2] > 0) < 2:
            continue
        k = sum(sizes)
        candidates = set()
        for support, rows in data.items():
            if not any(4*comb(m, 2) > m*k for m, row in rows):
                continue
            T = (support[0]-{0},)+support[1:] if marked else support
            for q in product(*(containing(X, n) for X, n in zip(T, sizes))):
                if not marked and 0 not in q[0]:
                    continue
                candidates.add(q)
        count += len(candidates)
        for q in candidates:
            if not eligible(q, data, marked):
                continue
            passed += 1
            if marked:
                variants = [((0,)+q[0],)+q[1:]]
            else:
                variants = [tuple(tuple((d+a) % 7 for d in S) for S in q[i:]+q[:i])
                            for i in range(3) for a in F]
            for g in variants:
                z = tuple(tuple(sorted(set(s))) for s in g)
                answer[z] = min(answer.get(z, 99), k)
                # A large flat board has all six colors. Record every
                # common digit as zero, without losing multiplicities.
                for u in set(g[0]) & set(g[1]) & set(g[2]):
                    e = tuple(tuple(sorted((d-u) % 7 for d in s)) for s in g)
                    flat.add((e, -u % 7 if marked else -1))
    note('marked' if marked else 'free', count, 'eligible', passed,
         'supports', len(answer), 'by lower bound', sorted(Counter(answer.values()).items()))
    note("flat triples", len(flat))
    return answer, flat


def combine(marked, free):
    T = (1, 2, 4, 3, 6, 5)
    value = {(c, d): pow(c, 7, 49)*(1+7*d) % 49 for c in T for d in F}
    divide = {g: {q: q*pow(g, -1, 49) % 49 for q in value.values()}
              for g in value.values()}
    tests = {}
    for a, l in marked.items():
        for b, k in free.items():
            Q = [tuple(value[c, d] for d in M) for c, M in zip(T, a+b) if M]
            r = max(4, l+k)
            need = 6 if r >= 7 else 5
            if len(Q) < need:
                continue
            pivots = sorted(Q, key=len)[:len(Q)-need+1]
            for p in sum(pivots, ()):
                W = tuple(sorted(divide[p][q] for B in Q for q in B))
                tests[W] = min(tests.get(W, 100), r)
    note('normalized masks', len(tests), 'by lower bound',
         sorted(Counter(tests.values()).items()))
    return tests


# The flat digit has been translated to 0. The boundary label has
# digit d in color 1, whether actual or reserved.
T = (1, 2, 4, 3, 6, 5)


def bit(c, z):
    return 1 << (pow(c, 7, 49)*(1+7*z) % 49)


def second(A, B):
    buckets, caps = set(), {}
    for (p, d), (q, _) in product(A, B):
        g = p+q
        y = {c: s.count(0) for c, s in zip(T, g)}
        b = sum(y.values())
        if b < 8:
            continue
        k = sum(map(len, g)) - b - int(d > 0)
        if k >= 5:
            Y = min(tuple(y[c*j % 7] for j in T) for c in T)
            caps[Y] = min(caps.get(Y, 100), k)
        elif k:
            labels = Counter((c, z) for c, s in zip(T, g) for z in s if z)
            red = tuple(sorted(x for x, n in labels.items() if x != (1, d) or n > 1))
            assert 1 <= len(red) <= k
            buckets.add((k, tuple(sorted(labels)), red))
    note("local capacities", len(caps), "by minimum k", sorted(Counter(caps.values()).items()))
    note("red profiles", len(buckets), "by k", sorted(Counter(t[0] for t in buckets).items()))
    tests = {}
    base = sum(bit(c, 6) for c in T)
    for k, other, red in buckets:
        for c, h in red:
            def transform(j, z):
                return bit(j*pow(c, -1, 7) % 7, (z*pow(h, -1, 7)-1) % 7)
            full = base | sum(transform(*p) for p in other)
            only = sum(transform(*p) for p in red)
            key = (full, only)
            tests[key] = min(tests.get(key, 100), k)
    note("red masks", len(tests), "by minimum k", sorted(Counter(tests.values()).items()))
    return sorted(caps.items()), sorted((k, a, b) for (a, b), k in tests.items())


@cache
def extend(s, n):
    if n < len(s):
        return []
    return [tuple(sorted(s | set(t))) for t in combinations(set(F)-s, n-len(s))]


def local_stream(Y, tangent):
    data = patterns(tangent, True)

    @cache
    def choices(sizes, g, first):
        out = set()
        for S, rows in data.items():
            if not any(m >= g for m, _ in rows):
                continue
            for t in product(*(extend(v, i) for v, i in zip(S, sizes))):
                if first and 0 not in t[0]:
                    continue
                if first and tangent:
                    if any(tuple(tuple(sorted(z*w % 7 for z in s)) for s in t) < t
                           for w in range(2, 7)):
                        continue
                out.add(t)
        colors = T[:3] if first else T[3:]
        return sorted(sum(bit(c, z) for c, s in zip(colors, t) for z in s) for t in out)

    for y, k in Y:
        r = sum(y)+k-1
        g = (2*r+8)//7
        A = choices(y[:3], g, True)
        B = choices(y[3:], g, False)
        for a, b in product(A, B):
            yield r, a | b


def emit(name, rows):
    h = sha256()
    n = 0
    with open(name+'.dat', 'wb') as f:
        for row in rows:
            assert row[1] & 2
            s = (' '.join(map(str, row))+'\n').encode('ascii')
            f.write(s)
            h.update(s)
            n += 1
    note(name, n, h.hexdigest())


def stars():
    for k in range(1, 5):
        n = m = f = 0
        for board in normalized(2*k+2, k+1):
            n += 1
            used = {color(x, y) for x, y in combinations(board, 2)}
            head = {color(board[0], y) for y in board[1:]}
            assert len(used) == k+1
            if len(head) > k:
                continue
            m += 1
            for dm in used-head:
                roots = list(range(len(board)))

                def root(x):
                    while roots[x] != x:
                        x = roots[x]
                    return x

                for i, j in combinations(range(len(board)), 2):
                    if color(board[i], board[j]) == dm:
                        a, b = root(i), root(j)
                        if a == b:
                            break
                        roots[a] = b
                else:
                    f += 1
                    assert singular_test(board, used, False) == 0
                    assert singular_test(board, used, True)
        note("constant star k,total,missing,forest,rejected", k, n, m, f, f)


def run():
    small()
    data = patterns()
    note('line supports', len(data), 'histograms', sum(map(len, data.values())))
    A, M = profiles(data, True)
    B, U = profiles(data, False)
    tests = combine(A, B)
    emit('tangent', ((r, sum(1 << t for t in q)) for q, r in sorted(tests.items())))
    del tests
    Y, red = second(M, U)
    emit('red', red)
    emit('local', local_stream(Y, True))
    emit('carry', local_stream(Y, False))
    stars()


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    run()
