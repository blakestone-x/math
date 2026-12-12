"""Exact certificates for A(32,12,14) and A(32,12,16). Python 3.10+."""
from fractions import Fraction
from itertools import product
from math import gcd, lcm, perm, prod

N = 32
# Keys are (weight, excluded size).
# Rows give a, b, block lengths, alpha, beta, (A,...,G), multiplier.
CERTIFICATES = {
    (14, 2133): [
        (0, 0, (2, 4), -17, -4, (6, 63, -117, 63, -234, 221, 52), 9074),
        (1, 0, (2, 2, 2), 11, 5, (8, -202, 400, 209, -850, 875, 250), 7110),
        (1, 0, (2, 3), -30, -16, (12, -247, 494, 247, -988, 988, 312), 1045),
        (1, 1, (2, 2), -9, -2, (5313, 7648, -15704, 2519, -10244, 10556, 3120), 21),
        (4, 0, (), 59, 21, (-39, -68, 0, 19, 0, 0, 588), 1324),
    ],
    (16, 2644): [
        (0, 0, (2, 2, 2, 2), 8, 4, (0, 0, 0, 0, 0, 0, 1), 31593),
        (0, 0, (5,), 114, 57, (0, 0, -1, 0, 0, 1, 1), 7816),
        (0, 4, (), 133, 76, (0, -21, 0, 9, 0, 0, 49), 44),
        (1, 0, (2, 2, 2), 4, 4, (24, 192, -400, 183, -750, 775, 150), 170),
        (2, 0, (2, 2), -20, -8, (6, 54, -117, 50, -208, 221, 52), 1423),
    ],
}


def check_lattice(w, size, row):
    """Minimize n^2 q over the necessary integer lattice, using minimum V."""
    a, b, blocks, alpha, beta, q, multiplier = row
    A, B, C, D, E, F, G = q
    n = N - a - b - sum(blocks)
    if min(a, b, F, G) < 0 or n <= 0 or multiplier <= 0 or any(d < 2 for d in blocks):
        raise ValueError("Invalid certificate fields")
    if not blocks and (C or E or F):
        raise ValueError("Unexpected literal row")
    if F == 0 and (C or E):
        raise ValueError("Nonzero slope with zero quadratic coefficient")
    g = gcd(*blocks)
    step = lcm(n, g)
    least = None
    for Z in range(-size, size + 1):
        z = Z - alpha
        base = n * n * (A + B * z + D * z * z)
        slope = n * (C + E * z)
        j0 = (w - a) * Z - n * beta
        # With no blocks, only one j is possible. With blocks, take one
        # representative of each eligible class modulo lcm(n, g).
        reps = range(j0, j0 + step, g) if g else (j0,)
        for rep in reps:
            r = rep % n
            value = base + G * r * (n - r)
            if F:
                k = (-slope - 2 * F * rep) // (2 * F * step)
                j = rep + k * step
                value += min(x * (slope + F * x) for x in (j, j + step))
            if least is None or value < least:
                least = value
    if least < 0:
        raise ValueError(f"Negative lattice minimum {least} for {row}")
    return least


def moments(w, size, row):
    """Return the linear term and pair kernel from exact sampling counts."""
    a, b, blocks, alpha, beta, q, multiplier = row
    A, B, C, D, E, F, G = q
    n = N - a - b - sum(blocks)
    denominator = perm(N, N - n)
    m0 = m1 = Fraction(0)
    for labels in product(range(2), repeat=len(blocks)):
        ones = a + sum(d for d, x in zip(blocks, labels) if x)
        zeros = N - n - ones
        sign = (-1) ** sum(d - 1 for d, x in zip(blocks, labels) if not x)
        count = sign * perm(w, ones) * perm(N - w, zeros)
        m0 += Fraction(size * count, denominator)
        m1 += Fraction(size * count * (w - ones), denominator * n)

    L = (A + B * (m0 - alpha) + C * (m1 - beta)
         + D * alpha * (alpha - 2 * m0)
         + E * (alpha * beta - alpha * m1 - beta * m0)
         + F * beta * (beta - 2 * m1))

    def kernel(s):
        total = 0
        counts = (s, w - s, w - s, N - 2 * w + s)
        for labels in product(range(4), repeat=len(blocks)):
            used = [a, 0, 0, b]
            sign = 1
            for d, x in zip(blocks, labels):
                used[x] += d
                if x in (1, 2):
                    sign *= (-1) ** (d - 1)
            ways = prod(perm(t, u) for t, u in zip(counts, used))
            x = w - used[0] - used[1]
            y = w - used[0] - used[2]
            both = s - used[0]
            total += sign * ways * (D * n * n + E * n * y + F * x * y
                                    + G * (n * both - x * y))
        return Fraction(total, denominator * n * n)

    return L, kernel


def verify(w, size, rows):
    totals = [Fraction(0) for _ in range(w - 6 + 1)]
    minima = []
    for row in rows:
        minima.append(check_lattice(w, size, row))
        L, kernel = moments(w, size, row)
        diagonal = L + size * kernel(w)
        for s in range(len(totals)):
            totals[s] += row[-1] * (diagonal + size * (size - 1) * kernel(s))
    print(f"w = {w}, excluded size {size}, lattice minima {minima}")
    for s, value in enumerate(totals):
        print(f"  H({s}) = {value}")
    if max(totals) >= 0:
        raise ValueError("Strict negativity failed")
    print(f"Largest H(s) = {max(totals)} at s = {totals.index(max(totals))}")
    print(f"A(32,12,{w}) <= {size - 1}")


if __name__ == "__main__":
    for (weight, excluded), certificate in CERTIFICATES.items():
        verify(weight, excluded, certificate)
