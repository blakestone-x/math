"""Integer checks for dilate-height.md. Run with Python 3.10 or later."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, permutations, product
from math import prod


def fibers():
    # f = 1 - 4T + 2T^2.  Its larger root is 1+sqrt(2)/2.
    # Reflecting the smaller root gives g = -(2+sqrt(2)) + 3T - (2-sqrt(2))T^2.
    # Evaluate a digit polynomial in the basis (1,T) mod f, scaled by 2^(t-1).
    n, t = 6, 6
    powers = [(1 << (t-1), 0)]
    for _ in range(t-1):
        a, b = powers[-1]
        assert b % 2 == 0
        powers.append((-b//2, a+2*b))
    groups = defaultdict(list)
    for digits in product(range(n), repeat=t):
        key = tuple(sum(a*b for a, b in zip(digits, p)) for p in zip(*powers))
        groups[key].append(digits)

    checks = 0
    for fiber in groups.values():
        for x, y in combinations(fiber, 2):
            diff = [a-b for a, b in zip(x, y)]
            q = [0]*t
            for i in range(t):
                q[i] = diff[i] + 4*q[i-1] - 2*q[i-2]
            assert q[-2:] == [0, 0]
            rational = [-2*q[i]+3*q[i-1]-2*q[i-2] for i in range(t)]
            radical = [-q[i]+q[i-2] for i in range(t)]
            # Parseval and separation in Z[sqrt(2)].
            assert sum(a*b for a, b in zip(rational, radical)) == 0
            assert sum(a*a+2*b*b for a, b in zip(rational, radical)) == sum(d*d for d in diff)
            i = next(i for i, a in enumerate(q) if a)
            assert (rational[i], radical[i]) == (-2*q[i], -q[i])
            checks += 1
    assert checks > 0
    print("Quadratic evaluation: strings, values, largest fiber, pairs checked",
          n**t, len(groups), max(map(len, groups.values())), checks)


def entropy_chain():
    # X on {0,1}, U on {0,1,2} in 2A-2A.  Test lambda = 3/2.
    # W_j = 2^(j-1) times the length-j sum. Multiplicities sum to 6^j.
    z = Counter(x+u for x in range(2) for u in range(3))
    rows = [z]
    for j in range(1, 6):
        row = Counter()
        for x, a in rows[-1].items():
            for y, b in z.items():
                row[2*x + 3**j*y] += a*b
        rows.append(row)
    # H_j = log(6^j) - log(C_j)/6^j. Check successive increments decrease
    # without rounding entropies. The U-only digit polynomial is injective,
    # since f=2T-3 and its constant term exceeds any nonzero digit difference.
    c = [1]
    for j, row in enumerate(rows, 1):
        assert sum(row.values()) == 6**j
        c.append(prod(m**m for m in row.values()))
        assert c[j] <= 2**(j*6**j)  # H_j >= j log 3
        if j >= 2:
            assert c[j]*c[j-2]**36 >= c[j-1]**12
    # Two independent directions 1 and i for the same rational multiplier.
    two = list(product(range(3), repeat=2))
    for j in range(1, 4):
        two = {(2*x+3**j*a, 2*y+3**j*b) for x, y in two for a, b in product(range(3), repeat=2)}
        assert len(two) == 9**(j+1)
    print("Chain support sizes", [len(row) for row in rows])
    print("Two independent directions, four steps", len(two))


def two_partners():
    # r has fixed real part. Use pairs of exact fractions throughout.
    def times(z, w):
        a, b = z
        c, d = w
        return a*c-b*d, a*d+b*c

    def divide(z, w):
        a, b = w
        return times(z, (a/(a*a+b*b), -b/(a*a+b*b)))

    values = {(-Fraction(1, 2), Fraction(a, b)) for a in range(-6, 7) for b in range(1, 6)}
    count = 0
    for r, s in permutations(values, 2):
        a, b = divide(r, s)
        assert b != 0
        assert divide((a-1, -b), (0, 2*b)) == s
        assert times((a, b), s) == r
        u = divide(r, (1+r[0], r[1]))
        assert u[0]**2+u[1]**2 == 1
        count += 1
    print("Ordered partner rotations recovered", count)


if __name__ == "__main__":
    fibers()
    entropy_chain()
    two_partners()
