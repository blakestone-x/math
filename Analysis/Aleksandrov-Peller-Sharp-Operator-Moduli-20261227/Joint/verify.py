"""Reproducible finite checks of the Hilbert matrix and prefix arguments.

Use Python 3.10 or later with the standard library. Fractions are exact.
The comparisons for actual (untruncated) path sums use integer floors with
the displayed error accounted for. The asymptotic assertions and the
operator inequalities in the manuscript require the mathematical proof.
"""
from collections import defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import product, permutations
from math import comb, factorial, prod


def require(condition):
    if not condition:
        raise AssertionError("failed exact check")


def matrix(b):
    h = [[Q(1, j - i) if i != j else Q(0) for j in range(b)] for i in range(b)]
    row = list(map(sum, h))
    result = [[h[i][j] + (row[j] - row[i]) / b for j in range(b)] for i in range(b)]
    require(all(sum(r) == 0 for r in result))
    require(all(result[i][j] == -result[j][i] for i in range(b) for j in range(b)))
    return result


def one_level(b, p):
    """Dynamic evaluation of the unnormalized centered Hilbert test."""
    a = matrix(b)
    total = Q(0)
    for i in range(b):
        cur = [Q(i == j) for j in range(b)]
        for _ in range(p):
            cur = [sum(cur[k] * a[k][j] for k in range(b))
                   * Q(2**j, 2**j + 2**i) for j in range(b)]
        total += sum(cur)
    return total / (2*b)


def check_symmetrization():
    for p in range(1, 8):
        nodes = [Q(j*j + 1, 3) for j in range(1, p+1)]
        for start in [Q(0), Q(-3, 2), Q(4)]:
            lhs = sum(1 / prod(x-y for x, y in zip(order, (start,) + order))
                      for order in permutations(nodes))
            require(lhs == 1 / prod(t-start for t in nodes))
    print("Partial fractions passed for orders 1 through 7 at three origins.")


def paths(b, p):
    """Two levels. Independently enumerate paths using the full spectral jets."""
    alphabet = tuple(range(1, b+1)) + tuple(range(-b, 0))
    leaves = tuple(product(alphabet, repeat=2))
    a = matrix(b)
    delta = Q(1, 2**(8*b))

    @lru_cache(None)
    def point(word):
        return sum(((1 if z > 0 else -1) * delta**j / 2**abs(z)
                    for j, z in enumerate(word)), Q(0))

    def jet(word, order):
        # Taylor coefficient at a child center. Only positive branches
        # contribute. All deeper supports vanish near this point.
        t = point(word)
        return comb(p, order) * sum(
            ((t-point(word[:j]))**(p-order) -
             (t-point(word[:j+1]))**(p-order))
            for j, sign in enumerate(word) if sign > 0)

    @lru_cache(None)
    def dd(words):
        if words[0] == words[-1]:
            return jet(words[0], len(words)-1)
        return (dd(words[:-1]) - dd(words[1:])) / (point(words[0]) - point(words[-1]))

    @lru_cache(None)
    def edges(x, level, first):
        axis = level-1
        if (x[axis] > 0) != first:
            return []
        result = []
        for y in leaves:
            if y[:axis] != x[:axis] or y[axis] > 0:
                continue
            weight = a[abs(x[axis])-1][abs(y[axis])-1] / (2*b)**(2-level)
            if weight:
                result.append((y, weight))
        require(sum(w for _, w in result) == 0)
        return result

    def enumerate_paths(levels, xs, weight):
        pos = len(xs)-1
        if pos == p:
            yield xs, weight
        else:
            for y, w in edges(xs[-1], levels[pos], pos == 0):
                yield from enumerate_paths(levels, xs+(y,), weight*w)

    single = one_level(b, p)
    path_count = 0
    scale = 2**90
    lo = 0
    for levels in product([1, 2], repeat=p):
        uniform = levels[0] == levels[-1] and min(levels) == max(levels)
        depth = levels[0] if uniform else max(levels)-1
        grouped = defaultdict(Q)
        for start in leaves:
            for xs, weight in enumerate_paths(levels, (start,), Q(1, len(leaves))):
                path_count += 1
                grouped[tuple(x[:depth] for x in xs)] += weight
                value = weight * dd(tuple(sorted(xs)))
                lo += scale * value.numerator // value.denominator
        if uniform:
            require(sum(w * dd(tuple(sorted(xs))) for xs, w in grouped.items()) == single)
        else:
            require(all(w == 0 for w in grouped.values()))

    deviation = max(abs(Q(bound, scale) - 2*single) for bound in [lo, lo+path_count])
    require(deviation < Q(1, 1000)*abs(2*single))
    print(f"b={b}, p={p}, leaves={len(leaves)}, paths={path_count}. "
          f"Collapsed one-level value {single}. "
          f"Two-level error < 1/1000 of its collapsed magnitude.")


if __name__ == "__main__":
    check_symmetrization()
    for b, p in [(3, 1), (3, 2), (4, 2), (3, 3)]:
        paths(b, p)
    print("All equal-level identities and all mixed-level cancellations passed.")
    print("Small b can have either sign. The analytical lower bound requires large b.")
