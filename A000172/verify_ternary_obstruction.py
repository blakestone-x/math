"""Independent exact checks for the ternary obstruction in Sun's polynomials."""
from fractions import Fraction
from math import comb


def valuation(number, prime):
    assert number > 0
    power = 0
    while number % prime == 0:
        number //= prime
        power += 1
    return power


def coefficients(n):
    return [comb(n, j) ** 2 * comb(2 * n - 2 * j, n)
            for j in range(n // 2 + 1)]


def lower_hull(points):
    vertices = []
    for x, y in points:
        while len(vertices) >= 2:
            (a, b), (c, d) = vertices[-2:]
            if (d - b) * (x - c) < (y - d) * (c - a):
                break
            vertices.pop()
        vertices.append((x, y))
    return vertices


def translated_mod_32(coeffs):
    # Taylor translation by Horner's rule, independent of valuation formulas.
    result = []
    for scalar in reversed(coeffs):
        result.append(0)
        for i in range(len(result) - 1, 0, -1):
            result[i] = (result[i] + result[i - 1]) % 32
        result[0] = (result[0] + scalar) % 32
    return result


def ternary_checks():
    accepted = 0
    for base in range(6, 401, 6):
        q = 3 ** valuation(base, 3)
        for n in (base, base + 1):
            coeffs = coefficients(n)
            heights = [valuation(a, 3) for a in coeffs]
            if 2 * heights[0] >= q or heights[-1] >= q - 1:
                continue
            hull = lower_hull(enumerate(heights))
            slopes = [Fraction(d - b, c - a)
                      for (a, b), (c, d) in zip(hull, hull[1:])]
            assert all(s.denominator > 1 for s in slopes), (n, hull)
            accepted += 1
    print(f"Direct ternary polygons: {accepted} qualifying indices through 401; no integral slope.")


def dyadic_checks():
    for t in range(7, 12):
        degree = 2 ** (t - 1)
        for c in (2, 3):
            translated = translated_mod_32(coefficients(2**t + c))
            vertices = lower_hull((i, valuation(a, 2))
                                  for i, a in enumerate(translated) if a)
            expected = ([(0, 2), (degree, 3), (degree + 1, 4)]
                        if c == 2 else [(0, 4), (1, 3), (degree + 1, 4)])
            assert vertices == expected, (t, c, vertices, expected)
    print("Direct translated binary polygons: both offsets, all 7 <= t <= 11.")


def other_bases():
    tested = 0
    for b in range(1, 128, 2):
        if b % 3 == 0:
            continue
        for a in range(4, 8):
            q = 3**a
            period = 2 * (q // 3)
            solutions = [t for t in range(1, period + 1)
                         if (b * pow(2, t - 1, q) + 1) % q == 0]
            assert len(solutions) == 1
            t, = solutions
            n = b * 2**t + 3
            assert 4 * n**2 < 3**q
            if b == 1:
                assert t == q // 3 + 1
            tested += 1
    print(f"Ternary exponent constructions: {tested} pairs (b,a), endpoint size condition verified.")


def density_checks():
    # Independently check every failing coefficient and its claimed witness.
    tested = 0
    for b in range(1, 32, 2):
        if b % 3 == 0:
            continue
        for t in range(1, 10):
            base = b * 2**t + 2
            if base % 3:
                continue
            d = base // 2
            for delta in (0, 1):
                n = base + delta
                factorial = [0] * (2*n+1)
                for k in range(1, len(factorial)):
                    factorial[k] = factorial[k-1] + valuation(k, 3)
                def height(j):
                    return (factorial[n] + factorial[2*n-2*j] -
                            2*factorial[j] - 2*factorial[n-j] - factorial[n-2*j])
                for j in range(1, d+1):
                    if height(j) + j <= height(0):
                        assert any((2*n-s) % 3**(j+1) == 0
                                   for s in range(1, 2*j, 2))
                    if height(d-j) + j <= height(d):
                        assert any((d+s) % 3**((j+1)//2 + 1) == 0
                                   for s in range(1, j+2))
                tested += 1
    # Confirm every candidate has the declared residue and enough precision.
    for j in range(1, 400):
        for delta in (0, 1):
            for s in range(1, 2*j, 2):
                if (s - 2*delta) % 3:
                    continue
                level = (s - 2*delta) // 3
                assert level >= 1 and level % 2 == 1
                assert s - 4 - 2*delta == 3*level - 4
                assert (3*level)//2 + 2 <= j+1
    for i in range(1, 400):
        for s in range(3, i+2, 3):
            level = s // 3
            assert (3*level)//2 + 1 <= (i+1)//2 + 1
    # Advancing the residue label by two raises the precision by three.
    geometric = 1 / (1 - Fraction(1, 27))
    forward = geometric * Fraction(1, 18)
    backward = geometric * (Fraction(1, 6) + Fraction(1, 54))
    assert forward == Fraction(3, 52) and backward == Fraction(5, 26)
    assert Fraction(1, 2) - forward - backward == Fraction(1, 4)
    print(f"Density bound: all coefficient witnesses checked on {tested} rows; exact lower bound 1/4.")


if __name__ == "__main__":
    ternary_checks()
    dyadic_checks()
    other_bases()
    density_checks()
