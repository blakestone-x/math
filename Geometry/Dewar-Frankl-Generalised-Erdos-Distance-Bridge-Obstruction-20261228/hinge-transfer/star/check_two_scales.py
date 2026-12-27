"""Exact numerical checks for two-scales.md. Python 3.10+, standard library."""
from fractions import Fraction as F
from itertools import product


def margins():
    # Every exponent below is the coefficient of lambda in the power of L,
    # so the same linear inequalities work for every fixed 0 < lambda <= 1.
    epsilon, b = F(1, 1000), F(1, 10**5)
    rho = b / 10**10  # upper bound
    H = lambda i: -epsilon + i*b  # subtract 1 for the powers close to 1
    assert epsilon == 100*b
    assert H(50) == -epsilon/2 < -2*rho
    assert 6*b + rho < F(5, 100)
    assert F("0.09")*b < F("0.1")
    assert H(0) + F("0.01")*b + 100*rho < H(1)
    assert 100*rho < b
    assert F("0.01")*b > rho  # factorial cutoff dominates transfer
    assert F("0.01")*b + 3*rho < F("0.1")*b
    assert F("0.1") < F("0.18") < F("0.2") < F("0.21")
    # List, height, basis, overlap, sumset, plateau, lifts, evaluation,
    # long threshold, quotient, cleared z, prescribed primes, box.
    stages = (1, 3, 4, 5, 6, 9, 11, 13, 15, 17, 19, 21, 50)
    for i, j in zip(stages, stages[1:]):
        assert H(i) + 100*rho < H(j)
    assert H(3) < H(15)   # CRT modulus vs. long interval
    assert H(4) + rho < H(9)  # plateau fits
    assert H(13) + rho < H(50)
    area = F("0.1") - 10*epsilon - F("0.21")*b
    assert area > F("0.089")
    # Auxiliary path with m >= 2. The worst (m+2)/(3m) is 2/3.
    assert 1 - F("0.1") * F(2, 3) > F("0.9")
    assert F("0.9")/F("2.002") > F("0.1")/F("3.6036")
    print("Gap in the uncolored energy exponent, per lambda =", area)
    print("Gap below exponent one for the box, per lambda =", -H(50))
    print("Log width exponent minus log modulus exponent, per lambda =", H(15)-H(3))


def labels():
    # v*tau(v) fixes each orbit sum. With at most one positive entry
    # per orbit, every nonzero sum contributes exactly one binary choice.
    tested = 0
    for totals in product(range(4), repeat=5):
        options = [((0, a), (a, 0)) if a else ((0, 0),) for a in totals]
        assignments = list(product(*options))
        assert len(assignments) == 2**sum(a > 0 for a in totals)
        for orders in assignments:
            assert tuple(x+y for x, y in orders) == totals
            assert all(x*y == 0 for x, y in orders)
        tested += 1
    print("Orbit profiles checked =", tested)
    # Cauchy across labels, allowing uneven multiplicities and empty cells.
    tried = 0
    for m in range(1, 7):
        for counts in product(range(6), repeat=m):
            assert sum(counts)**2 <= m*sum(t*t for t in counts)
            tried += 1
    print("Multiplicity profiles checked =", tried)


def references():
    # Undirected forbidden pairs at a single length. Generate every simple
    # graph with <= 6 vertices. A minimum degree reference bounds mark energy.
    checked = 0
    for k in range(1, 7):
        edges = [(i, j) for i in range(k) for j in range(i)]
        for mask in range(1 << len(edges)):
            degrees = [0]*k
            for s, (i, j) in enumerate(edges):
                if (mask >> s) & 1:
                    degrees[i] += 1
                    degrees[j] += 1
            x = min(degrees)
            assert x*x <= k*x <= sum(degrees)
            checked += 1
    print("Forbidden-comparison graphs checked =", checked)


if __name__ == "__main__":
    margins()
    labels()
    references()

