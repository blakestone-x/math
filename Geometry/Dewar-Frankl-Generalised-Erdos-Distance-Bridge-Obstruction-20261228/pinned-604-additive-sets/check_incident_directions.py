"""Finite probes for incident-directions.md. Standard library, Python 3.10+."""

from itertools import combinations, combinations_with_replacement, product
from math import comb, gcd, prod

if not __debug__:
    raise RuntimeError("Run with assertions")


def rank(rows):
    """Integer rank with fraction-free elimination."""
    basis = {}
    for v in rows:
        row = list(v)
        for i in range(len(row)):
            if not row[i]:
                continue
            if i not in basis:
                basis[i] = row
                break
            q = basis[i]
            row = [q[i]*a-row[i]*b for a, b in zip(row, q)]
            g = gcd(*row)
            if not g:
                break
            row = [x//g for x in row]
    return len(basis)


def evaluate(point, d):
    return [prod(point[i] for i in ix)
            for ix in combinations_with_replacement(range(len(point)), d)]


def contracted(d, groups, R, m, params):
    slots = list(combinations_with_replacement(range(R), m))
    position = {s: i for i, s in enumerate(slots)}
    for t, group in zip(params, groups):
        for point in group:
            e = evaluate(point, d)
            for rest in combinations_with_replacement(range(R), m-1):
                row = [0]*(len(slots)*len(e))
                for i in range(R):
                    offset = position[tuple(sorted((i,)+rest))]*len(e)
                    row[offset:offset+len(e)] = [a*t**i for a in e]
                yield row


def verify(groups, degree, m=2):
    R = len(groups)//2
    pts = [p for group in groups for p in group]
    assert len(pts) == len(set(pts)) and all(p[0] == 1 for p in pts)
    local, tested = [], []
    for d in range(degree+1):
        q = rank(evaluate(p, d) for p in pts)
        for selected in combinations(groups, m):
            assert rank(evaluate(p, d) for g in selected for p in g) == q
        # The local evaluation rank can be deficient.
        result = rank(contracted(d, groups, R, m, range(2*R)))
        assert result == comb(R+m-1, m)*q
        local.append(q)
        tested.append(result)
    print("  evaluation ranks", local, "contraction ranks", tested)
    return local[-1]


def grouped_examples():
    # Small analogues using just the strict Bezout thresholds m*a > D*e.
    r, m, d = 3, 2, 3
    line = [(1, j, -1) for j in range(12)]
    conic = [(1, j, j*j) for j in range(24)]
    other = [(1, j, -3) for j in range(8)]
    assert m*(len(line)//(2*r)) > d and m*(len(conic)//(2*r)) > 2*d
    groups = [line[i::6]+conic[i::6] for i in range(6)]
    print("line plus conic, fixed groups")
    assert verify(groups, d) == 9
    print("two lines plus conic, unrestricted residuals")
    full = [group + other[i::6] for i, group in enumerate(groups)]
    assert verify(full, d) == 10
    print("one group drops below threshold after a row deletion elsewhere")
    orphaned = line[1:]
    assert m*(len(orphaned)//(2*r)) <= d
    # Delete the whole deficient set. Its charge is below the old threshold.
    assert len(orphaned) < 2*r*(d//m+1)
    assert verify([conic[i::6] for i in range(6)], d) == 7
    print("binary directions")
    assert verify([[(1, i), (1, i+6)] for i in range(6)], d) == 4
    # A cluster of repeated directions need not have the property.
    repeated = [[(1, 0, 0)]*6 for _ in range(6)]
    repeated[0].append((1, 0, 1))
    assert rank(p for g in repeated for p in g) == 2
    assert rank(p for g in repeated[1:3] for p in g) == 1


def numerical_constants():
    for D in (16, 32, 64, 256):
        m, R = D//16, 4*D
        for e in range(1, D+1):
            assert m*((512*D*e)//(2*R)) > D*e
        assert m*((512**2*D*D)//(2*R)) > 512*D*D
        assert sum(comb(R+i-1, i) for i in range(m)) <= comb(R+m, m)
    for n in (1, 10, 1000, 10**50):
        D = 32*(2*n-1).bit_length()
        m, R = D//16, 4*D
        assert n*comb(D+2, 2)*comb(R+m, m) < 2**D
    print("group sizes and multiplicity inequalities passed")


if __name__ == "__main__":
    grouped_examples()
    numerical_constants()
