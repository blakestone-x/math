"""Finite checks in lattice-precision.md. No asymptotic inference."""
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, isqrt, prod


def graph_walk():
    # Integer version of the fourth and sixth moments before normalization.
    n = 3
    cases = 0
    for bits in product((0, 1), repeat=n*n):
        a = [bits[i*n:(i+1)*n] for i in range(n)]
        g = [[sum(x*y for x, y in zip(r, s)) for s in a] for r in a]
        t = [[sum(r[k]*a[k][j] for k in range(n)) for j in range(n)] for r in g]
        fourth = sum(x*x for r in g for x in r)
        sixth = sum(x*x for r in t for x in r)
        assert sixth**2 <= fourth**3
        assert n*n*sum(map(sum, t)) >= sum(bits)**3
        cases += 1
    print("Length-three walk inequalities on labelled bipartite graphs", cases)


def path_digits():
    rows = tests = 0
    for p in (3, 5, 7, 11, 13, 17, 19, 23, 29, 31):
        for u in range(2, p):
            verts = [[int(j == k) for j in range(1, 9)] for k in range(10)]
            diffs, out = [], []
            for j in range(1, 10):
                even, odd = (verts[j-1], verts[j]) if j % 2 else (verts[j], verts[j-1])
                diffs.append([(x-y) % p for x, y in zip(even, odd)])
                out.append([((1-u)*x+u*y) % p for x, y in zip(even, odd)])
            def independent(a, b):
                return any((a[i]*b[j] - b[i]*a[j]) % p
                           for i, j in combinations(range(8), 2))
            for a, b in combinations(diffs, 2):
                assert independent(a, b)
                tests += 1
            for i, a in enumerate(diffs):
                for j, b in enumerate(out):
                    assert independent(a, b) == (i != j or i not in (0, 8))
                    tests += 1
            for i in range(8):
                assert out[i][i] and not any(out[i][i+1:])
                assert not sum((-1)**j*out[j][i] for j in range(9)) % p
            rows += 1
    # Exhaust the digit parametrization and recovery at a small prime.
    seen = set()
    p, u, x, y = 3, 2, 1, 0
    for inner in product(range(p), repeat=8):
        vertices = (x,) + inner + (y,)
        out = tuple(((1-u)*vertices[2*((j+1)//2)] + u*vertices[2*(j//2)+1]) % p
                    for j in range(9))
        assert sum((-1)**j*b for j, b in enumerate(out)) % p == ((1-u)*x+u*y) % p
        seen.add(out[:8])
    assert len(seen) == p**8
    print("Prime and multiplier choices", rows, "independence tests", tests,
          "recovered output prefixes", len(seen))


def congruent_primitive_vectors():
    # Triangle packing with one or two prescribed split prime factors.
    cases = determinants = 0
    for d in (1, 2, 3, 5, 6, 7, 10, 11, 15, 21):
        for h in range(1, d+1):
            if d % h:
                continue
            for q in (1, 5, 7, 9, 11, 13, 17, 25, 35, 65):
                if gcd(d, q) != 1:
                    continue
                for root in range(q):
                    if (root*root+d) % q:
                        continue
                    z = 32
                    A = isqrt(4*h*q*z)
                    B = isqrt((4*h*q*z)//d)
                    reps = [(a, b) for a in range(h, A+1, h) for b in range(1, B+1)
                            if (a-b*root) % q == 0 and gcd(a, b) == 1]
                    reps.sort(key=lambda t: F(t[1], t[0]))
                    acc = 0
                    for (a, b), (c, e) in zip(reps, reps[1:]):
                        det = a*e-b*c
                        assert det > 0 and det % (h*q) == 0
                        acc += det
                        determinants += 1
                    assert acc <= 2*A*B and (len(reps)-1)*h*q <= acc
                    cases += 1
    print("Lattice sectors", cases, "nonzero prescribed-index determinants", determinants)


def precision():
    costs = [F(1, d) for d in (20, 21, 22, 24, 26, 29, 31, 36, 41, 90)]
    cases = 0
    for bits in product((False, True), repeat=len(costs)):
        k = sum(bits)
        D = [i for i, b in enumerate(bits) if b and costs[i]*4*k > 1]
        light = [i for i, b in enumerate(bits) if b and i not in D]
        assert sum(costs[i] for i in light) <= F(1, 4)
        chunks = [[]]
        for i in D:
            if sum(costs[j] for j in chunks[-1]) + costs[i] > F(1, 4):
                chunks.append([])
            chunks[-1].append(i)
        assert len(chunks) <= 1 + 5*sum(costs)
        q = [prod((i+2)**(i+1) for i in chunk) for chunk in chunks]
        assert max(q)**len(chunks) >= prod(q)
        cases += 1
    print("Precision allocations", cases)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    graph_walk()
    path_digits()
    congruent_primitive_vectors()
    precision()
    print("PASS")
