"""Exact finite examples for the binary m=5 projective problem. Python 3.10+."""
from itertools import combinations
from collections import Counter


def check(condition, message):
    if not condition:
        raise ValueError(message)


def dot(x, y):
    return (x & y).bit_count() % 2


def isotropic_lines():
    # Coordinates numbered 0,1,2,3. Pair 0 with 1 and 2 with 3.
    def orthogonal(x, y):
        swap = ((x & 5) << 1) | ((x & 10) >> 1)
        return dot(swap, y) == 0

    lines = [(x, y, x ^ y) for x, y in combinations(range(1, 16), 2)
             if y < (x ^ y) and orthogonal(x, y)]
    check(len(lines) == 15, "line count")
    check(all(sum(v in line for line in lines) == 3 for v in range(1, 16)), "degrees")
    counts = Counter(sum(bool(set(u) & set(v)) for u, v in combinations(four, 2))
                     for four in combinations(lines, 4))
    check(max(counts) == 4, "four-line bound")
    print("Four isotropic lines, histogram of intersecting pairs:", dict(sorted(counts.items())))
    return lines


def example8():
    # Use four low bits for the common core and four high bits for the lines.
    return [{x + (y << 4) for x in range(16) if not dot(x, h)
             for y in (0, *line) if x or y}
            for h, line in enumerate(isotropic_lines(), 1)]


def compact(n):
    normals = (4, 5, 6, 8, 9, 10, 13, 14, 15)
    omitted = set(range(1, 16)) - set(normals)
    check(len({a ^ b for a, b in combinations(omitted, 2)}) == 15, "pair sums")
    if n == 8:
        pairs = [(3, 5), (3, 4), (7, 11), (1, 14), (2, 9), (4, 9), (2, 8), (6, 8), (1, 12)]
    else:
        # The graph of multiplication by a on <1, X> inside F_8, then a vertical line.
        def times_x(a):
            return (2*a) ^ (11 if a >= 4 else 0)  # X^3 + X + 1
        pairs = [(1 + 4*a, 2 + 4*times_x(a)) for a in range(8)] + [(4, 8)]
    lines = [(p, q, p ^ q) for p, q in pairs]
    check(max(sum(x in line for line in lines) for x in range(1, 2**(n-4))) == 10-n,
          "maximum incidence")
    return [{x + (y << 4) for x in range(16) if not dot(x, h)
             for y in (0, *line) if x or y}
            for h, line in zip(normals, lines)]


def example7(planes):
    # D has nonzero vectors 1,2,3 in the dual. The other bits encode the quotient.
    dual = [(1, 2)]
    for d, (a, b) in enumerate(planes, 1):
        other = 2 if d == 1 else 1
        for v in (a, b, a ^ b):
            for twist in (0, other):
                dual.append((d, (v << 2) ^ twist))
    return [{x for x in range(1, 128) if not dot(a, x) and not dot(b, x)}
            for a, b in dual]


def audit(name, n, edges, tau, witness, minimum):
    # Vertices are bit positions. Each nonempty subfamily is visited once.
    check(len({frozenset(e) for e in edges}) == len(edges), "repeated edge")
    for e in edges:
        check(len(e) == 31 and min(e) > 0 and max(e) < 2**n, "edge size")
        check(all((x ^ y) in e for x, y in combinations(e, 2)), "not a subspace")
    masks = [sum(1 << x for x in e) for e in edges]
    ambient = range(1, 2**n)
    best = 2**n
    empty = 0

    def visit(start, union, common):
        nonlocal best, empty
        for j in range(start, len(masks)):
            u, c = union | masks[j], common & masks[j]
            if not c:
                best = min(best, u.bit_count())
                empty += 1
            visit(j+1, u, c)

    visit(0, 0, -1)
    check(best == minimum and best > 90 and empty > 0, "local condition")
    hits = [sum(1 << j for j, e in enumerate(edges) if x in e) for x in ambient]
    full = (1 << len(edges)) - 1
    if tau == 3:
        check(all((u | v) != full for u, v in combinations(hits, 2)), "two-point cover")
    else:
        check(tau == 2 and full not in hits, "one-point cover")
    check(len(witness) == tau and all(set(witness) & e for e in edges), "witness")
    print(f"{name}: {len(edges)} edges, {full} nonempty subfamilies, "
          f"{empty} with empty intersection, minimum union among them {best}, "
          f"tau={tau}, transversal={witness}")


if __name__ == "__main__":
    # Two plane triples. The first has one intersecting pair, the second none.
    audit("n=7, type I", 7, example7([(1, 2), (1, 4), (8, 16)]), 2, (32, 4), 94)
    audit("n=7, type II", 7, example7([(1, 2), (4, 8), (5, 16)]), 2, (64, 8), 94)
    audit("n=8", 8, example8(), 3, (1, 2, 3), 94)
    audit("n=8, compact", 8, compact(8), 3, (1, 2, 3), 98)
    audit("n=9, compact", 9, compact(9), 3, (1, 2, 3), 110)
    print("All checks passed.")
