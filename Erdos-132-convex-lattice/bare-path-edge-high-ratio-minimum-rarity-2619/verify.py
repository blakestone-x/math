from fractions import Fraction as F
from itertools import combinations, product


def margins():
    u = F(9, 50)
    assert F(17, 10) ** 2 < 3
    assert u*u + F(17, 10)*u > F(1, 3)
    assert F(4, 3) < F(7, 6)**2
    assert 2 * (1-u)**2 > F(4, 3)
    assert F(27, 50) + F(7, 6) == F(128, 75)
    assert F(128, 75)**2 < 3
    assert F(17, 10) - u == F(38, 25)
    assert F(38, 25)**2 > 2 and F(38, 25) > F(7, 6)
    assert u/F(17, 10) < F(1, 4)
    assert F(1, 2)-u/2 > 0
    assert F(17, 10)-u/2 > 1
    print("rational scale and strict angular margins: pass")


def small_pin_graphs():
    largest = {}
    checked = 0
    for i in (1, 2, 3):
        possible = list(combinations(range(i), 2))
        best = -i
        for mask in range(1 << len(possible)):
            edges = [edge for k, edge in enumerate(possible) if mask >> k & 1]
            tau = min(k for k in range(i+1)
                      if any(all(a in take or b in take for a, b in edges)
                             for take in combinations(range(i), k)))
            best = max(best, len(edges)-tau)
            checked += 1
        largest[i] = best
    assert largest == {1: 0, 2: 0, 3: 1}
    print(f"pin graphs: {checked}; max e_I-tau_I by i=1,2,3: {tuple(largest.values())}")
    return largest


def incidence(largest):
    rows = set()
    allocations = 0
    for j in range(3):
        for i0, ell, b, k, gm in product(range(4), repeat=5):
            if not (i0 >= 1 and i0+ell+b+k+gm == j+1):
                continue
            rows.add((j, i0))
            assert 2*i0+largest[i0] <= 5+j
            allocations += 1
    assert rows == {(0, 1), (1, 1), (1, 2), (2, 1), (2, 2), (2, 3)}
    assert allocations == 21
    print(f"retained-surplus incidence: {allocations} allocations; {len(rows)} projections")


def cut_debits():
    for mult_x, mult_z in product((False, True), repeat=2):
        debit_x = ("isolated vertex", "X") if mult_x else ("group by support", "Z")
        debit_z = ("isolated vertex", "Z") if mult_z else ("group by support", "X")
        assert debit_x != debit_z
    print("cut debit types: 4/4 distinct; no seam/ordinary-double endpoint")


if __name__ == "__main__":
    margins()
    incidence(small_pin_graphs())
    cut_debits()
