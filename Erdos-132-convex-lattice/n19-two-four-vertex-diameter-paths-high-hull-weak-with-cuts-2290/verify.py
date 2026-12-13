"""Exact branch checker: two P4s, a cut, weak gap, 19 sites.

Enumerate full single populations (no truncation), with the d-tests
inspired by 2276/no-seam.md. Python 3.10+, assertions required.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

A = "01234567"
junctions = ["12", "56"]
seams = ["01", "45", "23", "67"]


def ledger():
    for q in (1, 2):
        for i in range(12):
            for g in range(q, 12):
                for u, f, j in product(range(7-2*q), range(4*q+1), range(5-2*q)):
                    if 6-2*q-u+4*q-f-g+11-i+j >= 20:
                        assert (q, i, g, u, f, j) == (1, 0, 1, 0, 0, 2)


def populations(n, k=8):
    if k == 1:
        yield (n,)
    else:
        for x in range(n+1):
            for p in populations(n-x, k-1):
                yield (x,)+p


def skeleton(central, word):
    # Cut ends X and Y, in gaps 34 and 70 respectively.
    X, Y = ["x0"], ["y0"]
    cuts = [(X[0], Y[0])]
    for step in word:
        row = X if step == "X" else Y
        row.append(step.lower()+str(len(row)))
        cuts.append((X[-1], Y[-1]))
    arms = [(X[0], "7"), (X[-1], "0"), (Y[0], "3"), (Y[-1], "4")]
    H = list(A[:4])+X+list(A[4:])+Y
    D = {"04", "15", "26", "37", *central}
    marks = {"14", "05", "36", "27", "16", "25"}-D
    assert len(marks) == 4 and len(cuts) == len(H)-9
    mate = {z: set() for z in A}
    high = {z: set() for z in H}
    for x, y in D:
        mate[x].add(y)
        mate[y].add(x)
    for x, y in list(D | marks)+arms+cuts:
        high[x].add(y)
        high[y].add(x)
    N = {v: H[(j+1) % len(H)] for j, v in enumerate(H)}
    P = {x: y for y, x in N.items()}
    flank, pre, post = {}, {}, {}
    for j, v in enumerate(H):
        seq = H[j+1:]+H[:j]
        block = [x for x in seq if x in high[v]]
        assert block and block == seq[seq.index(block[0]):seq.index(block[-1])+1]
        assert not {N[v], P[v]} & high[v]
        flank[v] = {P[block[0]], N[block[-1]]}
        if v not in A:
            continue
        a = min(block.index(x) for x in mate[v])
        b = max(block.index(x) for x in mate[v])
        assert set(block[a:b+1]) == mate[v]
        pre[v], post[v] = block[:a], block[b+1:]
        for seq0, neighbor in ((pre[v], P[v]), (post[v], N[v])):
            assert len(seq0) <= 1
            for t in seq0:
                if t in A:
                    assert neighbor in mate[t]
                else:
                    assert neighbor not in A and neighbor in high[t]
    HH = [(x, y) for x, y in combinations(H, 2) if x in flank[y] and y in flank[x]]
    controller = {}
    for x, y in seams:
        assert N[x] == y
        pivots = mate[x] & mate[y]
        assert len(pivots) == 1
        controller[x] = controller[y] = next(iter(pivots))
    return high, N, P, pre, post, HH, controller, mate


def edges(skel, counts):
    base, N, P, pre, post, HH, controller, mate = skel
    high = {v: h.copy() for v, h in base.items()}
    # E = two ordinary junctions and all singles in their angular orders.
    single = {v: [v+":"+str(j) for j in range(n)] for v, n in zip(A, counts)}
    E = junctions + [x for v in A for x in single[v]]
    assert len(E)+len(base) == 19
    candidates = list(HH)
    for x in E:
        left, right = x[0], x[1] if x in junctions else x[0]
        high[x] = {left, right}
        for v in high[x]:
            high[v].add(x)
        candidates.extend([(x, P[left]), (x, N[right])])
    # Only a single imposes a controller test. Do not test at doubles.
    for x, y in combinations(E, 2):
        if x not in junctions and controller[x[0]] not in high[y]:
            continue
        if y not in junctions and controller[y[0]] not in high[x]:
            continue
        candidates.append((x, y))

    tests = {v: [] for v in high}
    for v in A:
        before, after = P[v]+v, v+N[v]
        row = pre[v] + ([before] if before in junctions else []) + single[v]
        row += ([after] if after in junctions else []) + post[v]
        assert set(row) == high[v]-mate[v] and len(row) == len(set(row))
        for j, x in enumerate(row):
            tests[x].append((v, set(row[:j]), set(row[j+1:])))

    def admitted(x, y):
        assert x != y and x not in high[y]
        for u, t in ((x, y), (y, x)):
            for v, left, right in tests[u]:
                # If t is the predecessor only the first may tie.
                # For the successor only the last may tie.
                l = t == N[v] or left-high[t]
                r = t == P[v] or right-high[t]
                if l and r:
                    return False
        return True

    admissible = {tuple(sorted((x, y))) for x, y in candidates if admitted(x, y)}
    return admissible


def jump_guards():
    # In both jumps x,y<1 and F(x), F(y)>sqrt(3)/2>1/2.
    # Occupied: 1-F(x) < x^2/6, so subtract < xy/18.
    a = Q(1, 2)-Q(2, 6**2)
    assert a/(1-a) == Q(4, 5)
    # Vacant: H+F(x),H+F(y) > sqrt(3); each |2x-y|<2.
    z = Q(1, 2)+Q(2*2, 8*3)
    assert z == Q(2, 3) < a/(1-a)


def main():
    ledger()
    jump_guards()
    rows = Counter()
    pending = []
    for central in product(("14", "05"), ("36", "27")):
        for c in range(2, 10):
            for word in product("XY", repeat=c-2):
                skel = skeleton(central, word)
                for counts in populations(9-c):
                    allowed = edges(skel, counts)
                    n = len(allowed)
                    rows[c, n] += 1
                    if n >= 20:
                        assert n == 20 and c == 2 and not word
                        assert {("0", "3"), ("4", "7"), ("12", "56")} <= allowed
                        pending.append((" ".join(central), "".join(map(str, counts))))
    for c in range(2, 10):
        total = sum(v for (k, n), v in rows.items() if k == c)
        assert total == 4*2**(c-2)*comb(16-c, 7)
        print("c =", c, "codes", total, "max", max(n for a, n in rows if a == c))
    assert sum(rows.values()) == 65536 and len(pending) == 16
    print("65536 codes; terminals: central edges | single counts | forced d pairs")
    for central, p in sorted(pending):
        print(central, "|", p, "| 03 47 J12-J56")
    print("incompatible occupied and vacant ratios: >4/5 versus <2/3")


if __name__ == "__main__":
    main()
