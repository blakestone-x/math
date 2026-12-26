"""Exact tests of parallel.md. Run with Python 3.12.

Requires only the standard library and the original ../verify.py.
Every listed weight is exp(-2J). The fourth entry is the sheet bit.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from verify import K, Model  # noqa: E402


def run(name, n, stages, thresholds):
    # Each model is computed afresh from spin configurations.
    # Compare consecutive models at the predicted moment thresholds.
    assert all([e[:3] for e in edges] == [e[:3] for e in stages[0]]
               for edges in stages)
    models = [Model(n, edges, 2) for edges in stages]
    for a, b, first in zip(models, models[1:], thresholds, strict=False):
        for i, r in enumerate(first):
            for k in range(K+1):
                gap = b.q[i][k] - a.q[i][k]
                assert (gap > 0 if k >= r else gap == 0)
    assert len(thresholds) == len(models)-1
    base = Model(n, stages[0])
    assert models[0].q == base.q
    checks = 0
    for r in range(1, 4):
        for marks in combinations_with_replacement(range(n), 2*r):
            # The first model is two copies of the base.
            values = [(-1)**(r-1)*m.cumulant(marks) for m in models]
            assert values[0] == 2*(-1)**(r-1)*base.cumulant(marks)
            assert all(a <= b for a, b in zip(values, values[1:]))
            assert values[-1] > values[0]
            checks += 1
    print(name, "first strict orders by step", thresholds,
          "checked through", K, "cumulant lists", checks)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    # K4 with two disjoint parallel pairs. One has unequal strengths.
    start = [(u, v, F(1, 3), 0) for u, v in combinations(range(4), 2)]
    start += [(0, 1, F(1, 3), 0), (2, 3, F(3, 4), 0)]
    finish = start[:-2] + [(u, v, p, 1) for u, v, p, _ in start[-2:]]
    run("complete graph", 4, [start, finish], [[2, 2, 2, 2]])

    # Two triangles sharing vertex 0. Extra parallel pairs across the cut
    # force 2-connectivity in the base yet have zero difference K.
    start = [(0, i, F(1, i+1), 0) for i in range(1, 5)]
    start += [(1, 2, F(1, 3), 0), (3, 4, F(2, 3), 0)]
    cross = [(1, 3, F(2, 5), 0), (2, 4, F(1, 4), 0)]
    start += cross*2
    mid = start[:-2] + [(u, v, p, 1) for u, v, p, _ in cross]
    second = mid.copy()
    second[4] = (1, 2, F(1, 3), 1)
    last = second.copy()
    last[5] = (3, 4, F(2, 3), 1)
    run("triangles with parallel connections", 5,
        [start, mid, second, last],
        [[3, 2, 2, 2, 2], [3, 3, 3, 4, 4], [3, 4, 4, 3, 3]])
