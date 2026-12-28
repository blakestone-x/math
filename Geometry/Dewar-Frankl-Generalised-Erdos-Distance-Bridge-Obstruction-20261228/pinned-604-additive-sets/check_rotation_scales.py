"""Exact finite examples for rotation-scales.md. Python 3.10+, stdlib."""
from collections import defaultdict
from dataclasses import dataclass
from fractions import Fraction as Q
from functools import cmp_to_key
from itertools import combinations, product


@dataclass(frozen=True)
class G:
    a: Q
    b: Q

    def __add__(self, other):
        return G(self.a+other.a, self.b+other.b)

    def __neg__(self):
        return G(-self.a, -self.b)

    def __sub__(self, other):
        return self + (-other)

    def __mul__(self, other):
        return G(self.a*other.a-self.b*other.b, self.b*other.a+self.a*other.b)

    def __truediv__(self, other):
        t = self*other.bar()
        return G(Q(t.a, other.norm()), Q(t.b, other.norm()))

    def norm(self):
        return self.a**2+self.b**2

    def bar(self):
        return G(self.a, -self.b)


zero, one = G(0, 0), G(1, 0)


def angle(a, b):
    def half(v):
        return v.b < 0 or (v.b == 0 and v.a < 0)
    if half(a) != half(b):
        return 1 if half(a) else -1
    cross = a.a*b.b-a.b*b.a
    return (cross < 0)-(cross > 0)


def triples(P, j):
    for x in P:
        circles = defaultdict(list)
        for y in P:
            if y != x:
                circles[(y-x).norm()].append(y)
        for radius, circle in circles.items():
            circle.sort(key=cmp_to_key(lambda a, b: angle(a-x, b-x)))
            s = len(circle)
            if s < 2*j:
                continue
            for i, y in enumerate(circle):
                for step in range(j, 2*j):
                    yield x, y, circle[(i+step) % s], radius, step


def r(u):
    return u/(one-u)


def recover(lam):
    assert lam != lam.bar()
    rv = (lam.bar()-one)/(lam-lam.bar())
    ru = lam*rv
    return ru/(one+ru), rv/(one+rv)


def test(j):
    P = [G(a, b) for a, b in product(range(-2, 3), repeat=2)]
    # Allow unrelated nonzero complex units for the two roles of each site.
    p = {a: a+G(3, -4) for a in P}
    t = {a: G(1, 2)*a+G(9, 0) for a in P}
    assert all(p[a] != t[a] and p[a] != zero and t[a] != zero for a in P)
    table = defaultdict(list)
    angles = defaultdict(dict)
    chords = defaultdict(list)
    center = G(3, 0)
    nested = defaultdict(int)
    count = changed = 0
    for x, y, z, radius, step in triples(P, j):
        count += 1
        u = (z-x)/(y-x)
        assert u.norm() == 1 and u != one
        g, gp = r(u)*p[x]/t[y], r(one/u)*p[x]/t[z]
        assert r(u)+r(one/u) == -one
        assert -(g*t[y])/(gp*t[z]) == u
        assert g*t[y]+gp*t[z] == -p[x]
        # CH (5) transformation with separate choices of scales.
        alpha = u*t[z]/t[y]
        beta = (one-u)*t[z]/p[x]
        assert g == alpha/beta and gp == -one/beta
        chords[y, z].append((x, u, g))
        for a, v, b in ((y, u, g), (z, one/u, gp)):
            c = b/p[x]
            assert c*t[a]+(c*t[a]).bar() == -one
            table[a].append((x, v, c))
            if x in angles[a, v]:
                assert angles[a, v][x] == b
            angles[a, v][x] = b
        # Change of scales by a nonconstant affine function, as in (10).
        if x == center:
            continue
        fx, fy, fz = x-center, y-center, z-center
        T, Tz, Px = t[y]*fy, t[z]*fz, p[x]*fx
        assert g*T+gp*Tz == -Px
        w = -(g*T)/(gp*Tz)
        assert w == u*fy/fz and w != u
        assert (w.norm() == 1) == (fy.norm() == fz.norm())
        if w.norm() == 1:
            nested[x, radius, step] += 1
            changed += 1
    assert changed and max(nested.values()) <= 2

    solves = 0
    for a, rows in table.items():
        for (x, v, c), (xx, vv, cc) in combinations(rows, 2):
            if x == xx:
                continue
            det = c*cc.bar()-cc*c.bar()
            assert (det == zero) == (v == vv)
            if det != zero:
                assert (c.bar()-cc.bar())/det == t[a]
                solves += 1
    assert solves > 0
    repeats = 0
    for rows in chords.values():
        for (x, u, g), (xx, uu, gg) in combinations(rows, 2):
            assert x != xx and u != uu
            for same in angles.values():
                if x in same and xx in same:
                    ratio = same[xx]/same[x]
                    assert ratio == p[xx]/p[x]
                    lam = (g/gg)*ratio
                    assert recover(lam) == (u, uu)
                    repeats += 1
    assert repeats > 0
    print(f"j={j}, triples={count}, two-pin solves={solves}, "
          f"repeated measurements with common chord={repeats}")
    print(f"  nonconstant change preserves {changed} unit rotations, "
          f"max per pin/radius/step={max(nested.values())}")


def single_prediction():
    # One rotation at each target. For every nontranslation h in §3,
    # all pairs representing it must have the same two original slopes.
    inputs = [G(x, y) for x, y in product(range(-2, 3), repeat=2)]
    families = defaultdict(list)
    for i, y in enumerate(inputs):
        a = G(1, i % 6)
        u = -a/a.bar()
        f = one-u, u*y
        families[f[0]].append(f[1])
    assert sum(len(set(vals)) for vals in families.values()) == len(inputs)
    maps = defaultdict(list)
    for a, vals in families.items():
        for b, more in families.items():
            slope = a/b
            for z, w in product(vals, more):
                maps[slope, z-slope*w].append((a, b))
    nontranslations = {h: v for h, v in maps.items() if h[0] != one}
    assert all(len(set(v)) == 1 and len(v) <= max(map(len, families.values()))
               for v in nontranslations.values())
    print(f"single prediction: slopes={len(families)}, "
          f"distinct nontranslation maps={len(nontranslations)}")


if __name__ == "__main__":
    test(1)
    test(2)
    single_prediction()
