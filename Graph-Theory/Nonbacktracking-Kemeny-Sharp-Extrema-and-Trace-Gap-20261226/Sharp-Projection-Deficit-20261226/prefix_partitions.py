"""Exhaustive partition recursion for the fixed 32-slot prefix problem.

Costs include charges on internal vertices and on edges joining two
internal vertices. The final edge to each leaf slot belongs to the
binary subtree contribution, so singleton children have zero cost here.
Python 3, standard library.
"""
from fractions import Fraction as Q
from math import prod, comb

K = 32


def partitions(n, bound):
    """Every integer partition once in nonincreasing order."""
    if n == 0:
        yield ()
    else:
        for v in range(min(n, bound), 0, -1):
            for p in partitions(n-v, v):
                yield (v,)+p


def charge(d):
    return Q((d-2)*(d-3), 6*d)


def edge(s):
    return Q(2*s*(K-s), K**2)


def run():
    # F[s] includes the incoming edge when the node is internal and nonroot.
    F = {1: Q(0)}
    counts = {1: 1}
    witnesses = {}
    tested = 0
    for s in range(2, K+1):
        root = s == K
        options = {}
        for p in partitions(s, s-1):
            tested += 1
            cost = charge(len(p) + int(not root)) + sum(F[j] for j in p)
            if not root:
                cost += edge(s)
            options[p] = cost
        F[s] = min(options.values())
        best = [p for p in options if options[p] == F[s]]
        # Distinguish rooted unordered unlabelled trees up to isomorphism.
        counts[s] = sum(prod(comb(counts[j]+p.count(j)-1, p.count(j))
                             for j in set(p)) for p in best)
        witnesses[s] = best
    roots = [(30,1,1), (29,1,1,1), (3,)*10+(2,)]
    assert witnesses[K] == roots
    assert witnesses[30] == [(3,)*10]
    assert witnesses[29] == [(3,)*9+(2,)]
    assert witnesses[3] == [(1,1,1)] and witnesses[2] == [(1,1)]
    assert counts[K] == 3
    binary = sum(2**i * edge(K//2**i) for i in range(1, 5))
    saving = binary - F[K]
    assert saving == Q(113,48) + Q(85,2816)
    print("K =", K, "partitions tested across all sizes =", tested)
    print("root partitions tested =", len(options))
    print("optimal unordered rooted shapes =", counts[K])
    print("optimal root partitions =", witnesses[K])
    print("optimal B =", F[K], "balanced binary B =", binary,
          "saving =", saving)
    print("best strictly larger cost at a distinct root partition =",
          min(v for v in options.values() if v > F[K]))


if __name__ == "__main__":
    run()
