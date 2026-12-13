"""Integer diagnostics for the component identity, standard library only."""
from itertools import combinations, product
from collections import Counter


def grids(s, t):
    cells = list(product(range(s), range(t)))
    for h in range(max(s, t), s+t):
        for edges in combinations(cells, h):
            if len({i for i, _ in edges}) < s:
                continue
            if len({j for _, j in edges}) < t:
                continue
            if any(x[1] > y[1] for x, y in zip(edges, edges[1:])):
                continue
            yield edges


def components(s, t, edges):
    parts = [{x} for x in range(s+t)]
    deg = Counter()
    for i, j in edges:
        A = next(z for z in parts if i in z)
        B = next(z for z in parts if s+j in z)
        assert A is not B
        parts.remove(B)
        A.update(B)
        deg.update((i, s+j))
    assert all(min(map(deg.get, p)) >= 1 for p in parts)
    return parts, deg


def verify():
    grid_count = ledger_count = rich = 0
    low = Counter()
    for x, y in product(range(1, 5), repeat=2):
        a = x+y
        if a < 3:
            continue
        for edges in grids(x, y):
            grid_count += 1
            parts, deg = components(x, y, edges)
            cells = [(i, x+j) for i, j in edges]
            ext = cells+[(j, i+a) for i, j in cells]+[(a, a+x)]
            steps = [(k-i, l-j) for (i, j), (k, l) in zip(ext, ext[1:])]
            B = (1, 1)
            directions = {(1, 0), (0, 1)}
            h = len(cells)
            assert steps[h-1] == steps[-1] == B
            assert steps[h:] == [(j, i) for i, j in steps[:h]]
            assert set(steps) <= directions | {B}
            s = steps[:h].count(B)
            b = sum(steps[j] in directions and steps[j-1] == B
                    for j in range(h))
            u = sum(steps[j] in directions and steps[j-1] == steps[j]
                    for j in range(h))
            turns = sum({steps[j], steps[j-1]} == directions
                        for j in range(h))
            assert a == 2*s+b+u+turns
            assert s == len(parts) == a-h
            assert b == sum(len(p) > 2 for p in parts)
            assert u == sum(max(z-2, 0) for z in deg.values())
            for q in range(1, s+1):
                slots = 2*(s-q)+turns
                for g in range(q, q+4):
                    # The ledger depends on c and the number of singles
                    # only through terms canceled in N-n.
                    c = 2*g+3
                    for j, e, ac, i in product(range(a-u-2*q+1),
                                                range(slots+1),
                                                range(4*q+1), range(5)):
                        k = slots-e+4*q-ac
                        singles = (e + 2*ac + i) % 5
                        n = a+c+j+singles+i
                        N = e+ac+c-g+2*j+singles
                        assert N-n == j+2*q-g-i-b-u-k
                        ledger_count += 1
                        if N <= n:
                            continue
                        rich += 1
                        assert g+i+k <= a-1-b-2*u
                        if max(deg.values()) == a-1:
                            assert (a, g, i, k, j, N-n) == (3, 1, 0, 0, 1, 1)
                            low["two shared edges"] += 1
                        if a == 4 and h > 2:
                            assert h == 3 and max(deg.values()) == 2
                            assert g+i+k <= 2 and j <= 2
                            if i == 1:
                                assert (g, k, j, e, ac) == (1, 0, 2, 1, 4)
                            low["path"] += 1
                        if a == 4 and h == 2:
                            assert g+i+k <= 3 and i <= 2
                            if i == 2:
                                assert (q, g, k, j, N-n) == (1, 1, 0, 2, 1)
                            if i == 1 and g == 2:
                                assert (k, j) == (0, 4-2*q)
                            low["matching"] += 1
    print("ordered diameter grids:", grid_count)
    print("integer ledgers:", ledger_count)
    print("strict-excess ledgers:", rich)
    for name in sorted(low):
        print(name + " strict-excess checks:", low[name])


if __name__ == "__main__":
    verify()
