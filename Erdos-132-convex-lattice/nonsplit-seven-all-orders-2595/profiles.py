"""Saturation test on product-plane boards modulo 49. Run with assertions."""
from collections import Counter, defaultdict
from functools import cache, reduce
from itertools import combinations, combinations_with_replacement, product
from hashlib import sha256
from math import comb
import sys
from operator import or_

F = range(7)
C = (1, 2, 4)
PLANE = tuple(product(F, repeat=2))


def note(*args):
    print(*args, file=sys.stderr, flush=True)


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


def inconsistent(T, colors):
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
        row[-1] = (h*h+k*k-c)//7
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
    return False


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
                assert inconsistent(T, h)
                ruled += 1
        note('sparse size', m, 'sets', count, 'inconsistent lifts', ruled)


def patterns():
    # The first two lifted positions may be fixed at their residue integers
    # by an affine unit change; undo its common digit shift afterwards.
    data = defaultdict(set)
    for m in range(2, 8):
        for I in combinations(F, m):
            for Y in product(F, repeat=m-2):
                X = [i+7*y for i, y in zip(I, (0, 0)+Y)]
                h = Counter()
                for a, b in combinations(X, 2):
                    q = (b-a)**2 % 49
                    c = q % 7
                    d = ((q*pow(pow(c, 7, 49), -1, 49) % 49)-1)//7
                    assert c in C and d in F
                    h[c, d] += 1
                if any(sum(k == c for k, d in h) > (4 if c == 1 else 3) for c in C):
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
    note('marked' if marked else 'free', count, 'eligible', passed,
         'supports', len(answer), 'by lower bound', sorted(Counter(answer.values()).items()))
    return answer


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


def run():
    small()
    data = patterns()
    note('line supports', len(data), 'histograms', sum(map(len, data.values())))
    tests = combine(profiles(data, True), profiles(data, False))
    assert len(tests) == 204148
    digest = sha256()
    for Q, r in sorted(tests.items()):
        assert Q[0] == 1 and len(set(Q)) == len(Q) and all(q % 7 for q in Q)
        line = f'{r} {sum(1 << q for q in Q)}\n'.encode('ascii')
        digest.update(line)
        sys.stdout.buffer.write(line)
    sys.stdout.buffer.flush()
    note('mask stream SHA256', digest.hexdigest())


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    run()
