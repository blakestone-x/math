"""Finite diagnostics for block-entropy.md. Python standard library only."""
from collections import Counter
from itertools import combinations, product
from math import fsum, log
from random import Random

TOL = 2e-9


def mul(a, b):
    x, y = a
    u, v = b
    return x*u - y*v, x*v + y*u


def norm(a):
    return a[0]**2 + a[1]**2


def residue(z, q):
    # Coordinates of z / q modulo Z[i], with common denominator norm(q).
    a, b = mul(z, (q[0], -q[1]))
    return a % norm(q), b % norm(q)


def entropy(labels):
    counts = Counter(labels)
    n = sum(counts.values())
    return log(n) - fsum(c*log(c) for c in counts.values())/n


def increments(points, moduli):
    h = [0.] + [entropy(residue(z, q) for z in points) for q in moduli]
    return [b-a for a, b in zip(h, h[1:])]


def l1(h, g):
    return fsum(abs(x-y) for x, y in zip(h, g))


def comparisons():
    rng = Random(6042712)
    # Ramified, two conjugate split sides, inert and another split prime.
    generators = [(1, 1), (2, 1), (2, -1), (3, 0), (3, 2)]
    radii = (5, 9, 15, 20)
    cases = visits = crossings = shifted = 0
    for _ in range(400):
        m = rng.choice(radii)
        points = list(product(range(m), repeat=2))
        n = rng.randint(6, min(75, len(points)))
        P = rng.sample(points, n)
        target = rng.sample(points, n // 2)
        retained = rng.sample(P, rng.randint((n+1)//2, n-1))
        zeta, T = 1-len(retained)/n, log(m*m/n)
        chain = [(rng.choice(generators), rng.randint(1, 3))
                 for _ in range(rng.randint(2, 11))]
        q = (1, 0)
        moduli = []
        capacities = []
        for pi, d in chain:
            for _ in range(d):
                q = mul(q, pi)
            moduli.append(q)
            capacities.append(d*log(norm(pi)))
            visits += 1
        if norm(q) > m*m:
            crossings += 1
        r = rng.choice(generators)
        for _ in range(rng.randint(0, 2)):
            r = mul(r, rng.choice(generators))
        h = increments(P, moduli)
        shifted_h = increments([mul(r, z) for z in P], moduli)
        if l1(h, shifted_h) > TOL:
            shifted += 1
        K = max(Counter(pi for pi, _ in chain).values())
        assert l1(h, shifted_h) <= 2*K*log(norm(r)) + TOL
        delta = {(a-c, b-d) for a, b in P for c, d in target}
        assert l1(h, increments(target, moduli)) <= (
            2*log(len(delta)) - log(n*len(target)) + TOL)
        h_s = increments(retained, moduli)
        E = list(set(P) - set(retained))
        h_e = increments(E, moduli)
        info = [a-(1-zeta)*b-zeta*c for a, b, c in zip(h, h_s, h_e)]
        assert min(info) >= -TOL and sum(info) <= log(2) + TOL
        assert l1(h, h_s) <= 4*zeta*T + 15 + TOL
        # Verify the pre-crossing deficit and the post-crossing residual.
        for X, hx in [(P, h), (retained, h_s), (E, h_e)]:
            for j, q in enumerate(moduli, 1):
                if norm(q) <= m*m:
                    assert (sum(capacities[:j]) - sum(hx[:j])
                            <= log(6*m*m/len(X)) + TOL)
                else:
                    assert log(len(X)) - sum(hx[:j]) <= log(6) + TOL
        cases += 1
    assert crossings and shifted
    print("Gaussian comparisons", cases, "visits", visits,
          "crossings", crossings, "nonzero scaling effects", shifted)


def digits(x, p, k):
    return tuple(x//(p**i) % p for i in range(k))


def full_projections():
    totals = subs = carries = 0
    for p, k, s in [(3, 2, 2), (5, 2, 3), (7, 1, 3),
                    (11, 1, 4), (3, 3, 2)]:
        # Includes both inert and split primes. k is independent of s here.
        q = p**k
        vec = [digits(x, p, k) for x in range(q)]
        points = [(x, y) for x, y in product(range(q), repeat=2)
                  if sum(vec[x]+vec[y]) % p < s]
        assert len(points) == p**(2*k-1)*s
        totals += len(points)
        for j in range(1, 2*k):
            for I in combinations(range(2*k), j):
                counts = Counter(tuple((vec[x]+vec[y])[i] for i in I)
                                 for x, y in points)
                assert len(counts) == p**j and len(set(counts.values())) == 1
                subs += 1
        sums = set()
        for (x, y), (u, v) in product(points, repeat=2):
            a, b = (x+u) % q, (y+v) % q
            sums.add((a, b))
            incoming = sum((x % (p**i) + u % (p**i)) // (p**i)
                           + (y % (p**i) + v % (p**i)) // (p**i)
                           for i in range(1, k))
            assert 0 <= incoming <= 2*(k-1)
            assert (sum(vec[a]+vec[b])-sum(vec[x]+vec[y]+vec[u]+vec[v])
                    - incoming) % p == 0
            carries += 1
        assert len(sums) <= p**(2*k-1)*min(p, 2*s-1+2*(k-1))
    print("Allowed labels", totals, "proper uniform projections", subs,
          "ordered carry checks", carries)


def score():
    tests = 0
    for den in range(2, 27):
        for num in range(1, den):
            for k in range(1, 9):
                for h in range(2*k*den-num+1):
                    extra = max(0, h-(2*k-1)*den)
                    dist = min(h % den, (-h) % den)
                    assert dist*(den-num) >= min(num, den-num)*extra
                    tests += 1
    print("Integer distance inequalities", tests)


if __name__ == "__main__":
    comparisons()
    full_projections()
    score()
    print("PASS")
