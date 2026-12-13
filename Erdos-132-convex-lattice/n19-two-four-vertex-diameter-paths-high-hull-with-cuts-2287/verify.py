"""Exact diagnostics for the two P4s, cut present, m<w.
No geometry is sampled. The 1838 local claim is an input.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def scale():
    D, W, r = Q("1.09"), Q(".103"), Q("1.732")
    a, h, t = map(Q, (".288", ".409", ".589"))

    def lower(x):
        return 1-x**2/2+x**4/24-x**6/720

    assert lower(a) > (1+1/D)/2
    assert lower(h) > 1/D
    assert lower(t) > (3-D*D)/(2*D)
    assert 4*a+2*h+2*t > Q(22, 7)
    assert r*r < 3 and W*(r+W) > D*D-1 and 9*W < 1
    print("D < 1.09, w < .103, 9m < 1: guards pass")


A = "01234567"
matching = {"04", "15", "26", "37"}
hinges = (("14", "05"), ("36", "27"))
seams = {"01", "45", "23", "67"}
ordinary = {"12", "56"}


def orders():
    # Any two-chain monotone graph with matching and P4 + P4.
    off = [x+y for x in A[:4] for y in A[4:] if x+y not in matching]
    found = set()
    for extra in combinations(off, 2):
        edges = sorted(matching | set(extra))
        if any(x[1] > y[1] for x, y in zip(edges, edges[1:])):
            continue
        if len(set("".join(extra))) == 4 and len({int(t) % 4 for t in "".join(extra)}) == 4:
            found.add(frozenset(extra))
    assert found == set(map(frozenset, product(*hinges)))
    print("two-chain diameter orders:", len(found))


def subsets(s):
    s = sorted(s)
    for j in range(len(s)+1):
        for z in combinations(s, j):
            yield set(z)


def ledger():
    # Relax g and f independently within valid ranges; F is the
    # matching count. No lower bound on F from seam counts is used.
    count = Counter()
    for i in range(12):
        b = 11-i
        for q in (1, 2):
            for c in range(2*q, b+1):
                for s, o in product(range(5), range(5-2*q)):
                    j = s+o
                    if j+c > b:
                        continue
                    for u, f, g in product(range(7-2*q), range(4*q+1), range(q, c+1)):
                        if j < 3-q+i+u+f+g-q:
                            continue
                        assert i <= 3
                        for F in range(min(8, b-c-o)+1):
                            for k in range(1+(i >= 1), b+1):
                                if F+b-k+3*i+(i == 3) < 20:
                                    continue
                                count[i, q] += 1
                                assert i in (2, 3)
                                if i == 2:
                                    assert (q, c, o, k, F, s, u, f) == (1, 2, 0, 2, 7, 4, 0, 0)
                                elif q == 2:
                                    assert (c, o, k, F, s, u, f) == (4, 0, 2, 4, 4, 0, 0)
                                else:
                                    assert c <= 3 and o > 0 and j >= 5+u
    assert set(count) == {(2, 1), (3, 1), (3, 2)}
    print("relaxed counts by (i,q):", sorted(count.items()))


def colorable(vertices, edges):
    # Every diameter or unit among colored labels must be bichromatic.
    labels = sorted(vertices)
    for assignment in product(range(2), repeat=len(labels)):
        col = dict(zip(labels, assignment))
        if all(col[x] != col[y] for x, y in edges if {x, y} <= vertices):
            return True
    return False


def colors():
    n1 = n2 = 0
    cut = {"XY", "X7", "X0", "Y3", "Y4"}
    cut2 = {"UV", "U5", "U6", "V1", "V2"}
    for central in product(*hinges):
        D = matching | set(central)
        all_hinge = {"14", "05", "36", "27"}
        units = (all_hinge-set(central)) | {"16", "25"} | cut
        for omitted in A:
            assert not colorable(set(A+"XY")-{omitted}, D | units)
            n1 += 1
        # Reconstruct attached actives from the exact seam pairs.
        pivots = set()
        for x, y in seams:
            mates = {v for v in A if all("".join(sorted((v, z))) in D for z in (x, y))}
            assert len(mates) == 1
            pivots.update(mates)
        assert pivots == set("".join(central)) and len(pivots) == 4
        assert not colorable(pivots | set("XYUV"), D | cut | cut2)
        n2 += 1
    print("impossible two-path colorings (i=2,q=1) / (i=3,q=2):", n1, n2)


def readings():
    def pair(x, y):
        return "".join(sorted((x, y)))

    rules = []
    for row in ("012456", "456012", "321765", "765321"):
        b, p, k, f, q, r = row
        assert len(set(row)) == 6
        ordered = "".join(sorted(row))
        assert row in ordered*2 or row[::-1] in ordered*2
        assert {pair(b, f), pair(p, q), pair(k, r)} <= matching
        req = {pair(b, p), pair(f, q), pair(p, k)}
        ban = {pair(b, q), pair(p, f)}
        assert req <= seams | ordinary and len(req) == 3
        assert ban in list(map(set, hinges))
        rules.append((req, ban))
    eligible = rejected = 0
    for central in product(*hinges):
        slots = ({"14", "05", "36", "27"}-set(central)) | {"16", "25"}
        for M in subsets(slots):
            u = 4-len(M)
            for J in subsets(seams | ordinary):
                if len(J) < 5+u:
                    continue
                eligible += 1
                rejected += any(req <= J and not ban.isdisjoint(M) for req, ban in rules)
    assert eligible == rejected > 0
    print("1838 readings:", len(rules), "one-jump i=3 masks / rejected:", eligible, rejected)


if __name__ == "__main__":
    scale()
    orders()
    ledger()
    colors()
    readings()
