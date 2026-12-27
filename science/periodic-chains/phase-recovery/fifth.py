"""Exact order-five and single-setting certificates for the 16-site column.

Run with Python 3.9+ and assertions enabled. The proof calculation uses
integer arithmetic. As a separate check it compares the transfer calculation
with the original Bloch matrices in a finite field.
"""
from itertools import permutations
from math import isqrt

COLUMN = (1, 1, 1, 1, 1, 0, 1, 1)
COLUMN += tuple(1 - a for a in COLUMN)
IDENTITY = tuple(tuple(int(i == j) for j in range(4)) for i in range(4))
ZERO = ((0, 0, 0, 0),) * 4
ORDER = 5
BOUNDS = {ORDER: 3 * (4 + ORDER), None: 4 * 16 * 3}
PHASES = (1, -1)


def word(spacing, sign):
    return tuple(COLUMN[j // spacing] if j % spacing == 0
                 else int(j % spacing == sign % spacing)
                 for j in range(16 * spacing))


def transfer(u, order):
    """Product over sites at s=1 (order=None) or through a specified order.

    P[j] stores the coefficient of s**j. The update is left multiplication
    by a companion matrix with first row (-4,-6,-4,-1) + s*(-r,l+r-12u,-l,0).
    Only the first row changes. The next three are shifted down from P.
    """
    fixed = order is None
    P = [IDENTITY] + [ZERO] * (0 if fixed else order)
    for i, bit in enumerate(u):
        left = 3 * (u[i - 1] + bit)
        right = 3 * (bit + u[(i + 1) % len(u)])
        middle = left + right - 12 * bit
        for j in range(len(P) - 1, -1, -1):
            a, b, c, d = P[j]
            e, f, g, _ = P[j] if fixed else (P[j - 1] if j else ZERO)
            top = tuple(-4 * a[k] - 6 * b[k] - 4 * c[k] - d[k]
                        - right * e[k] + middle * f[k] - left * g[k]
                        for k in range(4))
            P[j] = (top, a, b, c)
    return P


def determinant(P, phase):
    """Coefficients of det(P - phase*I) by the 24 signed permutations."""
    r = len(P)
    answer = [0] * r
    for perm in permutations(range(4)):
        inversions = sum(perm[i] > perm[j] for j in range(4) for i in range(j))
        acc = [(-1) ** inversions] + [0] * (r - 1)
        for i, j in enumerate(perm):
            entry = [matrix[i][j] for matrix in P]
            if i == j:
                entry[0] -= phase
            acc = [sum(entry[k] * acc[m - k] for k in range(m + 1))
                   for m in range(r)]
        answer = [a + b for a, b in zip(answer, acc)]
    return answer


def differences(row):
    """Newton coefficients at the first element of a unit-step row."""
    while row:
        yield row[0]
        row = [b - a for a, b in zip(row, row[1:])]


def certify(order):
    bound = BOUNDS[order]
    values = {phase: [] for phase in PHASES}
    for L in range(3, 4 + bound + 1):
        plus, minus = (transfer(word(L, sign), order) for sign in PHASES)
        for phase in PHASES:
            a, b = determinant(plus, phase), determinant(minus, phase)
            assert a[:-1] == b[:-1]
            values[phase].append(a[-1] - b[-1])
    print("Order five" if order == ORDER else "Full determinant at s=1")
    for phase in PHASES:
        direct, *row = values[phase]
        assert direct > 0 and len(row) == bound + 1
        coeff = list(differences(row))
        count = 13 if order == ORDER else 55
        assert all(v < 0 for v in coeff[:count])
        assert all(v == 0 for v in coeff[count:])
        print(f"  h={2 * phase:+d}, L=3 gives {direct}, L=4 gives {row[0]}")
        print(f"  Newton orders 0..{count-1} strictly negative, {count}..{bound} zero")
        if order == ORDER:
            print("  Nonzero Newton coefficients", coeff[:count])


def direct_determinant(u, phase, s, prime):
    """A separate calculation from all physical bonds at Z=+1 or -1."""
    from check import det
    n = len(u)
    A = [[0] * n for _ in u]
    for i in range(n):
        A[i][i] -= 16 + 12 * s * u[i]
        for offset in (1, 2):
            j = (i + offset) % n
            stiffness = 4 + 3 * s * (u[i] + u[j]) if offset == 1 else 1
            wrap = phase if i + offset >= n else 1
            A[i][i] += stiffness
            A[j][j] += stiffness
            A[i][j] -= wrap * stiffness
            A[j][i] -= wrap * stiffness
    return det(A, prime)


def interpolate(row, prime):
    """Return the first six coefficients from values at 0, 1, ..., n.

    The determinant of an n-by-n affine matrix has degree at most n.
    Update binom(s,j) by multiplying by (s-j)/(j+1) modulo s**6.
    """
    basis = [1] + [0] * ORDER
    result = [0] * (ORDER + 1)
    for j, v in enumerate(differences(row)):
        result = [(a + v * b) % prime for a, b in zip(result, basis)]
        inv = pow(j + 1, -1, prime)
        basis = [((basis[k - 1] if k else 0) - j * basis[k]) * inv % prime
                 for k in range(ORDER + 1)]
    return result


def independent_check():
    prime = 1000003
    assert all(prime % k for k in range(2, isqrt(prime) + 1))
    for L in (3, 4, 5):
        for sign in PHASES:
            u = word(L, sign)
            P = transfer(u, ORDER)
            full = transfer(u, None)
            for phase in PHASES:
                row = [direct_determinant(u, phase, s, prime)
                       for s in range(len(u) + 1)]
                assert row[1] == determinant(full, phase)[0] % prime
                assert interpolate(row, prime) == [x % prime for x in determinant(P, phase)]
    print("Physical matrices at L=3,4,5 passed for each word and both phases")
    print("Checked s=1 and orders zero through five modulo", prime)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    certify(ORDER)
    certify(None)
    independent_check()
