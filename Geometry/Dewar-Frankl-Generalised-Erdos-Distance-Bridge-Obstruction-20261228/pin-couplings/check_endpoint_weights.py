"""Integer checks for endpoint-weights.md. Use python3 -I, assertions enabled."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import prod


def symbols(d):
    return list(product(range(d), repeat=2))


def moves(d, v, x, i):
    """Equation (6) in either order of the split coordinates."""
    j = 1 - i
    for s, t in symbols(d):
        y = ((x[i] + v * (s - x[i])) % d, t)
        z = (s, (x[j] + v * (t - x[j])) % d)
        yield (y[::-1], z[::-1]) if i else (y, z)


def lifts():
    cases = 0
    for p, k in [(5, 1), (5, 2), (13, 1)]:
        d = p**k
        for r, unit, i in product(range(1, k + 2), [1, 2, -1], [0, 1]):
            j = 1 - i
            step = p**r
            v = step * unit
            for x in [(0, 0), (2*d+3, 7*step+1), (d-1, d-2)]:
                # Enumerate y_1 lifts mod d*step and y_2 mod d. Integrality
                # at side 1 requires y_1 = x_1 mod step. Multiplication by
                # u_1 = (unit*step)^-1 then determines z_1 mod d.
                observed = []
                for a in range(x[i] % step, d*step, step):
                    z1 = (x[i] + ((a-x[i])//step)*pow(unit, -1, d)) % d
                    for b in range(d):
                        z2 = (x[j] + v*(b-x[j])) % d
                        y, z = (a % d, b), (z1, z2)
                        observed.append((y[::-1], z[::-1]) if i else (y, z))
                assert len(observed) == d*d
                assert Counter(observed) == Counter(moves(d, v, x, i))
                cases += 1
    print("integral lift checks including r > k", cases)


SCALE = 5


class Law:
    """Mass proportional to root^2 and weight equal to w / SCALE."""

    def __init__(self, d, root, weight):
        self.root = {s: root(*s) for s in symbols(d)}
        self.w = {s: weight(*s) if self.root[s] else 0 for s in self.root}
        self.mass = {s: u*u for s, u in self.root.items()}
        self.weighted = {s: self.mass[s]*self.w[s] for s in self.root}
        self.total = sum(self.mass.values())
        self.peak = max(self.weighted.values())
        self.width = sum(self.w.values())
        self.projected_peak, self.projected_width = [], []
        for i in (0, 1):
            m, w = Counter(), Counter()
            for s in self.root:
                m[s[i]] += self.weighted[s]
                w[s[i]] = max(w[s[i]], self.w[s])
            self.projected_peak.append(max(m.values()))
            self.projected_width.append(sum(w.values()))


def examples(d):
    unit = lambda a, b: SCALE
    return [
        Law(d, lambda a, b: int(a == b == 0), unit),
        Law(d, lambda a, b: 1, unit),
        Law(d, lambda a, b: int(a == 0), unit),
        Law(d, lambda a, b: int(b == 0), unit),
        Law(d, lambda a, b: int((2*a-b+1) % d == 0), unit),
        Law(d, lambda a, b: 1+(2*a+3*b) % 4, lambda a, b: (a+2*b+1) % 6),
        Law(d, lambda a, b: 7 if a == b else 1, lambda a, b: (4*a+b) % 6),
    ]


def local():
    d = 5
    laws = examples(d)
    fixed_checks = 0
    joint_checks = 0
    omission_checks = 0
    for i, g, h in product((0, 1), laws, laws):
        j = 1-i
        # Two arbitrary omission sets. Check the step giving the factor
        # of omitted mass before using any near-coset comparison.
        omit_y = {s for s in symbols(d) if (2*s[i]+s[j]) % d == 0}
        omit_z = {s for s in symbols(d) if s[i] == s[j]}
        gy = sum(g.mass[y] for y in omit_y)
        hz = sum(h.mass[z] for z in omit_z)
        fixed, yo, zo = Counter(), Counter(), Counter()
        first = g.projected_peak[i] * h.projected_width[i]
        second = h.projected_peak[j] * g.projected_width[j]
        for x in symbols(d):
            for y, z in moves(d, 0, x, i):
                term = g.root[y]*g.w[y]*h.root[z]*h.w[z]
                fixed[x] += term
                yo[x] += term * (y in omit_y)
                zo[x] += term * (z in omit_z)
            assert fixed[x]**2 <= first*second
            fixed_checks += 1
        # A point pin and the two line directions attain normalized sum d.
        if g is laws[2+i] and h is laws[3-i]:
            assert fixed[0, 0] == d*d*SCALE**2
            assert fixed[0, 0]**2 == first*second
        for f in laws:
            def integrate(values):
                return sum(f.weighted[x]*values[x] for x in symbols(d))

            # Equation (9), denominators cleared. Repeat with one omitted
            # endpoint set in each orientation.
            joint = f.peak**2 * g.width*h.width * SCALE**2
            assert integrate(fixed)**2 <= joint*g.total*h.total
            assert integrate(yo)**2 <= joint*gy*h.total
            assert integrate(zo)**2 <= joint*g.total*hz
            joint_checks += 3
            # Integrate the pin before applying Cauchy. The argument in
            # section 3 bounds the first factor by pin projection maximum
            # times omitted y mass times output width, or exchanges y,z.
            pin = sum(f.weighted.values())
            ybound = f.projected_peak[i] * gy*SCALE * h.projected_width[i]
            zbound = f.projected_peak[j] * hz*SCALE * g.projected_width[j]
            assert integrate(yo)**2 <= ybound * pin * second
            assert integrate(zo)**2 <= zbound * pin * first
            omission_checks += 2
    print("fixed-pin, joint and projected omission bounds",
          fixed_checks, joint_checks, omission_checks)
    print("opposite line factor at the point pin, both orientations", d)


def balls():
    p, k = 5, 2
    d = p**k
    depths = range(k+1)
    cases = 0
    for i, v, x in product((0, 1), (0, p, 2*p, -p), [(0, 0), (12, 4)]):
        for a, b in product(depths, repeat=2):
            # Center both balls at the pin. Test different widths even
            # when one side has depth k and is a single point.
            count = 0
            for y, z in moves(d, v, x, i):
                if all((y[j]-x[j]) % p**a == (z[j]-x[j]) % p**b == 0
                       for j in (0, 1)):
                    count += 1
            assert count*count <= p**(2*(k-a)+2*(k-b))
            cases += 1
    print("unequal ball depths allowed, ordered tests", cases)


def selector():
    primes = [5, 13, 17, 29, 37]
    multiplicities = []
    counts = []
    for bits in product((0, 1), repeat=len(primes)):
        m = prod(p*p for p, bit in zip(primes, bits) if not bit)
        multiplicities.append(m)
        counts.append(m * prod(p*p for p, bit in zip(primes, bits) if bit))
    assert len(set(counts)) == 1
    assert sum(multiplicities) == prod(1+p*p for p in primes)
    assert sum(counts) == prod(2*p*p for p in primes)
    print("selector strings, joint labels and complete labels",
          len(counts), sum(multiplicities), sum(counts))


def exponents():
    a, tau, b = F(1, 8), F(1, 16), F(1, 40)
    kappa, loss, euler = F(1, 400), F(1, 400), F(1, 1000)
    n, y, tail = F(4, 5), F(9, 50), F(9, 20)
    assert tau == a/2 and tau/2 > (b-loss)/2
    assert n > y+b and tail-y > y
    assert n-2*a-b > tail and n-2*b > tail
    assert y/2 - 3*b == F(3, 200)
    normal = 3*kappa+euler-(b-loss)/2
    exceptional = 3*kappa+euler+n-F(99, 100)
    assert exceptional < normal == -F(11, 4000) < -F(1, 400)
    print("regular and exceptional dyadic exponents", normal, exceptional)


if __name__ == "__main__":
    assert __debug__
    lifts()
    local()
    balls()
    selector()
    exponents()
