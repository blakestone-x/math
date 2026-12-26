"""Uniform five-site example in asymmetry.md. Integer spin enumeration."""
from fractions import Fraction as Q
from itertools import product
from math import comb


def add(coeff, spins, weight):
    k = spins.count(-1)
    for j in range(3):
        coeff[j] += weight*sum((-1)**(j+r)*comb(k, r)*comb(5-k, 2*j-r)
                               for r in range(2*j+1))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Enable assertions.")
    full, different = [0]*3, [0]*3
    minimum = 1000
    for spin in product((-1, 1), repeat=5):
        a, b, r, s, t = spin
        w = 150+147*a*b+10*(a+b)*(r+s+t)+2*(r*s+r*t+s*t)
        minimum = min(w, minimum)
        add(full, spin, w)
        if a != b:
            add(different, spin, w)
    assert minimum == 1
    assert full == [4800, -6816, 0]
    assert different == [48, -48, -96]
    c, u, v = Q(49, 50), Q(2, 5), Q(1, 25)
    assert u*u > 4*c*v and 1-c > v/3 and 1+c > u+v/3 and v > (1-c)*(c+u+v)
    x = Q(-full[0], full[1])
    D = sum(a*x**i for i, a in enumerate(different))
    assert x == Q(50, 71) and D < 0
    print("five sites, min weight", minimum, "F", full, "D", different)
    print("first tan^2", x, "disagreement polynomial there", D)
