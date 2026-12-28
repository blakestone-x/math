"""Finite exact checks for angle-denominators.md. Python 3.10+ standard library."""

from collections import defaultdict
from dataclasses import dataclass
from fractions import Fraction as Q
from functools import cache
from itertools import permutations
from math import isqrt, lcm, prod


@dataclass(frozen=True)
class G:
    a: Q = Q(0)
    b: Q = Q(0)

    def __add__(self, z):
        return G(self.a + z.a, self.b + z.b)

    def __sub__(self, z):
        return G(self.a - z.a, self.b - z.b)

    def __mul__(self, z):
        return G(self.a * z.a - self.b * z.b, self.a * z.b + self.b * z.a)

    def __truediv__(self, z):
        t = self * G(z.a, -z.b)
        return G(Q(t.a, z.norm()), Q(t.b, z.norm()))

    def norm(self):
        return self.a ** 2 + self.b ** 2

    def integral(self):
        return self.a.denominator == self.b.denominator == 1

    def denominator(self):
        return lcm(self.a.denominator, self.b.denominator)


ZERO, ONE, PI, BAR = G(), G(1), G(2, 1), G(2, -1)


@cache
def order(z, prime):
    """Order at a Gaussian prime dividing 3 or 5, for z nonzero."""
    assert z != ZERO
    d = z.denominator()
    a = z.a.numerator * (d // z.a.denominator)
    b = z.b.numerator * (d // z.b.denominator)
    base = 3 if prime == G(3) else 5
    prime = G(int(prime.a), int(prime.b))
    v = 0
    while d % base == 0:
        d //= base
        v -= 1
    modulus = prime.norm()
    while True:
        c, s = a * prime.a + b * prime.b, b * prime.a - a * prime.b
        if c % modulus or s % modulus:
            return v
        a, b = c // modulus, s // modulus
        v += 1


def angles(q):
    points = set()
    for a in range(-q, q + 1):
        b = isqrt(q * q - a * a)
        if a * a + b * b == q * q:
            for sign in (-1, 1):
                points.add(G(Q(a, q), Q(sign * b, q)))
    return points


def split_powers(q):
    out = []
    p = 2
    while q > 1:
        e = 0
        while q % p == 0:
            q //= p
            e += 1
        if e and p % 4 == 1:
            out.append(e)
        p += 1
    return out


def count_angles():
    largest = 0
    for q in range(1, 301):
        U = angles(q)
        exponents = split_powers(q)
        assert len(U) == 4 * prod(2 * e + 1 for e in exponents)
        largest = max(largest, len(U))
        # On the unit circle u/v is u times the conjugate of v.
        quotients = {u * G(v.a, -v.b) for u in U for v in U}
        assert len(quotients) == 4 * prod(4 * e + 1 for e in exponents)
        assert all(q * q % v.denominator() == 0 for v in quotients)
    print("Denominators 1..300, maximum angle count", largest)


def choose_groups():
    V = angles(5)
    grid = [G(x, y) for x in range(6) for y in range(6)]
    n = len(grid)
    arms, hits, selected_hits = 0, Q(0), Q(0)
    for x in grid:
        groups = defaultdict(list)
        for y in grid:
            if x != y:
                groups[(y - x).norm()].append(y)
        for circle in groups.values():
            choices = [[z for z in circle if (z - x) / (y - x) in V] for y in circle]
            hits += Q(sum(map(len, choices)), len(circle))
            selected = max(choices, key=len)
            arms += len(selected)
            selected_hits += Q(len(selected) ** 2, len(circle))
            for y, z in permutations(selected, 2):
                assert 25 % ((z - x) / (y - x)).denominator() == 0
    total = n * (n - 1)
    assert arms >= hits and selected_hits * total >= arms ** 2
    print("Grid reference test, circle probability", hits / total,
          "and selected arms", arms, "of", total)


def pole_groups():
    """Two-point groups selected by reflection on many vertical columns."""
    pins = {G(a, h) for a in range(5) for h in range(-1, 2)}
    columns = [Q(1, 5**100 * 3**50), Q(2**400, 5**20 * 3**20)]
    columns += [Q(a, 5**94 * 3**80) for a in (1, 2, 4, 7)]
    columns += [Q(a, 5**92 * 3**80) for a in (1, 2)]
    groups = [(ZERO, PI, BAR)]  # one rotation of negative order at PI
    for x in pins:
        for r in columns:
            for h in range(-3, x.b):
                if 2 * x.b - h <= 3:
                    groups.append((x, G(r, h), G(r, 2 * x.b - h)))
    assert len({(x, (y - x).norm()) for x, y, z in groups}) == len(groups)
    for x, y, z in groups:
        assert y != z and (y - x).norm() == (z - x).norm() > 0
    return pins, groups


def repeated_arcs():
    # This is a local test. The groups are too small for the asymptotic
    # crossing estimate, so their multiplicities are counted directly.
    pins, groups = pole_groups()
    A = {s for x, y, z in groups for s in (y, z)}
    arcs = groups + [(x, z, y) for x, y, z in groups]
    U = {(z - x) / (y - x) for x, y, z in arcs}
    assert all(u.norm() == 1 for u in U)
    print("Local example with", len(pins), "pins,", len(A),
          "targets and", len(groups), "selected circles")
    for place in (PI, BAR, G(3), None):
        if place:
            assert all(order(x, place) >= 0 for x in pins - {ZERO})
            b = max(abs(order(u, place)) for u in U)
            M = max(-order(y, place) for y in A)
            assert b == (0 if place == G(3) else 1)
            depth = lambda j: {y for y in A if -order(y, place) >= M - 4 * j * b}
            d = M
            name = {PI: "2+i", BAR: "2-i", G(3): "3"}[place]
        else:
            # Archimedean variant in bits, taking six bits per step.
            assert all(x.norm() <= 8 ** 2 for x in pins)
            M2 = max(y.norm() for y in A)
            depth = lambda j: {y for y in A if y.norm() * 2**(12 * j) >= M2}
            exp_2d = M2 / 8 ** 2
            name = "infinity"
        sizes = [len(depth(0)), len(depth(1))]
        j = 1
        while True:
            T, enlarged = depth(j), depth(j + 1)
            sizes.append(len(enlarged))
            assert all(z in enlarged for x, y, z in arcs if y in T)
            if len(enlarged) <= 2 * len(T):
                break
            j += 1
        if place:
            assert 8 * (j + 1) * b <= d
        else:
            assert 2**(24 * (j + 1)) <= exp_2d
        chord_pins = defaultdict(set)
        for x, y, z in arcs:
            if y in T or z in T:
                assert y in enlarged and z in enlarged
                chord_pins[y, z].add(x)
        total = 0
        for (y, z), centers in chord_pins.items():
            rotations = {x: (z - x) / (y - x) for x in centers}
            assert len(set(rotations.values())) == len(centers)
            for x, xx in permutations(centers, 2):
                u, v = rotations[x], rotations[xx]
                assert x == (z - u * y) / (ONE - u)
                assert u - v == (x - xx) * (u - ONE) / (y - xx)
                if place:
                    assert 3 * order(u - v, place) >= d
                    assert 4 * order(u / v - ONE, place) >= d
                else:
                    assert (u - v).norm() ** 3 * exp_2d <= 1
                    assert (u / v - ONE).norm() ** 4 * exp_2d <= 1
                total += 1
        assert total == sum(len(g) * (len(g) - 1) for g in chord_pins.values())
        assert total and max(map(len, chord_pins.values())) == 5
        print(" ", name, "level sizes", sizes, "ordered coincidences", total)


def projective_height():
    W = [ZERO, ONE, ONE / (PI * PI * PI), ONE / BAR, G(Q(4, 9), Q(11, 9))]
    poles = {p: max(-order(z, p) for z in W if z != ZERO)
             for p in (PI, BAR, G(3))}
    assert poles == {PI: 3, BAR: 1, G(3): 2}
    D = ONE
    for p, e in poles.items():
        for _ in range(e):
            D = D * p
    assert all((D * z).integral() for z in W)
    assert D.norm() == prod(p.norm()**e for p, e in poles.items())
    projective_squared = D.norm() * max(z.norm() for z in W)
    assert projective_squared == max((D * z).norm() for z in W)
    print("Gaussian LCD norm", D.norm(), "squared multiplicative height", projective_squared)


if __name__ == "__main__":
    count_angles()
    choose_groups()
    repeated_arcs()
    projective_height()
    print("All finite checks passed.")
