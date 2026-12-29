"""Exact checks. Run python3 verify.py [--upstream PATH/TO/ocp.py]."""
import argparse
import ast
import hashlib
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations_with_replacement, product
from math import comb, factorial, prod
from pathlib import Path

from repair import calibrate, chain, predict

lo, hi, q = map(F, ('.001', '.999', '.87425'))
first = (tuple(map(F, ('.10', '.12', '.66', '.12'))), 1)


def probe(i):
    return q - F('.2495') / 2**i


def tile(l, u):
    return ((1-u, 1-l, 2*l+u-2, 1-l), 1)


def groups(m, L):
    """m full groups followed by a possible residual group."""
    z = [F('.77')]
    if m >= 2:
        z += [q - F('.14')/2**i for i in range(2, m)]
        z += [q - F('.14')/2**L]
    return (first,) + tuple(tile(l, u) for l, u in zip(z, z[1:] + [q]))


def radial(p):
    b = p.index(max(p))
    return (min(p) >= 0 and sum(p) == 1 and p.count(p[b]) == 1
            and all(abs(i-b) > abs(j-b) or x >= y
                    for i, x in enumerate(p) for j, y in enumerate(p)))


@lru_cache(maxsize=None)
def intervals(p):
    b = p.index(max(p))
    return sorted((r-l, r+1, l+1, sum(p[l:r+1]))
                  for l in range(b+1) for r in range(b, len(p)))


@lru_cache(maxsize=None)
def window(p, t):
    # Independent specification, enumerating every anchored interval.
    return next((l, r) for w, r, l, mass in intervals(p) if mass >= t)


def hits(row, t):
    p, y = row
    l, r = window(p, t)
    return l <= y <= r


@lru_cache(maxsize=None)
def masks(rows, t):
    return tuple(hits(row, t) for row in rows)


def search(rows, counts, k, D):
    a, b = lo, hi
    for _ in range(D):
        t = (a+b)/2
        if sum(c for c, hit in zip(counts, masks(rows, t)) if hit) >= k:
            b = t
        else:
            a = t
    return b, masks(rows, b)


def construction(N, h, D):
    if h == 0:
        return (first,), (N,)
    if D <= 2:
        # h people miss .5 and all lower values, the rest never miss.
        return (first, (first[0], 3)), (h, N-h)
    if D == 3:
        s = min(h, N-h)
        return (first, tile(F('.77'), q), (first[0], 3)), (h, s, N-h-s)
    m = min(N//h, D-2)
    r = min(h-1, N-m*h)
    return (groups(m, D-2) + ((first[0], 3),),
            (h,)*m + (r, N-m*h-r))


def worst(N, h, D):
    if h == 0:
        return 0
    if D <= 2:
        return h
    return min(N, 2*h if D == 3 else (D-1)*h-1)


def test_bound(N, h, D, replay=None):
    rows, counts = construction(N, h, D)
    assert sum(counts) == N
    assert all(radial(p) and hits((p, y), hi) for p, y in rows)
    errors = 0
    for i, c in enumerate(counts):
        if not c:
            continue
        cal = list(counts)
        cal[i] -= 1
        t, mask = search(rows, cal, N-h, D)
        errors += c * (not mask[i])
        if replay:
            replay(rows, cal, t, mask, F(h, N))
    assert errors == worst(N, h, D), (N, h, D, errors)
    return errors


def load_replay(path):
    import numpy as np
    raw = Path(path).read_bytes()
    blob = b'blob ' + str(len(raw)).encode() + b'\0' + raw
    if hashlib.sha1(blob).hexdigest() != '63bf4fc9d9979a678b9397f139d08df7641d56ac':
        raise ValueError("upstream source differs from the inspected git blob")
    names = {'sliding_window_predict_set', 'get_qhat_ordinal_aps', 'evaluate_sets'}
    parts = [n for n in ast.parse(raw).body
             if isinstance(n, ast.FunctionDef) and n.name in names]
    env = {'np': np}
    exec(compile(ast.Module(parts, type_ignores=[]), str(path), 'exec'), env)
    predict_upstream = env['sliding_window_predict_set']

    def check(rows, counts, t, mask, alpha):
        X = np.array([p for p, y in rows], dtype=float)
        Y = np.array([y-1 for p, y in rows], dtype=int)
        got = env['get_qhat_ordinal_aps'](predict_upstream, np.repeat(X, counts, 0),
                                          np.repeat(Y, counts), float(alpha))
        assert abs(got-float(t)) < 1e-13
        assert tuple(predict_upstream(X, got)[np.arange(len(Y)), Y]) == mask
    print("upstream blob verified, NumPy", np.__version__)
    return check


def test_iid(rows, replay=None):
    m = len(rows)
    total, cases = 0, 0
    for vector in combinations_with_replacement(range(m), 9):
        counts = [vector.count(i) for i in range(m)]
        t, mask = search(rows, counts, 9, 20)
        if replay:
            replay(rows, counts, t, mask, F(1, 10))
        expected = (max(vector) if 0 not in vector else m-1+int(all(counts)))
        assert sum(mask) == expected
        weight = factorial(9)//prod(map(factorial, counts))
        total += weight*sum(mask)
        cases += 1
    print(f"iid m={m}, histograms={cases}, hits={total}/{m**10}, "
          f"coverage={total/m**10:.10f}")
    return total


def test_rate():
    d = [F(x, 100) for x in (32, 30, 27, 24, 20, 14, 7, -5, -30, -119)]
    assert sum(d) == 0
    value, pr = d[0], F(1)
    for a, b in zip(d, d[1:]):
        x = a/F('.3')
        c, L = (F('.39895'), 4) if x >= 0 else (F('.39894'), 3)
        pr *= F(1, 2)+c*sum((-1)**i*x**(2*i+1)/((2*i+1)*2**i*factorial(i))
                           for i in range(L+1))
        value -= (a-b)*pr
    assert value > F('.1673')
    print(f"rational lower certificate > .1673 ({float(value):.10f})")


def test_paths():
    nrow = nrad = 0
    for K in range(1, 7):
        for w in product(range(5), repeat=K):
            if w.count(max(w)) != 1 or sum(w) == 0:
                continue
            p = tuple(F(x, sum(w)) for x in w)
            b = p.index(max(p))
            if list(w[:b]) != sorted(w[:b]) or list(w[b:]) != sorted(w[b:], reverse=True):
                continue
            nrow += 1
            prev = set()
            for l, r, mass in chain(p):
                assert prev <= set(range(l, r+1))
                assert mass == max(v for a, _, _, v in intervals(p) if a == r-l)
                prev = set(range(l, r+1))
            if K > 4 or not radial(p):
                continue
            nrad += 1
            cuts = sorted({F(0)} | {v for _, _, _, v in intervals(p)})
            prev = set()
            for t in sorted(set(cuts[1:]+[(a+c)/2 for a, c in zip(cuts, cuts[1:])])):
                l, r = window(p, t)
                now = set(range(l, r+1))
                if K == 4 and b == 2:
                    a, v, _, _ = p
                    assert (1 not in now) == (t <= 1-a-v or 1-v < t <= 1-a)
                    assert prev - {1} <= now
                else:
                    assert prev <= now
                prev = now
    print("unimodal chains", nrow, "radial paths with K<=4", nrad)


def test_repair():
    zero = ((0, 1, 0), 3)
    assert calibrate([zero], '.5', [1]) is None
    assert predict(zero[0], 1) == (2, 2) and predict(zero[0], None) == (1, 3)
    assert calibrate([first], '.1', [1]) is None
    grid = [F('.5'), F('.78'), q, hi, 1]
    assert calibrate([first], '.5', grid) == hi
    types = groups(4, 4) + ((first[0], 3), zero)
    n = 0
    for N in range(2, 7):
        for data in combinations_with_replacement(types, N):
            for h in range(0, N):
                misses = 0
                for i, (p, y) in enumerate(data):
                    a = F(2*h+1, 2*N)
                    t = calibrate(data[:i]+data[i+1:], a, grid)
                    l, r = predict(p, t)
                    misses += not l <= y <= r
                assert misses <= h
                n += 1
    print("repaired multiset/rank tests", n)


def main():
    if not __debug__:
        raise RuntimeError("assertions must be enabled")
    parser = argparse.ArgumentParser()
    parser.add_argument('--upstream', type=Path)
    args = parser.parse_args()
    replay = load_replay(args.upstream) if args.upstream else None
    for D in (*range(1, 11), 20, 30):
        for N in range(2, 23):
            for h in range(N):
                test_bound(N, h, D)
    print("exchangeable tests", 12*sum(range(2, 23)))
    for N, h in [(10, 1), (100, 1), (100, 5), (100, 10), (1000, 100)]:
        print("N", N, "h", h, "errors", test_bound(N, h, 20, replay))
    exact = test_iid(groups(10, 10)[:7], replay)
    onto = sum((-1)**i*comb(7, i)*(7-i)**9 for i in range(8))
    assert exact == 7**10-7**9+onto-sum(i**9 for i in range(1, 6)) == 242214657
    test_rate()
    test_paths()
    test_repair()
    print("PASS")


if __name__ == '__main__':
    main()
