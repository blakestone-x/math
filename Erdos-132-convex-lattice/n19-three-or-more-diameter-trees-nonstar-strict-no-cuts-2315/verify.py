"""Strict no-cut case with at least three diameter trees and a nonstar.

Diagnostic for budgets, 1838 readings, coverage and exact constants.
The computer-assisted local claim of 1838 is an input, not rerun here.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations, product

assert __debug__


def partitions(n, k, cap=19):
    # k nonincreasing parts, each at least 2.
    if k == 0:
        if n == 0:
            yield ()
        return
    for i in range(min(cap, n-2*k+2), 1, -1):
        for tail in partitions(n-i, k-1, i):
            yield (i,)+tail



def budgets():
    generous = Counter()
    four = []
    two = []
    sizes = 0
    for L in range(3, 10):
        for R in range(2*L, 20):
            for row in partitions(R, L):
                if row[0] < 4:
                    continue
                d = sum(x >= 3 for x in row)
                e = row.count(3)
                for u in range(max(0, 9-R), 20-R):
                    sizes += 1
                    a = R+u
                    for i in range(20-a):
                        b = 19-a-i
                        for j in range(min(R, b)+1):
                            if R-d + b+j < 20:
                                continue
                            assert j >= 1+u+i+d
                            assert 2*(u+i) <= 18-R-d
                            if i >= 4:
                                four.append((row, u, i, b, j))
                                continue
                            assert 2 <= b <= 10
                            for v in range(b+1):
                                q = b-v
                                if q > a or j-v > R-2*L:
                                    continue
                                for k in range(1, b+1):
                                    for eps in range(u+e+1):
                                        if eps+q+b-k+3*i+(i == 3) < 20:
                                            continue
                                        assert R+2*u+2*L+d-e+k-1 <= 16+(i == 3)
                                        generous[row, u, k] += 1
                                        if k == 1:
                                            assert min(R, j+1)+q > a+2*max(0, b-8)
                                        else:
                                            assert k == 2 and j-v == R-2*L
                                            two.append((row, u, i, b, j, v, q, eps))
    assert four == [((5,2,2), 0, 4, 6, 6)]
    assert two == [((5,2,2), 0, 3, 7, 5, 2, 5, 0),
                   ((4,3,2), 0, 3, 7, 6, 3, 4, 1)]
    print("shape_excess_rows", sizes)
    print("relaxed_by_shape_u_k", sorted(generous.items()))
    print("k2_shape_u_i_b_j_v_q_eps", two)
    print("i4_shape_u_i_b_j", four)


V = tuple(range(9))


def edge(i, j):
    return min(i, j), max(i, j)


def edges(seq):
    return {edge(int(i), int(j)) for i, j in seq}


D = edges("05 15 16 26 37 48".split())
M = edges("06 25 27 36 38 47 04 58".split())
G = {edge(i, (i+1) % 9) for i in V}


def meet(a, b):
    u, v = a
    x, y = b
    return bool(set(a) & set(b)) or u < x < v < y or x < u < y < v


def diagonals(a, b):
    i, j, k, l = sorted(a+b)
    return {(i,k), (j,l)}


def orders():
    actual = set()
    for tail in permutations(V[1:]):
        w = (0,)+tail
        chords = [edge(w.index(i), w.index(j)) for i, j in D]
        if all(meet(a, b) for a, b in combinations(chords, 2)):
            actual.add(w)
    expected = set()
    for path, swap, l, r, rev in product((False, True), repeat=5):
        w = list(V)
        if path:
            w[0], w[2], w[5], w[6] = 2, 0, 6, 5
        if swap:
            w[3], w[4], w[7], w[8] = 4, 3, 8, 7
        if l:
            w[3], w[7] = w[7], w[3]
        if r:
            w[4], w[8] = w[8], w[4]
        if rev:
            w.reverse()
        j = w.index(0)
        expected.add(tuple(w[j:]+w[:j]))
    assert actual == expected
    assert {f for f in combinations(V, 2) if f not in D and
            all(meet(f, a) or diagonals(f, a) <= D for a in D)} == M
    assert not G & (D | M)
    print("anchored_orders", len(actual), "possible_active_units", len(M))


TABLE = """087543 08 45 78 04 58
108654 01 08 56 06
123567 12 23 56 25
234678 23 34 67 27 36
321765 12 23 67 27 36
345781 34 45 78 38 47
432876 23 34 78 38 47
456802 08 45 56 04 58
543087 08 34 45 04 58
567013 01 56 67 06
567123 12 56 67 25
654108 01 45 56 06
654218 12 45 56 25
678234 23 67 78 27 36
765321 23 56 67 27 36
780345 08 34 78 38 47
801456 01 08 45 04 58
876432 34 67 78 38 47"""


def readings():
    rules = []
    for row in TABLE.splitlines():
        word, *pairs = row.split()
        w = tuple(map(int, word))
        B, P, K, T, Q, O = w  # T denotes F in the 1838 reading.
        assert len(set(w)) == 6
        assert sum((w[(i+1) % 6]-w[i]) % 9 for i in range(6)) in (9, 45)
        assert {edge(B, T), edge(P, Q), edge(K, O)} <= D
        need = {edge(B, P), edge(T, Q), edge(P, K)}
        lost = {edge(B, Q), edge(P, T)} & M
        assert len(need) == 3 and need == edges(pairs[:3]) and need <= G
        assert lost and lost == edges(pairs[3:])
        rules.append(need)
    masks = list(combinations(sorted(G), 6))
    assert all(any(s <= set(mask) for s in rules) for mask in masks)
    print("local_readings", len(rules), "covered_masks", len(masks))


def scale():
    assert F(4, 3) < F(116, 100)**2
    x = F(10, 11)
    assert (4*x**3-3*x)**2 < 1-F(21, 22)**2
    assert (8*F(21, 100))**2 < 3
    # 3-2 sqrt(2) < 43/250 < sqrt(3)/10
    assert (3-F(43, 250))**2 < 8 and F(43, 250)**2 < F(3, 100)
    assert F(17, 10)**2 < 3
    print("scale_ok")


if __name__ == "__main__":
    budgets()
    orders()
    readings()
    scale()
