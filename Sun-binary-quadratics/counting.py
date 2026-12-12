"""Additional table obligations and diagnostics for counting.md and growth.md.

Run next to check.py, decoders.txt and circles.txt using Python 3.9+.
"""
from itertools import product
from random import Random

from check import (certificate_rows, check_circle, dot, linear, list_cycle,
                   require)


def permutation(p):
    return sorted(p) == list(range(len(p)))


def complete(p):
    return permutation(p) and permutation([x ^ y for x, y in enumerate(p)])


def nonconstant(T):
    return all(len({T[x ^ z] ^ T[x] for x in range(16)}) > 1
               for z in range(1, 16))


def counters(r):
    tables = [[a for a in range(1 << (1 << j)) if bin(a).count("1") % 2]
              for j in range(r)]
    for eta in product(*tables):
        K = [x ^ sum(((a >> (x % (1 << j))) & 1) << j
                     for j, a in enumerate(eta)) for x in range(1 << r)]
        list_cycle(K)
        require(permutation([y ^ ((2*x) % len(K)) for x, y in enumerate(K)]),
                "triangular map")
        yield K


def block(x, cols):
    y = 0
    for j, v in enumerate(cols):
        if (x >> j) & 1:
            y ^= v
    return y


def extend(K, A, top, a, w, row, shifts):
    """Evaluate S and L directly, reading low input bits before the high four."""
    (cols, h), (first, second, pad) = row
    n = len(K)
    t = 4-len(cols)
    W = [((2*v) % (1 << t)) ^ (block(v >> t, cols) << t) for v in range(16)]
    f = [(v >> (t-1)) & 1 for v in range(16)]
    require(not dot(h, w) and 0 <= w < 1 << t, "feedback")
    tour = list_cycle(K)
    H = [K[u] ^ A[u] for u in tour]
    require(permutation(H), "low labels")
    bias = [f[s] ^ dot(h, W[s] ^ shifts[(i+1) % n])
            for i, s in enumerate(shifts)]
    if not permutation([y ^ (c*a) for y, c in zip(H, bias)]):
        return None
    succ, L = [0]*(16*n), [0]*(16*n)
    for i, u in enumerate(tour):
        T = first if i == 0 else second if i == 1 else pad
        for v in range(16):
            x = u + n*v
            succ[x] = K[u] + n*(shifts[(i+1) % n] ^ T[v ^ shifts[i]])
            L[x] = (A[u] ^ f[v]*a) + n*(W[v] ^ ((u >> top) & 1) ^ f[v]*w)
    check_circle(list_cycle(succ), L, ("extension", row[0], n))
    return tuple(succ)


def test_shifts(rows):
    rng = Random(125)
    total = 0
    for row in rows.items():
        for r in (1, 3):
            n = 1 << r
            A = [(2*u) % n for u in range(n)]
            found = set()
            for K in counters(r):
                a = 1 if r == 1 else 5
                choices = (product(range(16), repeat=n) if r == 1 else
                           (tuple(rng.randrange(16) for _ in range(n))
                            for _ in range(128)))
                for s in choices:
                    succ = extend(K, A, r-1, a, 0, row, s)
                    if succ is not None:
                        require(succ not in found or r == 3, "duplicate shift")
                        found.add(succ)
            if r == 1:
                require(len(found) >= 128, "lower bound")
            total += len(found)
    print("Distinct successes summed over decoder and dimension tests", total)


def test_complete():
    # Both primitive multipliers on F_4, in the basis 1, X.
    a, b = [0, 2, 3, 1], [0, 3, 1, 2]
    out = set()
    for codes in product(range(8), repeat=4):
        F = tuple(a[x] + 4*((a, b)[codes[x]//4][y] ^ (codes[x] % 4))
                  for y in range(4) for x in range(4))
        require(complete(F) and complete([F.index(i) for i in range(16)]),
                "complete map or inverse")
        out.add(F)
    require(len(out) == 8**4, "complete map count")
    print("Complete permutations and their inverses tested", len(out))


def nilpotent_lift(s, b):
    h = s+b
    m = 1 << h
    k = 1 << (s-1)
    B = [((x << 1) % (1 << s)) | ((x >> s) << s) for x in range(m)]
    R = linear([(m//2) ^ (2 if s % 2 == 0 else 0), 0]
               + [1 << (i-1) for i in range(2, h)])
    require(set(B) == set(R) == {v ^ w for v, w in zip(B, R)}, "images")
    for x in range(m):
        y = x
        for _ in range(h):
            y = R[y]
        require(y == 0, "nilpotence")
    D = [(v % (1 << s)) // 2 + ((v >> s) << s) for v in R]
    u, = [x for x in range(1, m) if not R[x]]
    w, = [x for x in range(1, m) if R[x] == B[x]]
    require(u != w, "distinct kernels")
    mask = next(a for a in range(m) if
                (D[u] ^ k*dot(a, u)) == k and (D[w] ^ w ^ k*dot(a, w)) == k)
    F = [D[x] ^ k*dot(mask, x) for x in range(m)]
    require(complete(F) and [B[x] for x in F] == R, "lift")
    return F


def join(s, b, F0, F1):
    m = 1 << (s+b)
    bit = 1 << s
    require(complete(F0) and complete(F1), "both maps")
    K = [0]*(2*m)
    pairs = [(y % bit) | ((y >> s) << (s+1)) for y in range(m)]
    A = [0]*(2*m)
    for y, x in enumerate(pairs):
        K[x], K[x | bit] = 2*F0[y], 2*F1[y]+1
        A[x] = A[x | bit] = 2*y
    # Track cycle components with union-find and merge whenever possible.
    parent = list(range(2*m))

    def root(x):
        while x != parent[x]:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for x, y in enumerate(K):
        parent[root(x)] = root(y)
    for x in pairs:
        u, v = root(x), root(x | bit)
        if u != v:
            K[x], K[x | bit] = K[x | bit], K[x]
            parent[u] = v
    check_circle(list_cycle(K), A, ("shift", s, b))
    for y, x in enumerate(pairs):
        out = K[x] if K[x] & 1 else K[x | bit]
        require(out == 2*F1[y]+1, "recover F1")
    return K, A


def test_lifts(rows):
    count, extensions = 0, 0
    for h in range(3, 11):
        for s in range(3, h+1):
            b = h-s
            F0 = nilpotent_lift(s, b)
            for shift in (0, 1, (1 << h)-1):
                K, A = join(s, b, F0, [v ^ shift for v in F0])
                count += 1
                if h <= 6:
                    for row in rows.items():
                        if b and row[0][0]:
                            continue
                        succ = extend(K, A, s, 3, 0, row, [0]*len(K))
                        require(succ is not None, "unshifted extension")
                        extensions += 1
    print("Low cycles from nilpotent lifts and switches", count)
    print("Low cycles extended by four-bit decoders", extensions)


def main():
    rows = certificate_rows()
    for key, (A, G, _) in rows.items():
        require(nonconstant(A) or nonconstant(G), ("constant derivative", key))
    require(len(rows) == 13, "table size")
    print("Rows with the required derivative property", len(rows))
    test_shifts(rows)
    test_complete()
    test_lifts(rows)


if __name__ == "__main__":
    main()
