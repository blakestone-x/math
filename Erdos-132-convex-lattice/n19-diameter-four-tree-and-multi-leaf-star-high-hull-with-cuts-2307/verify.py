"""Diameter-four tree plus a star, n=19, at least nine actives, with cuts.

Diagnostic only. The theorem gives the inequalities analytically.
"""
from fractions import Fraction as F
from itertools import combinations, permutations, product


assert __debug__


def edge(x, y):
    return min(x, y), max(x, y)


def meet(e, f):
    a, b = e
    c, d = f
    return a == c or a == d or b == c or b == d or a < c < b < d or c < a < d < b


def order():
    D = {(0,4), (1,4), (1,5), (2,5), (3,6), (3,7)}
    V = tuple(range(8))
    valid = set()
    for tail in permutations(V[1:]):
        w = (0,) + tail
        diameters = [edge(w.index(i), w.index(j)) for i, j in D]
        if all(meet(e, f) for e, f in combinations(diameters, 2)):
            valid.add(w)
    expected = set()
    for reverse, leaves, path in product((False, True), repeat=3):
        w = list(V)
        if leaves:
            w[6], w[7] = 7, 6
        if path:
            w[0], w[2], w[4], w[5] = 2, 0, 5, 4
        if reverse:
            w.reverse()
        j = w.index(0)
        expected.add(tuple(w[j:]+w[:j]))
    assert valid == expected
    assert {e for e in D if not ({1,7} & set(e))} == {(0,4), (2,5), (3,6)}
    at = [F(2*i+1,2) for i in V]
    gaps = {(i, j) for i, j in combinations(V, 2)
            if all(meet((at[i], at[j]), d) for d in D)}
    assert gaps == {(2,5), (3,7)}
    print("reduced_orders", len(valid), "opposed_gap_starts", sorted(gaps))


def placements(u):
    # Pendant counts at left, center, right of the spine, and star.
    for left in range(1, u+2):
        for center in range(0, u+1):
            for right in range(1, u+2):
                t = 4+u-left-center-right
                if t < 2:
                    continue
                degrees = left+1, center+2, right+1, t
                assert sum(x-2 for x in degrees) == u
                siblings = left-1 + max(0, center-1) + right-1 + t-1
                assert siblings == u+1-(center > 0)
                yield (left, center, right, t), siblings


def ledger():
    unit_rows = 0
    finalists = []
    # 8+u active, at least two inactive.
    for u in range(1, 10):
        for i in range(11-u):
            b = 11-u-i
            for r in (1, 2):
                for c in range(2*r, b+1):
                    for s in range(5):
                        for o in range(5-2*r):
                            if s+o > b-c:
                                continue
                            unit = (6-2*r) + 4*r + (c-r) + (b-c+s+o)
                            if unit < 20:
                                continue
                            unit_rows += 1
                            assert s >= 1 and 2*(i+u) <= 8-c+r and i <= 2
                            # Epsilon: minimum pairs on all active letters.
                            # k: paths on B. q: A to B minimum pairs.
                            for eps in range(u+2):
                                for k in range(1, b+1):
                                    for q in range(b-c-o+1):
                                        if eps+q+b-k+3*i < 20:
                                            continue
                                        assert q >= 9-2*i
                                        assert 2*u+c-r <= 3
                                        finalists.append((u,i,b,r,c,s,o,eps,k,q))
    assert finalists == [(1,1,9,1,2,4,0,2,1,7), (1,2,8,1,2,4,1,2,1,5)]
    print("unit_rows", unit_rows)
    print("both_budgets_u_i_b_r_c_s_o_eps_k_q", finalists)
    shapes = [len(list(placements(u))) for u in range(1, 10)]
    assert shapes == [(u+1)*(u+2)*(u+3)//6 for u in range(1,10)]
    print("ordered_shapes_by_u", shapes)
    count = 0
    for u, i, b, r, c, s, o, eps, k, q in finalists:
        assert q == b-c-o and s == 4
        for shape, cap in placements(u):
            if eps > cap:
                continue
            left, center, right, t = shape
            assert eps == cap and t in (2,3)
            assert shape in ((1,0,1,3), (1,0,2,2), (2,0,1,2))
            # t=2: matched spans imply a seam at m where a nonleaf
            # forces >w. t=3: the two tree spans are at most 2m.
            count += 1
    assert count == 6
    print("rows_with_leaf_placement", count)


def scale():
    assert F(4, 3) < F(116, 100)**2      # D < 1.16
    assert F(1, 27) < F(3, 64)           # 1/(3 sqrt(3)) < sqrt(3)/8
    print("scale_ok")


if __name__ == "__main__":
    order()
    ledger()
    scale()
