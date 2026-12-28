"""Finite diagnostics for typical-pairs.md, standard library only."""
from cmath import exp, pi
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product
from math import prod
from random import Random


def moment():
    # Two split sides above 5 (through 25), one side above 13.
    # Compare the complete CRT law of twice the score to independent
    # truncated geometric variables. Integer scaling makes all moments exact.
    modulus = 25*13
    counts = Counter()
    for a, b in product(range(modulus), repeat=2):
        score = 2*int((a+5*b) % 13 == 0)
        for sign in (-1, 1):
            t = (a+sign*7*b) % 25
            score += 2*int(t % 5 == 0) + int(t == 0)
        counts[score] += 1
    V = [(0, 20), (2, 4), (3, 1)]
    W = [(0, 12), (2, 1)]
    model = Counter()
    for choices in product(V, V, W):
        model[sum(a for a, _ in choices)] += prod(w for _, w in choices)*13
    assert model == counts
    for k in range(1, 9):
        assert sum(x**k*n for x, n in model.items()) == sum(
            x**k*n for x, n in counts.items())
    print("CRT sites", sum(counts.values()), "score values", len(counts),
          "exact moments", 8)


def modes(q, root):
    assert (root*root+1) % q == 0
    return {(F(i, q), F((root*i) % q, q)) for i in range(1, q)}


def fourier():
    rng = Random(604038)
    X = 6
    weights = defaultdict(F)
    sources = {}
    tests = []
    for p, root, j in [(5, 2, 1), (5, 7, 2), (13, 5, 1), (17, 4, 1)]:
        q = p**j
        for sign in (-1, 1):
            u = sign*root
            freq = modes(q, u)
            assert len(freq) == q-1
            for f in freq:
                side = (p, u % p)
                assert sources.setdefault(f, side) == side
                if q > X:
                    weights[f] += F(1, j*q)
            tests.append((q, u, freq))
    assert max(weights.values()) <= F(2, X)
    checks = 0
    for m in range(8, 29, 2):
        P = rng.sample(list(product(range(m), repeat=2)), m*3)
        A = rng.sample(P, m)

        def spectrum(S):
            return {f: sum(exp(2j*pi*(float(f[0])*a + float(f[1])*b))
                           for a, b in S)/len(S) for f in sources}
        fa, fp = spectrum(A), spectrum(P)
        for q, u, freq in tests:
            exact = sum((x-a+u*(y-b)) % q == 0 for x, y in A
                        for a, b in P)/(len(A)*len(P))
            rhs = (1+sum(fa[f]*fp[f].conjugate() for f in freq))/q
            assert abs(rhs-exact) < 1e-10
            checks += 1
        total = abs(sum(float(w)*fa[f]*fp[f].conjugate()
                        for f, w in weights.items()))
        assert total <= (2/X)*(sum(abs(z)**2 for z in fa.values())
                            *sum(abs(z)**2 for z in fp.values()))**0.5+1e-10
    print("Distinct frequencies", len(sources), "cross-pair identities", checks)


def d(a, b):
    return sum((i-j)**2 for i, j in zip(a, b))


def rooted():
    # A rooted triangle with a leaf attached to a nonroot vertex.
    P = list(product(range(3), repeat=2))
    radii = {d(x, y) for x in P for y in P if x != y}
    assignments = 0
    for a in P:
        records = set()
        witness = {}
        for x, y, z in permutations([b for b in P if b != a], 3):
            t = d(a, x), d(a, y), d(x, y)
            witness.setdefault(t, (x, y))
            records.add(t+(d(x, z),))
            assignments += 1
        selected = {t+(d(x, z),) for t, (x, y) in witness.items()
                    for z in P if z not in (a, x, y)}
        minimum = min(len({d(x, z) for z in P if z not in (a, x, y)})
                      for x, y in witness.values())
        assert len(witness)*minimum <= len(selected)
        assert selected <= records
        assert len(records) <= len(witness)*len(radii)
    print("Prescribed roots", len(P), "injective assignments", assignments)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    moment()
    fourier()
    rooted()
    print("PASS")
