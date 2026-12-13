"""Exact finite diagnostic; not a proof of a limit. Run with assertions on."""
from collections import Counter
from functools import lru_cache
from itertools import permutations


def rot(a, r):
    return a[r:] + a[:r]


@lru_cache(None)
def masks(p):
    def standard(t):
        d = {v: i for i, v in enumerate(sorted(t))}
        return tuple(d[v] for v in t)
    return tuple(standard(tuple(v for v in p if x >> v & 1))
                 for x in range(1 << len(p)))


def grade(p):
    return len(set(masks(p)))


def audit(p, stats):
    # Labels 0,...,n-1; every subset is indexed by its label mask.
    n, U, old = len(p), 1 << len(p), masks(p)
    D = len(set(old))
    ext = {(a[:i] + (len(a),) + a[i:], (a, i))
           for a in set(old) for i in range(len(a)+1)}
    inverse = dict(ext)
    Y = {inverse[b]: y for y, b in enumerate(old) if b}
    assert len(Y) == D-1
    pres = [sum(1 << v for v in p[:g]) for g in range(n+1)]
    B = [[bin(x & s).count('1') for s in pres] for x in range(U)]
    tail = [max(abs(4*b - 2*g) for g, b in enumerate(row)) for row in B]
    child = [p[:g] + (n,) + p[g:] for g in range(n+1)]
    winning = max(grade(rot(w, v)) for w in child for v in range(n+1))
    signed = winning - 2*D  # U * 2(d_next-d_here)
    stats['hosts'] += 1
    for g, w in enumerate(child):
        X = {(a, B[x][g]): x for x, a in enumerate(old)}
        both = X.keys() & Y.keys()
        omega, psi = len(both), len(X)-D
        assert len({X[u] for u in both}) == omega
        assert len({Y[u] for u in both}) == omega
        assert grade(w) == 2*D + psi-omega
        assert psi <= max(0, signed) + omega
        assert winning-grade(w) == signed + omega-psi >= 0
        deficit = D-len({a for a, r in X.keys()-Y.keys()})
        assert winning-grade(w) <= max(0, signed) + deficit
        stats['gaps'] += 1
        stats['conflicts'] += omega
        for v in range(n+1):
            q = rot(w, v)
            if grade(q) == winning:
                assert rot(q, n+1-v) == w
                assert (grade(q)-grade(w)) == signed+omega-psi
                stats['maximizing addresses'] += 1
        for k in range(1, n+1):
            ds = [abs(g-p.index(v)) for v in range(n-k, n)]
            L = min(ds)
            assert min(min(d, n-d) for d in ds) <= L
            for u in both:
                x, y = X[u], Y[u]
                v = y.bit_length()-1
                assert B[x][g] == B[y][p.index(v)]
                assert v < n-k or max(tail[x], tail[y]) >= L
            assert omega <= (U >> k) + 2*sum(t >= L for t in tail)
            stats['top-band tests'] += 1
        other = masks(rot(p, g))
        edges = set(zip(old, other))
        E, D2 = len(edges), len(set(other))
        assert E-D <= psi
        assert E-D2 <= psi+D-D2
        left = Counter(a for a, b in edges)
        right = Counter(b for a, b in edges)
        assert sum(left[a]+right[b] > 2 for a, b in edges) <= 2*(2*E-D-D2)
        for marks in range(U):
            z = 1 << bin(marks).count('1')
            dleft = len({(a, x & marks) for x, a in enumerate(old)})
            dright = len({(b, x & marks) for x, b in enumerate(other)})
            assert dright-dleft <= z*(E-D)
            assert dleft-dright <= z*(E-D2)
            stats['marked comparisons'] += 1


if __name__ == '__main__':
    assert __debug__
    counts = Counter()
    for length in range(1, 7):
        for host in permutations(range(length)):
            audit(host, counts)
    for key in sorted(counts):
        print(key, counts[key])
