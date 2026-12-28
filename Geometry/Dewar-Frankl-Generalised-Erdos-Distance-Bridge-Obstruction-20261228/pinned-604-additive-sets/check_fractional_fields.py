"""Exact checks for fractional-fields.md. Python 3.10+ standard library."""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product


class K(tuple):
    """Basis a^i w^j ordered by 2*i+j, a^3=2, w^2+w+1=0, a real."""

    def __add__(self, v):
        return K(x+y for x, y in zip(self, v))

    def __neg__(self):
        return K(-x for x in self)

    def __sub__(self, v):
        return self + (-v)

    def __mul__(self, v):
        result = [0]*6
        for i, x in enumerate(self):
            if not x:
                continue
            for j, y in enumerate(v):
                if not y:
                    continue
                power = i//2+j//2
                coeff = (1 if power < 3 else 2)*x*y
                b = 2*(power % 3)
                e = i % 2+j % 2
                if e == 2:
                    result[b] -= coeff
                    result[b+1] -= coeff
                else:
                    result[b+e] += coeff
        return K(result)

    def bar(self):
        r = list(self)
        for i in (0, 2, 4):
            r[i] -= self[i+1]
            r[i+1] *= -1
        return K(r)

    def sigma(self):
        # a -> w*a, w -> w.
        x, y, u, v, b, c = self
        return K((x, y, -v, u-v, c-b, -b))

    @lru_cache(None)
    def inv(self):
        t = self.sigma()*self.sigma().sigma()
        adj = t*(self*t).bar()
        norm = adj*self
        assert norm[0] and not any(norm[1:])
        return K(Q(x, norm[0]) for x in adj)

    def __truediv__(self, v):
        return self*v.inv()

    def norm2(self):
        return self*self.bar()


def E(u, v=0):
    return K((u, v, 0, 0, 0, 0))


zero, one, w = E(0), E(1), E(0, 1)
a = K((0, 0, 1, 0, 0, 0))


def second_coordinate():
    assert a*a*a == E(2) and w*w+w+one == zero
    assert a.sigma() == w*a
    assert a.bar().sigma() != a.sigma().bar()
    # Finite F=Q(w) inputs including conjugate pairs and also infinity.
    P = [one/(E(u, v)-a) for u, v in product(range(-1, 2), repeat=2)]
    P.append(zero)
    c = a-a.sigma()
    groups = pairs = 0
    for x in P:
        assert x.sigma() == x/(one+c*x)
        lines = {}
        by_radius = defaultdict(list)
        for y in P:
            if x != y:
                by_radius[(x-y).norm2()].append(y)
        for R, targets in by_radius.items():
            groups += 1
            h = R.sigma()*(c*x+one)/R
            m = h*(c*x+one)
            b = x.bar().sigma()-m*x.bar()+h*c*R
            assert m*x.bar()+b != x.bar().sigma()
            assert (m, b) not in lines
            lines[m, b] = R
            assert (b-x.bar().sigma()+m*x.bar())*(c*x+one)/(m*c) == R
            for y in targets:
                assert y.bar().sigma() == m*y.bar()+b
            for y, z in combinations(targets, 2):
                pairs += 1
                assert m == (y.bar().sigma()-z.bar().sigma())/(y.bar()-z.bar())
    assert pairs
    print(f"noncommuting embedding: sites={len(P)}, circles={groups}, equal pairs={pairs}")


def short_cycles():
    P = [E(u, v) for u, v in product(range(-1, 2), repeat=2)]
    pins = {x: x+a for x in P}
    targets = {x: x+w*a for x in P}
    cycles = nonreal = 0
    for y, z in combinations(P, 2):
        labels = []
        for x in P:
            if (x-y).norm2() != (x-z).norm2():
                continue
            u = (z-x)/(y-x)
            g = u/(one-u)*pins[x]/targets[y]
            gp = one/(u-one)*pins[x]/targets[z]
            assert pins[x]+g*targets[y]+gp*targets[z] == zero
            assert pins[x]*x+g*targets[y]*y+gp*targets[z]*z == zero
            labels.append((u, g, gp))
        for (u, g, gp), (v, h, hp) in combinations(labels, 2):
            lam = g*hp/(h*gp)
            assert lam == u/v and not any(lam[2:])
            cycles += 1
            if lam[1]:
                nonreal += 1
                assert (lam-E(lam[0]))/E(lam[1]) == w
    assert nonreal
    print(f"four-edge cycles={cycles}, generating Q(w) individually={nonreal}")


if __name__ == "__main__":
    second_coordinate()
    short_cycles()
