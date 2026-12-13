"""Exact arithmetic diagnostics, not a numerical proof."""
from fractions import Fraction as F
from itertools import product, combinations_with_replacement


def slabs():
    # Side one. Area entries measured in quarters, arbitrary artificial
    # contact costs satisfying the aggregate bound. Includes zero costs.
    checks = 0
    rows = [(a, d) for a in range(1, 5) for d in (0, 1, 2, 3, 4)]
    rows.sort(key=lambda x: F(x[1], x[0]))
    for data in combinations_with_replacement(rows, 5):
        whole = sum(a for a, _ in data)
        if sum(d for _, d in data) > whole:
            continue
        area = cost = 0
        for a, d in data:
            area += a
            cost += d
            if area >= 4:
                break
        assert 4 <= area <= 8 and cost + 1 <= 9
        checks += 1
    return checks


def weighted():
    # S symmetric nonnegative, B_ij=S_ij/A_j. Test extreme area ratios.
    checks, nonsym = 0, 0
    for areas in product((1, 7, 10**6), repeat=3):
        for x, y, z in product((F(0), F(1,128)), repeat=3):
            S = [[0, x, y], [x, 0, z], [y, z, 0]]
            for i, A in enumerate(areas):
                S[i][i] = A - sum(S[i]) - F(A, 128)
            E = [[F(S[i][j], areas[j]) - (i == j)
                  for j in range(3)] for i in range(3)]
            assert all(sum(abs(row[j]) for row in E) <= F(1,16)
                       for j in range(3))
            assert all(E[i][j]/areas[i] == E[j][i]/areas[j]
                       for i, j in product(range(3), repeat=2))
            nonsym += any(E[i][j] != E[j][i]
                          for i, j in product(range(3), repeat=2))
            for h in product((-11, 0, 1, 19), repeat=3):
                w = [sum(q*v for q, v in zip(row, h)) for row in E]
                assert 256*sum(a*a/A for a, A in zip(w, areas)) <= sum(
                    F(v*v, A) for v, A in zip(h, areas))
                checks += 1
    return checks, nonsym


def jacobian():
    checks = 0
    for x, y, z, w in product(range(-5, 6), repeat=4):
        # D=1/64 times the integer matrix; test the unscaled determinant.
        J = (64+x)*(64+w) - y*z
        assert J == 4096 + 64*(x+w) + x*w-y*z
        assert 2*abs(x*w-y*z) <= x*x + y*y + z*z + w*w
        assert 2048 <= J <= 8192
        checks += 1
    return checks


if __name__ == "__main__":
    assert __debug__
    print("grid initial segments:", slabs())
    print("weighted vectors; nonsymmetric matrices:", *weighted())
    print("Jacobian matrices:", jacobian())
