#!/usr/bin/env python3
"""Exact checks for the fixed certificates and sample constructions. Python 3.9+."""
from collections import Counter
from itertools import permutations, product
from pathlib import Path

HERE = Path(__file__).resolve().parent


def require(condition, context):
    if not condition:
        raise ValueError(context)


def degree(p):
    return p.bit_length() - 1


def divides(b, a):
    while degree(a) >= degree(b):
        a ^= b << (degree(a) - degree(b))
    return a == 0


def forms(d, max_degree, multiple=0):
    """Rational canonical types, with each polynomial dividing the previous."""
    if d == 0:
        yield ()
    for k in range(1, min(max_degree, d) + 1):
        for p in range((1 << k) + 1, 1 << (k + 1), 2):
            if divides(p, multiple):
                for tail in forms(d - k, k, p):
                    yield (p,) + tail


def columns(polynomials):
    cols = []
    for p in polynomials:
        s = len(cols)
        k = degree(p)
        cols.extend(1 << (s + j) for j in range(1, k))
        cols.append((p ^ (1 << k)) << s)
    return tuple(cols)


def linear(cols):
    table = [0]
    for c in cols:
        table += [x ^ c for x in table]
    return table


def check_circle(circle, L, context):
    expected = set(range(len(L)))
    require(len(circle) == len(L) and set(circle) == expected, ("vertices", context))
    labels = {L[x] ^ circle[(i + 1) % len(circle)] for i, x in enumerate(circle)}
    require(labels == expected, ("labels", context))


def list_cycle(S):
    x = 0
    out = []
    for _ in S:
        out.append(x)
        x = S[x]
    require(x == 0 and len(set(out)) == len(S), ("cycle", S))
    return out


def from_hex(s):
    return tuple(int(t, 16) for t in s)


def dot(h, v):
    return bin(h & v).count("1") % 2


def certificate_rows():
    data = {}
    for line in (HERE / "decoders.txt").read_text().splitlines():
        if not line or line.startswith("#"):
            continue
        block, mask, *maps = line.split()
        B = () if block == "-" else from_hex(block)
        h = int(mask)
        t = 4 - len(B)
        A, G, P = map(from_hex, maps)
        key = B, h
        require(key not in data and 1 <= t <= 4 and 0 < h < 16 and not h & 1, key)
        W = linear(tuple(2 << j for j in range(t - 1)) + (0,) +
                   tuple(b << t for b in B))
        for T in (A, G, P):
            require(sorted(T) == list(range(16)), (key, T))
            D = [T[v] ^ W[v] for v in range(16)]
            require(sorted(D) == list(range(16)), (key, D))
            require(all(dot(h, D[v]) == (v >> (t - 1)) & 1 for v in range(16)), key)
        # A four-bit permutation has finite order. Check the entire
        # orbit of the remainder, including any tail before periodicity.
        power = list(range(16))
        m = 0
        while True:
            power = [P[i] for i in power]
            m += 1
            if power == list(range(16)):
                break
        residues = set()
        j = 0
        while j not in residues:
            residues.add(j)
            result = [G[A[v]] for v in range(16)]
            for _ in range(j):
                result = [P[i] for i in result]
            list_cycle(result)
            j = (2*j + 2) % m
        require(m in (2, 3, 4) and residues <= {0, 2}, (key, m, residues))
        data[key] = (A, G, P)
        if key == ((), 4):
            require(m == 2, m)
            print("Squaring seed A orbit", ''.join(format(x, 'x') for x in list_cycle(A)))
            print("Squaring seed GA orbit", ''.join(format(x, 'x') for x in list_cycle([G[x] for x in A])))
    blocks = {columns(p) for k in range(4) for p in forms(k, k)}
    require({B for B, h in data} == blocks, "small blocks")
    for B in blocks:
        for w in range(1 << (4 - len(B))):
            require(any(B == C and not dot(h, w) for C, h in data), (B, w))
    print(len(data), "decoder rows for", len(blocks), "small blocks, all feedbacks and exponents")
    return data


def certificates():
    data = {}
    for line in (HERE / "circles.txt").read_text().splitlines():
        key, *seq = line.split()
        p = tuple(map(int, key.split(",")))
        require(p not in data, ("duplicate", p))
        data[p] = list(map(int, seq))
        check_circle(data[p], linear(columns(p)), p)
    expected = {p for d, bound in [(4, 4), (6, 2), (7, 3)]
                for p in forms(d, bound) if degree(p[0]) > 1}
    expected |= {p for p in forms(8, 3) if tuple(map(degree, p)) == (3, 3, 2)}
    expected |= {(p, p, p) for p in range(9, 16, 2)}
    require(set(data) == expected, "incomplete short circle list")
    print("Direct circle counts by dimension", sorted(Counter(degree(len(s)) for s in data.values()).items()))
    return data


def counter(p, B, rows):
    d = degree(p) + len(B)
    r = d - 4
    n = 1 << r
    w = (p ^ (1 << degree(p))) >> r
    A, G, P = next(triple for (C, h), triple in rows.items() if C == B and not dot(h, w))
    S = []
    for x in range(1 << d):
        u, v = x % n, x // n
        T = A if u == 0 else G if u == 1 else P
        S.append(((u + 1) % n) + n*T[v])
    return list_cycle(S)


def counter_tests(rows):
    total = 0
    for d in range(5, 11):
        for k in range(4):
            for b in forms(k, k):
                for p in range(2**(d-k) + 1, 2**(d-k+1), 2):
                    circle = counter(p, columns(b), rows)
                    check_circle(circle, linear(columns((p,) + b)), (p, b))
                    total += 1
    print(total, "counter constructions with d = 5 through 10, including nonnested blocks")
    for d in range(4, 19):
        n = 1 << d
        circle = list_cycle(rows[(), 4][0]) if d == 4 else counter(n + 1, (), rows)
        check_circle(circle, [((x << 1) % n) | (x >> (d - 1)) for x in range(n)], d)
    print("Direct binary rotations checked in dimensions 4 through 18")


def compose(F, G):
    return [F[i] for i in G]


def split_tests(circles):
    # N=16. R multiplies by X modulo X^4+X+1. R^16=R.
    ident = list(range(16))
    R = linear(columns((19,)))
    Ri = [R.index(x) for x in ident]
    seed = circles[(19,)]
    S = [seed[(seed.index(x)+1) % 16] for x in ident]
    F = compose(S, Ri)
    for B in (ident, R):
        factors = [F, R] if B == ident else [F, R, R, compose(Ri, Ri)]
        factors += [R, Ri] * ((16 - len(factors)) // 2)
        T = [None] * 16
        invB = [B.index(x) for x in ident]
        for j, H in enumerate(factors):
            require(sorted(H) == ident and sorted(x ^ H[x] for x in ident) == ident, H)
            for _ in range(j):
                H = compose(invB, compose(H, B))
            T[seed[15 - j]] = compose(H, B)
        succ = [S[x % 16] + 16*T[x % 16][x // 16] for x in range(256)]
        L = [R[x % 16] + 16*B[x // 16] for x in range(256)]
        check_circle(list_cycle(succ), L, B)
    print("Both return-map branches checked on 256 elements")


def count_inverse_pairs():
    """Count admissible replacements T, T^{-1} in the rotation case."""
    def key(v):
        return (v >> 2) & 1, ((v >> 1) & 1) ^ (v >> 3)

    keys = list(product(range(2), repeat=2))
    bins = {k: [v for v in range(16) if key(v) == k] for k in keys}
    domain = [x for k in keys for x in bins[k]]
    count = 0
    for choices in product(*(permutations(bins[k[::-1]]) for k in keys)):
        image = sum(choices, ())
        if (len({(2*x % 16) ^ y for x, y in zip(domain, image)}) == 16 and
                len({(2*y % 16) ^ x for x, y in zip(domain, image)}) == 16):
            count += 1
    require(count == 64, count)
    print("Admissible inverse pairs for squaring", count)


def small_obstructions():
    counts = []
    for n in (2, 4, 8):
        L = [(x*2 % n) | (x // (n//2)) for x in range(n)]
        count = 0
        for tail in permutations(range(1, n)):
            c = (0,) + tail
            count += len({L[x] ^ c[(i+1) % n] for i, x in enumerate(c)}) == n
        counts.append(count)
    require(counts == [0, 4, 0], counts)
    print("Squaring circles up to rotation for q = 2, 4, 8", counts)


if __name__ == "__main__":
    small_obstructions()
    rows = certificate_rows()
    circles = certificates()
    counter_tests(rows)
    split_tests(circles)
    count_inverse_pairs()
    print("All checks passed.")
