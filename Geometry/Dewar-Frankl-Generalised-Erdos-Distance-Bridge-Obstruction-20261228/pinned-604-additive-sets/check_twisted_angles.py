"""Small exact checks for twisted-angles.md. Python 3.10+, no packages."""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction as Q
from itertools import combinations


@dataclass(frozen=True)
class K:
    """a + b sqrt(2) + i(c + d sqrt(2))."""

    a: Q = Q()
    b: Q = Q()
    c: Q = Q()
    d: Q = Q()

    def __add__(self, v):
        return K(self.a + v.a, self.b + v.b, self.c + v.c, self.d + v.d)

    def __neg__(self):
        return K(-self.a, -self.b, -self.c, -self.d)

    def __sub__(self, v):
        return self + (-v)

    def __mul__(self, v):
        a, b, c, d = self.a, self.b, self.c, self.d
        e, f, g, h = v.a, v.b, v.c, v.d
        return K(
            a * e + 2 * b * f - c * g - 2 * d * h,
            a * f + b * e - c * h - d * g,
            a * g + 2 * b * h + c * e + 2 * d * f,
            a * h + b * g + c * f + d * e,
        )

    def bar(self):
        return K(self.a, self.b, -self.c, -self.d)

    def nu(self):
        return K(self.a, -self.b, -self.c, self.d)

    def __truediv__(self, v):
        adj = v.bar() * (v.bar() * v).nu()
        norm = v * adj
        assert norm.a and not (norm.b or norm.c or norm.d)
        return self * adj * K(Q(1, norm.a))


O = K()
I = K(c=1)
ONE = K(1)


def reconstruct(y, z, factor):
    """Read a+b/(x-p) from the two endpoint images and the factor."""
    p = (y - factor * z) / (ONE - factor)
    b = (y.nu() - z.nu()) * (y - p) * (z - p) / (z - y)
    a = y.nu() - b / (y - p)
    return p, a, b


def repeated_groups():
    # The involution negates i and sqrt(2). Real units have norm one.
    units = [ONE]
    for _ in range(8):
        units.append(units[-1] * K(3, 2))
    b0 = K(Q(3, 5), c=Q(4, 5))
    triples = 0
    groups = 0
    seen = set()
    for base in (O, K(1, 2, 1, -1)):
        for direction in (ONE, I, K(2, 0, 3)):
            for ray in (I, b0, b0.bar()):
                factor = ray / ray.bar()
                assert factor != ONE and factor.nu() * factor == ONE
                chords = [(base + direction * ray * t, base + direction * ray.bar() * t)
                          for t in units]
                maps = {reconstruct(y, z, factor) for y, z in chords}
                assert len(maps) == 1
                (p, a, b), = maps
                assert (p, a, b) == (base, base.nu(), direction * direction.nu())
                groups += 1
                for t in units:
                    x = base + direction * t
                    assert x.nu() == a + b / (x - p)
                    # For a fixed first-target line and pin the map is unique.
                    slope = direction * ray
                    line = slope / slope.bar()
                    key = (factor, line, base - line * base.bar(), x)
                    assert key not in seen
                    seen.add(key)
                    for y, z in chords:
                        assert y != z and z == p + (y - p) / factor
                        assert y - line * y.bar() == base - line * base.bar()
                        assert (y - z) / (y - z).bar() == -direction / direction.bar()
                        u = (z - x) / (y - x)
                        assert u * u.bar() == ONE and u.nu() == factor * u
                        triples += 1
    print(f"Repeated maps {groups}, first-target line and pin tests {len(seen)}, triples {triples}")


def image_circles():
    # The graph m(t)=1/(t-i) has a nonreal pole.
    inputs = [K(v) for v in range(-9, 10)]
    images = [ONE / (x - I) for x in inputs]
    # The inverse chart sends the image circle to the extended real line.
    assert all((v - I / K(2)) * (v - I / K(2)).bar() == ONE / K(4) for v in images)
    assert all(ONE / v + I == x for x, v in zip(inputs, images))
    tests = 0
    transforms = [lambda x: x, lambda x: -x, lambda x: x + ONE,
                  lambda x: ONE / (K(12) - x), lambda x: (K(10) + x) / (K(10) - x)]
    for f, g in combinations(transforms, 2):
        assert sum(f(x) == g(x) for x in inputs) <= 2
        tests += 1
    print(f"Generalized-circle chart tests {len(inputs)}, distinct real graph pairs {tests}")


def no_shared_nonunit():
    total = 0
    for s in (K(2), K(1, 0, 1), K(Q(-1, 2), 0, Q(1, 3))):
        assert s * s.bar() != ONE
        poles = set()
        for a in range(-4, 5):
            for c in range(-4, 5):
                if c == 0:
                    continue
                y = K(a, 0, c)
                p = (y - s * y.bar()) / (ONE - s)
                assert p.c and p not in poles
                poles.add(p)
        total += len(poles)
    print(f"Distinct poles for nonunit factors {total}")


if __name__ == "__main__":
    repeated_groups()
    image_circles()
    no_shared_nonunit()
