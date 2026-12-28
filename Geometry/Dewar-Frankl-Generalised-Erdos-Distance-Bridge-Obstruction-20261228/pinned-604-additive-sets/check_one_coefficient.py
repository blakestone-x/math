"""Exact Gaussian rational checks for one-coefficient.md, Python 3.10+."""

from dataclasses import dataclass
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import comb


@dataclass(frozen=True)
class C:
    a: Q
    b: Q = Q(0)

    def __add__(self, v):
        return C(self.a+v.a, self.b+v.b)

    def __sub__(self, v):
        return C(self.a-v.a, self.b-v.b)

    def __mul__(self, v):
        return C(self.a*v.a-self.b*v.b, self.a*v.b+self.b*v.a)

    def __truediv__(self, v):
        n = v.a**2+v.b**2
        z = self*v.bar()
        return C(Q(z.a, n), Q(z.b, n))

    def bar(self):
        return C(self.a, -self.b)


one = C(1)
pins = [C(a) for a in range(-3, 5)]
chords = [(C(a, b), C(a, -b)) for a, b in ((2, 1), (1, -3), (0, 4))]


def pin(x):
    return x*x+C(2, 3)*x+C(-1, 5)


def reading(x, y, z):
    return (z-x)/(y-z)*pin(x)/(y+C(2, 7))


def check_phases():
    checked = 0
    for c1, c2 in combinations(chords, 2):
        def minor(i, k):
            return reading(i, *c1)*reading(k, *c2)-reading(i, *c2)*reading(k, *c1)

        for i, k, l in permutations(pins, 3):
            ratio = minor(i, k)/minor(l, k)
            assert ratio == pin(i)/pin(l)*(i-k)/(l-k)
            assert ratio/ratio.bar() == pin(i)/pin(i).bar()*pin(l).bar()/pin(l)
            checked += 1
    print(f"relative phases from two chords, {checked} ordered witnesses")



def check_lines(formal):
    # Lift via a common affine map. In the formal case the two lists
    # have independent images and the lift need not be real on the pins.
    phase = C(3, 4)/C(5)
    a = phase*phase

    def lift(x):
        b = C(2, 1 if formal else 0)
        return phase*(b*x+C(13))

    count = 0
    for y, z in chords:
        h, ht = lift(y), lift(z)/a
        for x in pins:
            f, ft = lift(x), lift(x)/a
            assert (h.bar() != ht) == formal
            assert (f.bar() != ft) == (formal and x != C(0))
            assert f/ft == a
            r = (z-x)/(y-z)
            assert r*h/f+r.bar()*ht/ft == C(-1)
            u = (z-x)/(y-x)
            assert u == (a*ht-f)/(h-f)
            assert (a*ht-f)*(y-x) == (h-f)*(z-x)
            assert r*h/f != r
            count += 1
    print(f"lifted line equations, formal tildes={formal}, {count} incidences")


def check_mixed():
    # The monochromatic triple {0,1,2} is repeated. Mixed triples are not.
    sets = [{0, 1, 2, 3, 4}, {0, 1, 2, 5, 6}, {0, 1, 2, 7}]
    colors = [0, 0, 0, 1, 2, 2, 1, 1]
    mixed = set()
    minorities = 0
    for s in sets:
        b = len(s)
        m = b-max(sum(colors[i] == c for i in s) for c in set(colors))
        triples = {triple for triple in combinations(sorted(s), 3)
                   if len({colors[i] for i in triple}) > 1}
        assert 6*len(triples) >= b*m*(b-2)
        assert not (mixed & triples)
        mixed |= triples
        minorities += m
    assert len(mixed) <= comb(len(colors), 3)

    print(f"mixed witness triples {len(mixed)}, minority pins removed {minorities}")


def check_common_partners():
    x = C(0)
    circle = [C(a, b) for a in range(-5, 6) for b in range(-5, 6)
              if a*a+b*b == 25]
    count = 0
    for y, v, z, w in permutations(circle[:7], 4):
        gy = one/reading(x, y, z)
        gv = one/reading(x, v, z)
        ratio = (gy-one/reading(x, y, w))/(gv-one/reading(x, v, w))
        assert gy-ratio*gv == one/reading(x, y, v)
        assert gv-gy/ratio == one/reading(x, v, y)
        count += 1
    print(f"common partners recover both directed coefficients in {count} cases")



if __name__ == "__main__":
    check_phases()
    check_lines(False)
    check_lines(True)
    check_mixed()

    check_common_partners()
