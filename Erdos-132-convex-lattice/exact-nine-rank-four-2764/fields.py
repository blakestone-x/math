"""Small-field checks: F8 direction tables and F16 clique exclusions."""
from collections import Counter
from itertools import combinations


def field(q, modulus):
    def mul(x, y):
        z = 0
        while y:
            if y & 1:
                z ^= x
            x <<= 1
            if x & q:
                x ^= modulus
            y >>= 1
        return z
    K = range(q)
    for a in range(1, q):
        assert {mul(a, b) for b in K} == set(K)
    return mul


def five_space():
    m = field(8, 11)
    # H = F8 x span(1,t) with Q = x^2 + xy + y^2.
    table = []
    for u in range(32):
        x, y = u & 7, u >> 3
        table.append(m(x, x) ^ m(x, y) ^ m(y, y))
    assert table.count(0) == 1
    for c in range(1, 8):
        A = [i for i in range(1, 32) if table[i] == c]
        triangles = [(x, y, z) for x, y, z in combinations(A, 3) if x ^ y == z]
        assert len(A) != 5 or triangles
        print("F8", c, A, "triangles", triangles)
    assert sorted(Counter(table[1:]).values()) == [3, 3, 3, 5, 5, 5, 7]


def palettes(k, m):
    # Representatives under scaling and Frobenius; one is a realized color.
    done = set()
    for tail in combinations(range(2, 16), k-1):
        C = frozenset((1,) + tail)
        if C in done:
            continue
        yield C
        for _ in range(4):
            for a in range(1, 16):
                done.add(frozenset(m(a, c) for c in C))
            C = frozenset(m(c, c) for c in C)


def color_order(pool, adj):
    # Successively remove independent color classes.
    result = []
    k = 0
    while pool:
        k += 1
        free = pool
        while free:
            bit = free & -free
            v = bit.bit_length() - 1
            result.append((v, k))
            pool ^= bit
            free ^= bit
            free &= ~adj[v]
    return result


def clique(Q, split, C):
    allowed = C | {0} if split else C
    # One candidate for the second point at each realized root color.
    samples = range(17, 32) if split else range(1, 16)
    assert {Q[e] for e in samples} == set(range(1, 16))
    def neighbors(e):
        return [x for x in range(256) if x not in (0, e)
                and Q[x] in allowed and Q[x ^ e] in allowed]
    V = min((neighbors(e) for e in samples if Q[e] in C), key=len)
    A = [sum(1 << j for j, y in enumerate(V)
             if y != x and Q[x ^ y] in allowed) for x in V]

    nodes = 0
    def search(P, need):
        nonlocal nodes
        nodes += 1
        assert need > 0
        order = color_order(P, A)
        while order:
            v, bound = order.pop()
            if bound < need:
                return
            if need == 1:
                raise AssertionError(("clique", split, C))
            if P & A[v]:
                search(P & A[v], need - 1)
            P ^= 1 << v
    search((1 << len(V)) - 1, 19)
    return nodes


def check16(split):
    m = field(16, 19)
    Q = []
    for u in range(256):
        x, y = u & 15, u >> 4
        Q.append(m(x, y) if split else m(x, x) ^ m(x, y) ^ m(8, m(y, y)))
    assert Q.count(0) == (31 if split else 1)
    result = []
    for k in range(1, 9 if split else 10):
        counts = [clique(Q, split, C) for C in palettes(k, m)]
        result.append((k, len(counts), sum(counts)))
    print("F16", "split" if split else "norm", result,
          "nodes", sum(n for k, r, n in result))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run with assertions enabled")
    five_space()
    check16(True)
    check16(False)
