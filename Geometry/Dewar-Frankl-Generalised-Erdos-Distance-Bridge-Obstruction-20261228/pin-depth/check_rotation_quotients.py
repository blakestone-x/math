"""Finite diagnostics for rotation-quotients.md. Standard library, Python 3.10+."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import erf, log, pi, prod, sqrt, tan

if not __debug__:
    raise RuntimeError("run with assertions enabled")


def differences(x):
    return tuple(a-x[0] for a in x[1:])


def weighted(laws):
    entries = [range(len(p)) for p in laws]
    maxima = defaultdict(int)
    for x in product(*entries):
        d = differences(x)
        maxima[d] = max(maxima[d], prod(p[i] for p, i in zip(laws, x)))
    return F(sum(maxima.values()), prod(map(sum, laws)))


def small_bounds():
    # For the third width c, check c=b with the diagonal refinement
    # and c>=b+1 with the two-variable estimate at c=b+1.
    tests = equal = 0
    for b in range(1, 11):
        for a in range(1, b+1):
            bound = 1-F(a*b*b, (a+1)*b*(b+1)+a)
            assert bound**6 >= F(3, 5)**(a+2*b)
            equal += bound**6 == F(3, 5)**(a+2*b)
            pair = F(a+b+1, (a+1)*(b+1))
            assert pair**6 >= F(3, 5)**(a+2*b+1)
            tests += 2
    assert F(144, 23)**3 < F(5, 3)**11
    print("three-variable scalar comparisons", tests, "equalities", equal)
    examples = [(3, (50, 52, 53, 53, 52, 50), F(404837, 961000)),
                (4, (14, 17, 18, 17, 14), F(96339, 163840))]
    for k, p, expected in examples:
        r = weighted([p]*k)
        unif = weighted([(1,)*len(p)]*k)
        assert r == expected < unif == 1-F(len(p)-1, len(p))**k
        print("variables", k, "width", len(p)-1, "nonuniform", r, "uniform", unif)
    for t in range(1, 32):
        r = 1-F(t, t+1)**4
        assert r**4 >= F(369, 625)**t
        assert (r**4 == F(369, 625)**t) == (t == 4)
    assert 33 < F(625, 369)**8
    print("best uniform width at four variables", 4)


def label_example():
    # Labels 0 and 1 have the same box. Allow overlaps of allocations
    # across different labels and non-product subsets within a label.
    boxes = [(1, 2), (1, 2), (2, 0)]
    sets = [[(0, 0), (0, 2), (1, 1)],
            [(0, 2), (1, 2)],
            [(0, 0), (1, 0), (2, 0)]]
    words = [(s, x) for s, group in enumerate(sets) for x in group]
    assert all(0 <= v <= t for s, x in words for v, t in zip(x, boxes[s]))

    def output(inputs):
        groups, coords = zip(*inputs)
        return groups, tuple(differences(z) for z in zip(*coords))

    counts = []
    for k in (2, 3, 4):
        records = {output(x) for x in product(words, repeat=k)}
        counts.append(len(records))
        per_labels = Counter(s for s, d in records)
        for labels, n in per_labels.items():
            slices = {}
            for first in product(*[range(boxes[s][0]+1) for s in labels]):
                fibers = [[y for x, y in sets[s] if x == a]
                          for s, a in zip(labels, first)]
                key = differences(first)
                weight = prod(map(len, fibers))
                if weight > slices.get(key, (0, 0))[0]:
                    slices[key] = (weight, len({differences(z) for z in product(*fibers)}))
            bound = sum(size for weight, size in slices.values())
            assert bound <= n
        if k > 2:
            assert counts[-1] >= counts[-2]*len(words)
        if k == 3:
            # Outputs factor when each word is repeated independently
            # on a second block of primes.
            doubled = [((s, t), x+y) for (s, x), (t, y) in product(words, repeat=2)]
            assert len({output(x) for x in product(doubled, repeat=k)}) == len(records)**2
    print("labeled words", len(words), "output counts at k=2,3,4", *counts)


def variance_and_selection():
    # The variance bound uses only integers and rational numbers.
    # The monotone scores below use floating point with a strict buffer.
    examples = [((4, 0, 2), (1, 9, 1, 4), (8, 0, 0, 0, 5)),
                ((1, 3, 4, 3, 1),)*4,
                ((2, 1), (1, 3, 7), (0, 2, 4), (4, 0, 1), (1, 1))]
    total = passed = 0
    for laws in examples:
        widths = [len(p)-1 for p in laws]
        q = sum(F(1, t*t) for t in widths)
        avg = F(sum(widths), len(widths))
        r = weighted(laws)
        assert r*r >= 1/(1+3/q) >= 1/(1+3*avg**2/len(laws))
        for pad in (0.75, 2.5, 5.0):
            def score(t, x):
                w = pi/(t+2*pad)
                return -w/tan(w*(x+pad))
            center = sum(sum(m*score(t, j) for j, m in enumerate(p))/sum(p)
                         for t, p in zip(widths, laws))
            keep = set()
            weight = 0
            for x in product(*(range(t+1) for t in widths)):
                left, right = [sum(score(t, i+h) for t, i in zip(widths, x))-center
                               for h in (-0.5, 0.5)]
                total += 1
                assert left < right
                if left < -1e-10 and right > 1e-10:
                    key = differences(x)
                    assert key not in keep
                    keep.add(key)
                    weight += prod(p[i] for p, i in zip(laws, x))
            passed += len(keep)
            assert F(weight, prod(map(sum, laws))) <= r
    print("monotone score tests", total, "selected", passed)


def sine_and_limits():
    # Exactly proportional to sin^2((j+1)*pi/6).
    p = (1, 3, 4, 3, 1)
    for k in range(2, 7):
        tv = 0
        for x in product(range(len(p)), repeat=k):
            u = prod(p[i] for i in x)
            v = prod(p[i-1] if i else 0 for i in x)
            tv += max(u-v, 0)
        assert F(tv, sum(p)**k) == weighted([p]*k)
    print("sine-square shift identity through k=6")
    # Numerical illustration only. Refine a grid maximum.
    def objective(s):
        return -log(erf(pi/(sqrt(2)*s)))/s
    s = max((j/100 for j in range(1, 5001)), key=objective)
    for scale in (1000, 10000, 100000, 1000000):
        s = max((s+i/scale for i in range(-12, 13)), key=objective)
    assert 5.953 < s < 5.954 and 0.15295 < objective(s) < 0.15296
    print("numerical peak near %.4f with value %.8f" % (s, objective(s)))


if __name__ == "__main__":
    small_bounds()
    label_example()
    variance_and_selection()
    sine_and_limits()
