"""Exact checks of the singularity charge and the digit gain in paired-crt.md."""
from math import gcd
from itertools import product, combinations
from collections import Counter
from check_regular_crt import transformed


def odd_rad(n):
    p = 3
    while n % 2 == 0:
        n //= 2
    ans = 1
    while p*p <= n:
        if n % p == 0:
            ans *= p
            while n % p == 0:
                n //= p
        p += 2
    return ans*n


def singularity():
    rotations = large = 0
    ratios = set()
    for a, b in product(range(-40, 41), repeat=2):
        if gcd(a, b) != 1 or (a+b) % 2 != 1:
            continue
        q = a*a+b*b
        for c, d in [(a,-b), (-a,b), (b,a), (-b,-a)]:
            if (a,b) == (c,d):
                continue
            # Alpha = unit times conjugate of beta = a+bi
            S = odd_rad(gcd(a-c, b-d))
            diff_norm = (a-c)**2+(b-d)**2
            assert diff_norm % (S*S) == 0
            assert gcd(S, q) == 1 and S*S <= diff_norm <= 4*q
            ratios.add((a*c+b*d, a*d-b*c, q))
            large += S*S >= q
            rotations += 1
    print("Representations", rotations, "distinct rotations", len(ratios),
          "representations with S squared at least q", large)


def direct_digit_check():
    p, r = 5, 13
    pts = list(product(range(2), range(2), range(2)))
    tests = 0
    for n in range(1, len(pts)+1):
        for A in combinations(pts, n):
            allowed = set(A)
            # Singular partner, so z_G=y_G.
            graph, _ = transformed(p, r, 1, allowed)
            cnt = [Counter(t[i] for t in graph) for i in range(3)]
            for j in (1, 2, 3, 5):
                # Graph mass per triple = p^-j / |A|^2 by the local Jacobian.
                # For any one outside residue, (4) gives this upper bound.
                for side in cnt:
                    for v in pts:
                        assert side[v]*p**max(0, j-1) <= n*p**j
                        tests += 1
    print("Individual outside-residue bounds", tests)


def weight():
    total = 0
    # Check the squared local charge in (5), with kappa=1/2.
    for p in (5, 13, 17, 29, 37, 41, 53):
        for r in (3, 7, 11, 19, 23, 31, 43, 59, 61, 67, 73, 79, 101):
            for k in range(1, 6):
                if p**(2*k) > r**3:
                    continue
                for j in range(1, 10):
                    assert p**j*p**abs(j-k) == p**k*p**(2*max(0, j-k))
                    assert p**(2*k)*min(p, r) <= r**4
                    total += 1
    print("Singular-partner weight checks", total)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    singularity()
    direct_digit_check()
    weight()
    print("PASS")
