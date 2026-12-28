"""Finite diagnostics for kernel-rectangles.md. Standard library, Python 3.10+."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import isqrt, log, prod

if not __debug__:
    raise RuntimeError("Run with assertions")


def law(paths, depth):
    """Next-symbol distributions, with the tile identifier revealed last."""
    counts = Counter(path[:depth] for path in paths)
    pairs = Counter((path[:depth], path[depth]) for path in paths)
    result = {prefix: Counter() for prefix in counts}
    for (prefix, value), number in pairs.items():
        result[prefix][value] = F(number, counts[prefix])
    return counts, result


def tv(f, g):
    return sum(abs(f[i] - g[i]) for i in f.keys() | g.keys()) / 2


def clipped(f, g, p):
    mean = F(p-1, p)

    def clip(x):
        return F(1) if x >= F(1, p) else mean/(1-x)

    matrix = {(i, j): F(i != j)*clip(g[i])*clip(f[j])/mean
              for i in f for j in g}
    assert all(0 <= value <= 1/mean for value in matrix.values())
    for i in f:
        assert sum(matrix[i, j]*g[j] for j in g) <= 1
        assert sum(abs(matrix[i, j]-1)*g[j] for j in g) <= F(5, p)
    for j in g:
        assert sum(matrix[i, j]*f[i] for i in f) <= 1
        assert sum(abs(matrix[i, j]-1)*f[i] for i in f) <= F(5, p)
    return matrix


def tilted(paths, selected, original, levels):
    entropy = 0.0
    budget = F(0)
    data = []
    for depth in range(levels+1):
        counts, laws = law(selected, depth)
        shifts = {}
        for prefix, fp in laws.items():
            f = original[depth][prefix]
            prob = F(counts[prefix], len(selected))
            shifts[prefix] = tv(fp, f)
            budget += prob * shifts[prefix]**2
            kl = sum(float(w)*log(w/f[i]) for i, w in fp.items())
            assert kl + 1e-12 >= 2*shifts[prefix]**2
            entropy += float(prob)*kl
        data.append((laws, shifts))
    assert abs(entropy - log(F(len(paths), len(selected)))) < 1e-11
    assert 2*budget <= entropy+1e-11
    return data


def rectangles():
    primes = (5, 3, 2)
    paths = [(a, b, c, r) for a, b, c in product(*map(range, primes))
             for r in range(1+(a+b+2*c) % 3)]
    assert len(set(path[:-1] for path in paths)) < len(paths)
    original = [law(paths, i)[1] for i in range(4)]
    events = [paths, [x for x in paths if x[3] > 0],
              [x for x in paths if x[0] + x[1] == 2],
              [x for x in paths if (sum(x) % 3) == 0],
              [x for x in paths if x[1] != x[2] and x[3] == 1],
              [paths[0]], [paths[-1]]]
    changes = [tilted(paths, selected, original, len(primes))
               for selected in events]
    kernels = {}
    for i, p in enumerate(primes):
        for x, y in product(original[i], repeat=2):
            # Include an unused test at some histories.
            f, g = original[i][x], original[i][y]
            kernels[i, x, y] = (clipped(f, g, p) if (sum(x)+sum(y)) % 4 != 3
                                else dict.fromkeys(product(f, g), F(1)))
    checked = 0
    gains = 0
    max_mean = F(0)
    for left, right in product(range(len(events)), repeat=2):
        a, b = events[left], events[right]
        pairs = list(product(a, b))
        for i, p in enumerate(primes):
            f_all, u = changes[left][i]
            g_all, v = changes[right][i]
            for x, y in product(f_all, g_all):
                f, g = f_all[x], g_all[y]
                matrix = kernels[i, x, y]
                gain = sum((matrix[r, s]-1)*f[r]*g[s] for r, s in product(f, g))
                bound = (5+2)*(u[x]+v[y])/p
                assert gain <= bound  # exact (4)
                gains += gain > 0
                checked += 1
        # Telescope a full product and a subproduct skipping a middle level.
        for chosen in ((0, 1, 2), (0, 2)):
            before = dict.fromkeys(pairs, F(1))
            partial = F(1)
            for i in chosen:
                u = changes[left][i][1]
                v = changes[right][i][1]
                new = {(x, y): old*kernels[i, x[:i], y[:i]][x[i], y[i]]
                       for (x, y), old in before.items()}
                incr = sum(new[k]-before[k] for k in pairs)/len(pairs)
                upper = sum(w*(u[x[:i]]+v[y[:i]]) for (x, y), w in before.items())
                assert incr <= 7*upper/(primes[i]*len(pairs))
                partial += incr
                assert partial == sum(new.values())/len(pairs)
                before = new
            if chosen == (0, 1, 2):
                max_mean = max(max_mean, partial)
    assert gains > 0 and max_mean > 1
    print("rectangles", len(events)**2, "tiles", len(paths),
          "conditional estimates", checked, "positive gains", gains)
    print("maximum conditional product", max_mean)


def fresh_primes(u):
    high = min(u**3, 500000)
    flags = bytearray([1])*(high+1)
    for i in range(2, isqrt(high)+1):
        if flags[i]:
            flags[i*i::i] = bytes(1+(high-i*i)//i)
    return (p for p in range(u*u+1, high) if flags[p])


def obstruction(primes):
    words = list(product(*map(range, primes)))
    u, d = len(words), prod(p-1 for p in primes)
    labels = fresh_primes(u)
    residual = [set() for _ in words]
    edges = 0
    for i, j in combinations(range(u), 2):
        if all(a != b for a, b in zip(words[i], words[j])):
            p = next(labels)
            residual[i].add(p)
            residual[j].add(p)
            edges += 1
    assert 2*edges == u*d
    assert all(len(s) == d and all(u*u < p < u**3 for p in s) for s in residual)
    counts = Counter(p for support in residual for p in support)
    assert set(counts.values()) == {2}
    # h >= 4*d*log U, L = U*d*log U, so alpha >= 4/U.
    assert all(F(counts[p], u) < F(4, u) for p in counts)
    peak = prod(F(p, p-1) for p in primes)
    lost = F(0)
    for i, s in enumerate(residual):
        row = 0
        for j, t in enumerate(residual):
            if s.isdisjoint(t):
                continue
            row += 1
            if i != j:
                assert len(s & t) == 1
                lost += peak
        assert row == d + 1
    assert lost == u*u and peak*d == u
    print("obstruction", primes, "edges", edges, "peak", peak,
          "unweighted loss", F(d+1, u), "kernel loss", lost/(u*u))


if __name__ == "__main__":
    rectangles()
    for trial in ((5, 13), (5, 17), (13, 17)):
        obstruction(trial)
