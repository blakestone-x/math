"""Check the discrete ledger rows and terminal cell readings.

This intentionally includes infeasible words. Geometry and the ledger
itself are proved in the text, not inferred from these tests.
"""
from collections import Counter
from itertools import product


def cells(a, b):
    x = y = 0
    blocks = []
    for j, w in enumerate((a, b)):
        x += j
        y += j
        block = [(x, 100 + y)]
        for step in w:
            x += step == 0
            y += step == 1
            block.append((x, 100 + y))
        blocks.append(block)
    return blocks, list(range(x + 1)) + list(range(100, 101 + y))


def consecutive(hull, expected):
    assert len(set(expected)) == len(expected)
    offset = hull.index(expected[0])
    order = dict(zip(hull[offset:] + hull[:offset], range(len(hull))))
    assert sorted(expected, key=order.get) == expected


def full(a, b, two):
    # End in an advance of the first coordinate.
    if a[-1] == 1:
        a, b = tuple(1-x for x in a), tuple(1-x for x in b)
    (L, E), hull = cells(a, b)
    (Z, R), (W, RR) = L[-2:]
    N, S = E[0]
    assert R == RR and Z < W < N < 100 <= R < S
    assert Z not in {p for edge in E for p in edge}
    if two:
        consecutive(hull, [W, N, R, S, Z])
    else:
        U, V = L[-3]
        assert U == Z and 100 <= V < R
        consecutive(hull, [W, N, V, R, S, Z])


def half(a, flip):
    # Read K2 first, followed by the unpruned nonstar path.
    path = a[::-1]
    if flip:
        path = tuple(1-x for x in path)
    (edge, L), _ = cells((), path)
    (W, R), = edge
    N, S = L[0]
    P, Q = L[-1]
    assert W < N < P < 100 <= R < S < Q
    Z, T = -1, 99
    hull = [Z, *range(P+1), T, *range(100, Q+1)]
    consecutive(hull, [W, N, T, R, S, Z])
    # Which actives could meet the cut sites nearest W,R?
    # Allow the far active even on a nonsingleton shore, a relaxation.
    arms_Z, arms_T = {R, P}, {W, Q}
    assert not (arms_Z | arms_T) & {N, S}
    assert W not in arms_Z and R not in arms_T


def main():
    words = candidates = 0
    rows = Counter()
    # With 2 components there are 4 + length actives and >=2 cut sites.
    for length in range(14):
        for word in product((0, 1), repeat=length):
            for split in range(length+1):
                words += 1
                a, b = word[:split], word[split:]
                if len(set(a)) < 2:
                    if len(set(b)) < 2:
                        continue  # all stars
                    a, b = b[::-1], a[::-1]
                beta = 1 + bool(b)
                u = sum(x == y for block in (a, b)
                        for x, y in zip(block, block[1:]))
                if beta+u > 2:
                    continue
                candidates += 1
                switches = length - beta - u
                for j, d in product(range(3), repeat=2):
                    room = j - d - beta - u
                    if room < 0:
                        continue
                    for i, miss, extra, arm in product(range(room+1), repeat=4):
                        defect = u+i+miss+extra+arm
                        if defect+beta > j-d or miss > switches:
                            continue
                        if 4+length+j+i+2*(1+extra) > 19:
                            continue
                        rows[j, d, beta, defect] += 1
                        if (j, d) == (2, 0):
                            full(a, b, True)
                        elif (j, d) == (1, 0):
                            assert not b and not defect
                            full(a, b, False)
                        else:
                            assert (j, d) == (2, 1) and not b and not defect
                            for flip in (False, True):
                                half(a, flip)
    assert set(rows) == {(2,0,1,0), (2,0,1,1), (2,0,2,0),
                         (1,0,1,0), (2,1,1,0)}
    print("ordered words", words, "after nonstar and beta+u<=2", candidates)
    for key in sorted(rows):
        print("j,d,beta,defect", *key, "profiles", rows[key])


if __name__ == "__main__":
    main()
