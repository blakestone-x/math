"""Direct rational spin sums for the rank comparison, exact equality and plateau.

Root counting uses a common isolating polynomial to preserve ties.
Run with Python 3.12 and SymPy 1.14.0.
"""

from fractions import Fraction as Q
from itertools import combinations, product
from math import comb, prod
from sympy import Poly, Symbol, QQ, intervals

x = Symbol("x")


def polynomial(states, y, subset=()):
    """After removing sum of weights and cos(t)^sum(y), in x=tan(t)^2."""
    length = sum(y)
    counts = [Q(0)] * (length + 1)
    for spins, weight in states:
        j = sum(k for s, k in zip(spins, y) if s < 0)
        counts[j] += weight * prod(spins[i] for i in subset)
    assert counts == counts[::-1]
    norm = sum(weight for _, weight in states)
    coeffs = []
    for i in range(0, length + 1, 2):
        coeff = sum(
            w
            * sum(
                (-1) ** (i // 2 + r) * comb(j, r) * comb(length - j, i - r)
                for r in range(i + 1)
            )
            for j, w in enumerate(counts)
        )
        coeffs.append(coeff / norm)
    return Poly.from_list(coeffs[::-1], x, domain=QQ)


def states(n, fn):
    table = [(s, Q(fn(*s))) for s in product((-1, 1), repeat=n)]
    assert min(w for _, w in table) > 0
    return table


def rank_check(P, R, d):
    """Check |N_P - N_R| <= d throughout the first half period.
    A zero at pi/2 has multiplicity L - 2 deg(P) or L - 2 deg(R).
    Counting up to and including it negates the gap just before it.
    The second half follows by reflection.
    """
    assert P.eval(0) == 1 and R.eval(0) > 0
    a = b = 0
    for (lo, hi), multiplicities in intervals([P, R], eps=Q(1, 10**8)):
        assert lo > 0
        a += multiplicities.get(0, 0)
        b += multiplicities.get(1, 0)
        assert abs(a - b) <= d
    assert (a, b) == (P.degree(), R.degree())


def five(a, b, r, s, u):
    return 150 + 147 * a * b + 10 * (a + b) * (r + s + u) + 2 * (r * s + r * u + s * u)


def plateau(a, b, r, s, u, i, j, k):
    return five(a, b, r, s, u) * (36 + 17 * (i * j + i * k + j * k))


def four(a, b, r, s):
    return 1 + Q(1, 4) * a * b + Q(1, 9) * r * s + Q(1, 12) * (a + b) * (r + s)


def pairs(*s):
    return prod(3 + s[i] * s[i + 1] for i in range(0, len(s), 2))


def run():
    t4, t5, t8 = states(4, four), states(5, five), states(8, plateau)
    assert polynomial(t4, (0, 0, 1, 1)) == Poly(1 - x / 9, x, domain=QQ)
    assert polynomial(t4, (0, 0, 1, 1), (0, 1)) == Poly(Q(1, 4), x, domain=QQ)
    P, R = [polynomial(t8, (1,) * 8, A) for A in [(), (0, 1)]]
    P5, R5 = [polynomial(t5, (1,) * 5, A) for A in [(), (0, 1)]]
    common = Poly(1 - 17 * x / 12, x, domain=QQ)
    assert P == P5 * common and R == R5 * common
    assert R5 == Poly(Q(49, 50) - 7 * x / 5 + x * x / 25, x, domain=QQ)
    cap = Q(12, 17)
    threshold = Q(-P5.eval(cap) / R5.eval(cap))
    assert threshold == Q(34, 169)
    for h in [Q(0), Q(1, 10), threshold, Q(1, 2), Q(9, 10)]:
        total = P + R.mul_ground(h)
        roots = intervals(total, eps=Q(1, 10**9))
        (lo, hi), mult = roots[0]
        if h < threshold:
            assert hi < cap and mult == 1
        else:
            assert lo == hi == cap and mult == 1 + (h == threshold)
    print(
        "Four-spin equality verified. Plateau threshold", threshold, "at tan^2 =", cap
    )
    count = 0
    for table in [t4, t5, t8, states(6, pairs)]:
        n = len(table[0][0])
        for y in [(1,) * n, tuple(i % 3 for i in range(n)), (0, 0) + (1,) * (n - 2)]:
            F = polynomial(table, y)
            for d in range(1, n // 2 + 1):
                for A in combinations(range(n), 2 * d):
                    G = polynomial(table, y, A)
                    if G.eval(0) > 0:
                        rank_check(F, G, d)
                        count += 1
    print("Exact rank tests", count)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions")
    run()
