"""Second exact oracle from the independent audit. Requires SymPy."""
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import inf
import random

import sympy as sp

from cutoff import Graph
from decoder import Decoder


def gram_test(rng):
    fits = predictions = queries = non_dominant = 0
    for _ in range(120):
        n = rng.randrange(3, 10)
        extra = rng.randrange(1, n+2)
        B = sp.zeros(extra, n)
        for i in range(extra):
            for j in rng.sample(range(n), rng.randint(1, min(5, n))):
                B[i, j] = rng.choice([-8, -4, -1, 1, 3, 9])
        H = B.T*B + sp.eye(n)/(1+rng.randrange(1, 11))**2
        if any(H[i, i] < sum(abs(H[i, j]) for j in range(n) if i != j) for i in range(n)):
            non_dominant += 1
        g = sp.zeros(n, 1)
        for i in rng.sample(range(n), rng.randrange(0, n+1)):
            g[i] = sp.Rational(rng.choice([-11, -9, -2, 1, 20]), rng.randint(1, 17))

        def oracle(s, z):
            if not s:
                return Q(0)
            indices = [i-1 for i in s]
            x = g[indices, [0]]
            if x.is_zero_matrix:
                return Q(0)
            local = H[indices, indices] + sp.Rational(z)*sp.eye(len(s))
            return Q((x.T*local.inv()*x)[0])

        k = rng.randrange(1, n+1)
        decoder = Decoder(n, k, oracle)
        queries += len(decoder.observed)
        fits += 1
        for _ in range(16):
            S = rng.sample(range(1, n+1), rng.randrange(k+1))
            t = Q(rng.randrange(0, 11), rng.randrange(1, 8))
            assert decoder.predict(S, t) == oracle(S, t)
            predictions += 1
    print("Gram matrices failing diagonal dominance:", non_dominant)
    print("Decoder fits:", fits, "panels:", queries, "predictions:", predictions)


def graph_test(rng):
    for _ in range(120):
        n = rng.randrange(3, 8)
        E = {(rng.randrange(i), i) for i in range(1, n+1)}
        E |= {e for e in combinations(range(n+1), 2) if rng.random() < 0.4}
        G = Graph(n, E)
        prices = [0]+[rng.randrange(0, 7) for _ in range(n)]
        budget = rng.randrange(max(prices), sum(prices)+1)
        panels = [S for m in range(n+1) for S in combinations(range(1, n+1), m)
                  if sum(prices[i] for i in S) <= budget]
        assert G.explicit(panels) == max(L for cost, L in G.sweep(prices) if cost <= budget)
        panels += [rng.sample(range(1, n+1), rng.randrange(n+1)) for _ in range(4)]

        def allowed(s):
            return any(s.issubset(panel) for panel in panels)

        def linked(i, j):
            return tuple(sorted((i, j))) in E

        best = inf
        for m in range(2, n+1):
            for word in permutations(range(1, n+1), m):
                if not all(linked(i, j) for i, j in zip((0,)+word, word)):
                    continue
                if allowed(set(word)):
                    continue
                best = min(best, 2*m)
                for j, i in enumerate((0,)+word[:-2]):
                    if linked(word[-1], i):
                        best = min(best, m+j+1)
        assert best == G.vanishing(allowed)
    print("Weighted and irregular graph checks:", 120)


if __name__ == "__main__":
    rng = random.Random(9401971)
    gram_test(rng)
    graph_test(rng)
    print("PASS")
