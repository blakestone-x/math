"""Exact finite checks of steps in horizontal-doubling.md. No asymptotic claims."""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import combinations, product


def check_three_rotations():
    """Equation (6) over finite residue fields, for every input and shift."""
    fibers = triples = 0
    for p in (5, 7, 11, 13, 17, 19, 23, 29, 31):
        rotations = [(x, y) for x in range(p) for y in range(1, p)
                     if (x*x+y*y) % p == 1]
        for (x, y), (X, Y), (u, v) in combinations(rotations, 3):
            # Up to sign, this is the determinant in section 4.
            assert ((X-x)*(v-y) - (Y-y)*(u-x)) % p
            triples += 1
        for c, a, beta in product((0, 1, 2, 3), range(p), range(p)):
            projected = Counter(((x-c*y)*a - (1+c*c)*y*beta) % p
                                for x, y in rotations)
            assert max(projected.values()) <= 2 or a == 0
            if a == beta == 0:
                assert projected[0] == len(rotations)
            fibers += 1
    print("Distinct triples with nonsingular matrix over finite fields:", triples)
    print("Finite-field input, shift and shear choices:", fibers)


def check_order_budget():
    """Exhaustive small-box p-adic truncations for one short entry and two long."""
    primes = {2: 4, 3: 3, 5: 2, 7: 1}
    D = 1
    for p, e in primes.items():
        D *= p**e
    tested = 0
    for n in (1, 2, 4, 8, 16):
        for p, e in primes.items():
            for k in range(1, e+1):
                modulus = p**k
                for b, c in product(range(-2, 3), repeat=2):
                    for shift in (0, 31, -74, 5*D+1):
                        count = 0
                        for a in range(-n, n+1):
                            h = a + D*(3*b+7*c)
                            assert (h + shift) % modulus == (a + shift) % modulus
                            count += (h + shift) % modulus == 0
                            tested += 1
                        assert count <= (2*n+1 + modulus-1)//modulus
    print("Truncated prime power tests on integer differences:", tested)


def rotations():
    ans = set()
    for num, den in product(range(-5, 6), range(1, 6)):
        if num:
            t = Q(num, den)
            ans.add(((1-t*t)/(1+t*t), (2*t)/(1+t*t)))
    return sorted(ans)


def mul(scalar, vector):
    return tuple(scalar*x for x in vector)


def add(*vectors):
    return tuple(map(sum, zip(*vectors)))


def project(a):
    return a[0]+3*a[1]


def check_elimination(c):
    """Exact projection for g=(1,3+D,D), with coincident horizontal labels."""
    D = 10**24
    A = 1+c*c
    labels = list(product(range(-2, 3), repeat=3))
    shifts = {t + D*j: t for t, j in product(range(-4, 5), repeat=2)}
    horiz = defaultdict(list)
    for a in labels:
        horiz[project(a) + D*(a[1]+a[2])].append(a)
    assert len(horiz) < len(labels)
    angles = rotations()
    rows = []
    for x, y in angles:
        s = x - c*y
        inverse_s = x + c*y
        for beta in shifts:
            for h, inputs in horiz.items():
                gamma = y*h + inverse_s*beta
                if gamma not in shifts:
                    continue
                output = s*h - A*y*beta
                if output not in horiz:
                    continue
                for a, b in product(inputs, horiz[output]):
                    rows.append((a[:2], beta, b[:2], gamma, s, inverse_s, y))
    assert rows
    # Pick the first representative separately for each input shift.
    B = {}
    for a, beta, b, gamma, s, inverse_s, y in rows:
        if beta not in B:
            B[beta] = mul(1/(A*y), add(mul(s, a), mul(-1, b)))
    assert all(project(B[t]) == shifts[t] for t in B)
    assert len(set(shifts[t] for t in B)) < len(B)
    nontrivial = 0
    surviving = 0
    for a, beta, b, gamma, s, inverse_s, y in rows:
        # Equation (10) at (1,3), separately for each equation.
        first = add(b, mul(-s, a), mul(A*y, B[beta]))
        second = add(B[gamma], mul(-y, a), mul(-inverse_s, B[beta]))
        for row in (first, second):
            assert project(row) == 0
            if any(row):
                nontrivial += 1
        # A nonzero projected displacement determines the same rotation.
        if project(a):
            surviving += 1
            assert project(b) == s*project(a) - A*y*shifts[beta]
            assert shifts[gamma] == y*project(a) + inverse_s*shifts[beta]
    assert nontrivial and surviving
    print(f"Shear {c}: {len(labels)} labels, {len(horiz)} distinct values,"
          f" {len(B)} used shifts, {len(rows)} oriented comparisons,"
          f" {nontrivial} nonzero constraint rows, {surviving} comparisons"
          " with nonzero short horizontal input")


def sumset(A, B, sign=1):
    return {(x+sign*u, y+sign*v) for x, y in A for u, v in B}


def check_fiber_bounds():
    grid = list(product(range(3), repeat=2))
    count = 0
    for bits in range(1, 1 << len(grid)):
        S = {v for j, v in enumerate(grid) if bits & (1 << j)}
        sizes = Counter(x for x, y in S)
        m = max(sizes.values())
        delta = sumset(S, S, -1)
        D = {(x, y) for x, y in delta if x == 0}
        projection_delta = {x for x, y in delta}
        twice_minus_one = sumset(delta, S)
        thrice_minus_two = sumset(delta, twice_minus_one)
        assert len(projection_delta)*m <= len(twice_minus_one)
        assert len(D) >= m
        assert len(sumset(D, D, -1))*len(sizes) <= len(thrice_minus_two)
        count += 1
    print("Nonempty 3 by 3 grid subsets satisfying both fiber bounds:", count)


if __name__ == "__main__":
    check_three_rotations()
    check_order_budget()
    check_elimination(Q(0))
    check_elimination(Q(3, 4))
    check_fiber_bounds()

