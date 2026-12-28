"""Finite diagnostics for mixed-branches.md. Run with python3 -I."""

from collections import Counter, defaultdict
from fractions import Fraction
from itertools import permutations, product
from math import comb, e, log, log2, prod

if not __debug__:
    raise RuntimeError("Enable assertions")

ORIGIN = (0, 0)
SIDES = {5: (2, 1), 13: (3, 2), 17: (4, 1)}


def norm(z):
    return z[0] ** 2 + z[1] ** 2


def plus(z, w):
    return z[0] + w[0], z[1] + w[1]


def minus(z, w):
    return z[0] - w[0], z[1] - w[1]


def multiply(z, w):
    a, b = z
    c, d = w
    return a*c-b*d, a*d+b*c


def conj(z):
    return z[0], -z[1]


def divide(z, w):
    a, b = multiply(z, conj(w))
    q = norm(w)
    if a % q or b % q:
        return None
    return a // q, b // q


def increments(z):
    """An outside factor including the unit, and the signed medium factors."""
    base = z
    hits = {}
    for p, pi in SIDES.items():
        assert norm(pi) == p
        if norm(z) % (p*p) == 0:
            return None
        if norm(z) % p == 0:
            possible = [u for u in (pi, conj(pi)) if divide(base, u) is not None]
            assert len(possible) == 1
            hits[p] = possible[0]
            base = divide(base, possible[0])
    assert norm(base) * prod(hits) == norm(z)
    return base, hits


def subset(items):
    for bits in product((False, True), repeat=len(items)):
        yield {i for i, b in zip(items, bits) if b}


def paths(parents):
    result = {}
    for j, p in enumerate(parents):
        result[j] = result.get(p, []) + [j]
    return result


def rotation_tests():
    A = {z for z in product(range(-3, 4), repeat=2)
         if z != ORIGIN and sum(norm(z) % p == 0 for p in SIDES) == 1}
    print("Constant radial count on", len(A), "sites")
    for parents in ((-1, 0, 1), (-1, 0, 0), (-1, 0, -1)):
        path = paths(parents)
        first = {j for j, p in enumerate(parents) if p == -1}
        groups = Counter()
        patterns = Counter()
        for xs in permutations(sorted(A), len(parents)):
            ds = [minus(x, ORIGIN if p == -1 else xs[p]) for x, p in zip(xs, parents)]
            parts = [increments(z) for z in ds]
            if None in parts:
                continue
            primes = [p for _, hits in parts for p in hits]
            if len(primes) != len(set(primes)):
                continue
            labels = tuple((base, tuple(sorted(hits))) for base, hits in parts)
            groups[labels] += 1
            distinct = set()
            for flip in subset(primes):
                out, qs = [], []
                for j, (base, hits) in enumerate(parts):
                    original, changed = base, base
                    alpha, beta = (1, 0), (1, 0)
                    for p, u in hits.items():
                        original = multiply(original, u)
                        changed = multiply(changed, conj(u) if p in flip else u)
                        if p in flip:
                            alpha, beta = multiply(alpha, conj(u)), multiply(beta, u)
                    assert original == ds[j]
                    assert multiply(alpha, original) == multiply(beta, changed)
                    assert divide(original, beta) is not None
                    assert norm(alpha) == norm(beta)
                    qs.append(norm(beta))
                    out.append(plus(changed, ORIGIN if parents[j] == -1 else out[parents[j]]))
                assert prod(qs) == prod(flip)
                F = {j for j, q in enumerate(qs) if q != 1}
                affected = {j for j, edges in path.items() if F.intersection(edges)} - first
                for j in affected:
                    line = [qs[i] for i in path[j]]
                    assert len(line) >= 2 and any(a != b for a, b in zip(line, line[1:]))
                    for p in SIDES:
                        assert any(q % p for q in line)
                assert tuple(out) not in distinct
                distinct.add(tuple(out))
                if all(x in A for x in out) and len(set(out)) == len(out):
                    patterns[len(F), len(affected)] += 1
        assert sum(patterns.values()) == sum(size*size for size in groups.values())
        assert patterns[0, 0] == sum(groups.values())
        assert sum(patterns.values()) > patterns[0, 0] > 0
        print("Tree", parents, "assignments", patterns[0, 0],
              "ordered comparisons", sum(patterns.values()), "cases", sorted(patterns.items()))


def hit_counts():
    primes = (5, 13, 17, 29, 37, 41)
    probs = [Fraction(2*p-1, p*p) for p in primes]
    n = len(primes)
    elementary = [Fraction(0)] * (n+1)
    distribution = Counter()
    for S in subset(primes):
        elementary[len(S)] += prod(a for p, a in zip(primes, probs) if p in S)
        distribution[len(S)] += prod(a if p in S else 1-a for p, a in zip(primes, probs))
    assert sum(distribution.values()) == 1
    tests = 0
    for r in range(n+1):
        for R in range(r, n+1, 2):
            upper = sum((-1) ** (j-r) * comb(j, r) * elementary[j] for j in range(r, R+1))
            err = comb(R+1, r) * elementary[R+1] if R < n else 0
            assert distribution[r] <= upper <= distribution[r] + err
            tests += 1
        for q in range(r+1):
            assert sum(distribution[j] for j in range(r, n+1)) <= elementary[q] / comb(r, q)
            tests += 1
    print("Independent exact and tail estimates", tests)


def fiber_tests():
    trials = 0
    for p in (5, 13):
        space = list(product(range(p), repeat=2))
        # Work directly on the two dual sides. Unit norm multipliers.
        for a, b, earlier in ((2, 3, False), (1, 2, False), (1, 1, True)):
            child = a, pow(a, -1, p)
            parent = b, pow(b, -1, p)
            counts = [Counter(), Counter()]
            seen = set()
            for xi, eta in product(space, repeat=2):
                nu = tuple((u*x + y) % p for x, y, u in zip(xi, eta, child))
                omega = tuple(((b0-a0)*x - y) % p
                              for a0, b0, x, y in zip(child, parent, xi, eta))
                if earlier:
                    # A second preceding vertex carries a unit coefficient.
                    omega += xi
                assert (nu, omega) not in seen
                seen.add((nu, omega))
                weight = p ** (4-sum(x != 0 for x in xi + eta))
                for hist, output in zip(counts, (nu, omega)):
                    hist[output] += weight
                trials += 1
            for hist in counts:
                for out, value in hist.items():
                    assert value <= (p**4 if not any(out) else 0) + 15*p**3
    print("Injective joint frequencies with weighted fiber checks", trials)


def rate(x):
    return 1-x+x*log(x) if x else 1


def tree_cost(parents, lam):
    h = log(2)
    path = paths(parents)
    first = {j for j, p in enumerate(parents) if p == -1}
    theta, dual = {}, {}
    predicted = 0
    for initial in first:
        descendants = [i for i, p in path.items() if p[0] == initial and i != initial]
        t = len(descendants)
        z = min(1, max(0.5, rate(lam)/h - lam/t)) if t else 0.5
        dual[initial] = -log2(z)
        for j in descendants:
            theta[j] = z
            dual[j] = -log2(z)
        predicted += t * rate(z) + max(0, h*lam + t*(h*z-rate(lam)))
    values = []
    for F in subset(list(range(len(parents)))):
        affected = sum(j not in first and bool(F.intersection(p)) for j, p in path.items())
        value = h*lam*len(F & first) + h*sum(theta[j] for j in F-first)
        values.append(value - rate(lam)*affected)
    primal = max(values) + sum(rate(z) for z in theta.values())
    lower = sum(h*lam*dual[j] if j in first else 1-2**(-dual[j])-rate(lam)*dual[j]
                for j in range(len(parents)))
    assert all(dual[j] >= dual[p] for j, p in enumerate(parents) if p != -1)
    assert abs(primal - lower) < 1e-10 and abs(primal - predicted) < 1e-10
    return primal


def optimization():
    trees = 0
    for n in range(1, 6):
        for parents in product(*(range(-1, j) for j in range(n))):
            for lam in (1, 1.5, 2, 2.4, 2.6, 3, 4, 6):
                tree_cost(parents, lam)
            trees += 1
    print("Trees checked by primal and dual formulas (floating point)", trees)
    mixed = (-1, -1) + tuple(range(1, 11))
    optimum = 5 + 10 * (2**0.2 - 1)
    for lam in (1, 2**0.2, 2, 2.3, 2.5, 2.65, e):
        val = tree_cost(mixed, lam)
        assert val <= optimum + 1e-10
        if lam == 2**0.2:
            assert abs(val-optimum) < 1e-10
        print(f"Mixed example lambda = {lam:.8f}   cost = {val:.8f}")


if __name__ == "__main__":
    rotation_tests()
    hit_counts()
    fiber_tests()
    optimization()
    print("All finite checks passed.")
