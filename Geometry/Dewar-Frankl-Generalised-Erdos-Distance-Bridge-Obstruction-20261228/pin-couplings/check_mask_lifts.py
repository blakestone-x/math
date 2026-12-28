"""Finite checks of the two-input block argument in mask-lifts.md."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, log


def padded():
    # One block is 4, the other 9. The scalar prescriptions can be shorter.
    pairs = list(product(range(36), repeat=2))
    tests = 0
    for a, b in product(range(3), repeat=2):
        d = 2**a * 3**b
        pad = (4 if a else 1)*(9 if b else 1)
        counts = Counter(((x + 2*y) % (2**a), (3*x - y + 1) % (3**b))
                         for x, y in pairs if x < pad and y < pad)
        assert len(counts) == d and set(counts.values()) == {pad*pad//d}
        tests += len(counts)
    print("padded scalar events", tests)


def joint():
    # Mix a product distribution with a matching between the two primes.
    # Neither marginal requires trimming at factor 4.
    p, q = 5, 7
    l = p*q
    residues = list(product(range(l), repeat=2))
    mass = {z: 1 + 30*int(z[0] % p == z[0] % q) for z in residues}
    total = sum(mass.values())
    for r in (p, q):
        hist = Counter()
        for (a, b), m in mass.items():
            hist[a % r, b % r] += m
        assert max(hist.values()) * r*r <= 4*total
    good = {z: m for z, m in mass.items() if m*l*l <= 4*total}
    bad = 1 - sum(good.values()) / total
    assert 0 < bad < 1
    entropy = sum(m*log(m*l*l/total) for m in mass.values())/total
    assert entropy >= (log(4)-1)*bad

    # Every target is constant modulo the exposed product. No independence
    # between its off-list digits and other variables is needed here.
    y = (12, 9)
    for d in (1, p, q, p*q):
        diff = Counter()
        for (a, b), m in good.items():
            diff[((a-y[0]) - 3*(b-y[1])) % d] += m
        assert max(diff.values())*d <= 4*total
    print("joint bad mass", f"{bad:.6f}", "relative entropy", f"{entropy:.6f}")


def outputs():
    # A known scaled prefix and one free digit vector on the expanding side.
    # Check integrality and every possible scaled output prefix together.
    checked = impossible = 0
    for p, e, r in [(2, 3, 1), (3, 1, 2), (5, 0, 2), (5, 2, 1)]:
        prefix = p**e
        norm = p**r
        unit = 2*p+1
        for x, y in product(range(prefix), repeat=2):
            by_output = {}
            for dx, dy in product(range(norm), repeat=2):
                xx, yy = x+prefix*dx, y+prefix*dy
                num = xx*norm + unit*(yy-xx)
                if num % norm:
                    continue
                out = num//norm % prefix
                by_output.setdefault(out, Counter())[(dy-dx) % norm] += 1
            impossible += prefix - len(by_output)
            for out, differences in by_output.items():
                assert len(differences) == 1
                assert sum(differences.values()) == norm
                checked += 1
    print("output prescriptions", checked, "incompatible", impossible)


def orders():
    # Exact orders at 2+i and 2-i computed by Gaussian division.
    def order(a, b, h):
        k = 0
        while (2*a+h*b) % 5 == (2*b-h*a) % 5 == 0:
            a, b = (2*a+h*b)//5, (2*b-h*a)//5
            k += 1
        return k

    displacements = [(2, 11, 5), (2, 1, 1)]
    allocations = []
    for a, b, d in displacements:
        assert gcd(gcd(a, b), d) == 1
        assert Fraction(a*a+b*b, d*d) == 5
        allocations.append(tuple(order(a, b, h) - order(d, 0, h) for h in (1, -1)))
    assert allocations == [(2, -1), (1, 0)]
    print("same squared length, different split orders", allocations)


def margins():
    # Exponents in hundredths of a power of T.
    tilt, block, moment, base = 410, 210, 201, 440
    extracted = 100 + tilt
    assert tilt - block >= 200
    assert extracted + block < 750 < 800
    assert extracted + moment < 800 and 2*moment < base
    assert extracted - block < base
    assert 100 + max(base+block, 175+extracted) < 800
    assert Fraction(8, 19) < Fraction(7, 10)
    print("exponent checks passed")


if __name__ == "__main__":
    padded()
    joint()
    outputs()
    orders()
    margins()
