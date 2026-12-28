"""Exact finite tests for Early-cover.tex. Python 3.10+, standard library.

These computations test identities, not the unbounded probability statements.
Run with assertions enabled. The separate scalar_sweep.py uses SciPy.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, factorial, prod


def matrix(n, term):
    return [[F(term(i, j)) for j in range(n)] for i in range(n)]


def identity(n):
    return matrix(n, lambda i, j: i == j)


def add(a, b, c=1):
    return matrix(len(a), lambda i, j: a[i][j]+c*b[i][j])


def mul(a, b):
    n = len(a)
    return matrix(n, lambda i, j: sum(a[i][k]*b[k][j] for k in range(n)))


def invert(a):
    """Exact determinant and inverse. All matrices used are positive definite."""
    n = len(a)
    h = [r+s for r, s in zip(a, identity(n))]
    det = F(1)
    for i in range(n):
        z = h[i][i]
        assert z > 0
        det *= z
        h[i] = [x/z for x in h[i]]
        for j in range(n):
            if j != i and (t := h[j][i]):
                h[j] = [x-t*y for x, y in zip(h[j], h[i])]
    return det, [row[n:] for row in h]


def principal(a, subset):
    return [[a[i][j] for j in subset] for i in subset]


def subsets(v):
    for k in range(len(v)+1):
        yield from combinations(v, k)


def reversible(seed):
    """Conductances whose row sums are proportional to squares."""
    n = len(seed)
    weights = [s*s*8*n for s in seed]
    m = matrix(n, lambda i, j: 0 if i == j else 1+(i+1)*(j+1) % 5)
    for i, row in enumerate(m):
        row[i] = weights[i]-sum(row)
        assert row[i] >= 0
    pi = [F(w, sum(weights)) for w in weights]
    p = matrix(n, lambda i, j: m[i][j]/weights[i])
    a, b = F(4, 7), F(1, 7)
    ordinary = matrix(n, lambda i, j: a*p[i][j]*seed[i]/seed[j])
    reset = matrix(n, lambda i, j: b*pi[j]*seed[i]/seed[j])
    total = add(ordinary, reset)
    assert all(total[i][j] == total[j][i] for i, j in product(range(n), repeat=2))
    return pi, p, ordinary, reset, total


def signed_integral(a):
    n = len(a)
    eye = identity(n)
    zinv2, g = invert(add(eye, a, -1))
    w = mul(add(eye, a), g)
    u = mul(add(eye, a), add(eye, a))
    v = mul(mul(a, a), w)
    assert add(u, v) == w
    assert all(1 <= u[i][i] <= 4 for i in range(n))
    # Compare the squares of positive terms, before inclusion-exclusion signs.
    for t in subsets(range(n)):
        s = sorted(set(range(n))-set(t))
        d = invert(principal(add(eye, a, -1), s))[0]
        lap = invert(principal(add(eye, w), t))[0]
        assert zinv2/d == 2**len(t)/lap
    return 2**n


def marking(seed):
    """Compute the two sides independently, including repeated words and holds."""
    n = len(seed)
    pi, p, ordinary, reset, _ = reversible(seed)
    cases = 0
    for m in range(n-1, 7):
        ordinary_prob = F(0)
        marked_intensity = F(0)
        for word in product(range(n), repeat=m+1):
            if len(set(word)) != n:
                continue
            ordinary_prob += pi[word[0]]*prod(p[i][j] for i, j in zip(word, word[1:]))
            pairs = list(zip(word, word[1:]+word[:1]))
            x = [ordinary[i][j] for i, j in pairs]
            for k, (i, j) in enumerate(pairs):
                marked_intensity += reset[i][j]*prod(x[:k]+x[k+1:])/(2*(m+1))
        assert marked_intensity == F(1, 14)*F(4, 7)**m*ordinary_prob
        cases += 1
    return cases


def counts(word, edges):
    return tuple(sum(1 for a, b in zip(word, word[1:]+word[:1])
                     if (min(a, b), max(a, b)) == e) for e in edges)


def gaussian_coefficient(key, edges, n):
    deg = [0]*n
    q = F(1)
    for c, (i, j) in zip(key, edges):
        deg[i] += c
        deg[j] += c
        q /= factorial(c)*(2**c if i == j else 1)
    if any(d % 2 for d in deg):
        return F(0)
    return q*prod(prod(range(1, d, 2)) for d in deg)


def loop_expansion(n, degree):
    """Power series exp(sum trace(A^k)/(2k)) vs Gaussian Wick coefficients."""
    edges = [(i, j) for i in range(n) for j in range(i, n)]
    z = (0,)*len(edges)
    exp = [defaultdict(F) for _ in range(degree+1)]
    exp[0][z] = F(1)
    log = [None]
    checked = 0
    for m in range(1, degree+1):
        trace = Counter(counts(word, edges) for word in product(range(n), repeat=m))
        log.append({k: F(v, 2*m) for k, v in trace.items()})
        # Differentiate the exponential series by homogeneous degree.
        for i in range(1, m+1):
            for a, x in log[i].items():
                for b, y in exp[m-i].items():
                    key = tuple(s+t for s, t in zip(a, b))
                    exp[m][key] += i*x*y/m

        def keys(length, weight):
            if length == 1:
                yield (weight,)
            else:
                for j in range(weight+1):
                    for k in keys(length-1, weight-j):
                        yield (j,)+k

        for key in keys(len(edges), m):
            assert exp[m].get(key, F(0)) == gaussian_coefficient(key, edges, n)
            checked += 1
    return checked


def parity():
    """All 0,1,2 multiplicities on the six possible edges of four vertices."""
    edges = tuple(combinations(range(4), 2))
    tests = 0
    for mult in product(range(3), repeat=len(edges)):
        copies = [e for e, m in zip(edges, mult) for _ in range(m)]
        reached = {0}
        for _ in range(3):
            for i, j in copies:
                if i in reached or j in reached:
                    reached.update([i, j])
        if len(reached) < 4:
            continue
        parities = Counter()
        for chosen in product((0, 1), repeat=len(copies)):
            bits = 0
            for take, (i, j) in zip(chosen, copies):
                if take:
                    bits ^= (1 << i) | (1 << j)
            parities[bits] += 1
        assert len(parities) == 8
        assert set(parities.values()) == {2**(len(copies)-3)}
        tests += 1
    return tests


def path_probability(graph, path):
    assert all(y in graph[x] for x, y in zip(path, path[1:]))
    return prod(F(1, len(graph[x])) for x in path[:-1])


def wedge(graph):
    """Enumerate whole classes, interleave every pair, and detect collisions."""
    n = len(graph)
    classes = defaultdict(list)
    pairs = 0

    def extend(path):
        if len(set(path)) == n:
            classes[(len(path)-1, path[-1], path.count(0)-1)].append(path)
            return
        if len(path) <= 6:
            for y in graph[path[-1]]:
                extend(path+(y,))

    extend((0,))
    lifted = {0: []}

    def vertex(i, copy):
        return i+copy*n if i else 0

    for copy in (0, 1):
        for x, adj in enumerate(graph):
            lifted.setdefault(vertex(x, copy), []).extend(vertex(y, copy) for y in adj)
    for (t, y, k), paths in classes.items():
        seen = set()
        p = sum(path_probability(graph, w) for w in paths)
        total = F(0)
        for left, right in product(paths, repeat=2):
            a = left[::-1]
            b = tuple(vertex(i, 1) for i in right)
            aa = [i for i, x in enumerate(a) if not x]
            bb = [i for i, x in enumerate(b) if not x]
            excursions = [[w[i+1:j+1] for i, j in zip(idx, idx[1:])]
                          for w, idx in [(a, aa), (b, bb)]]
            for chosen in combinations(range(2*k), k):
                it = [iter(z) for z in excursions]
                path = a[:aa[0]+1]
                for j in range(2*k):
                    path += next(it[int(j not in chosen)])
                path += b[bb[-1]+1:]
                assert len(path) == 2*t+1 and set(path) == set(lifted)
                assert path not in seen
                seen.add(path)
                total += path_probability(lifted, path)
                pairs += 1
        assert total == F(len(graph[0]), len(graph[y]))*p*p*F(comb(2*k, k), 2**(2*k+1))
    return len(classes), pairs


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled")
    seeds = [(1, 1), (1, 2, 3), (4, 1, 2, 3), (1, 3, 5, 2, 4, 1)]
    matrices = [reversible(s)[-1] for s in seeds]
    # Two examples with negative eigenvalues of the transition part.
    for n in [3, 6]:
        matrices.append(matrix(n, lambda i, j: F(3, 8) if (i-j) % n in {1, n-1} else 0))
    print("Signed Gaussian integral and covariance split:",
          sum(signed_integral(a) for a in matrices), "principal-minor identities")
    print("Marked paths vs rooted loops:", sum(marking(s) for s in seeds[:3]), "identities")
    print("All loop/Gaussian coefficients including holds:",
          loop_expansion(3, 7)+loop_expansion(4, 5))
    print("Uniform tree parity count:", parity(), "connected multigraphs")
    for graph in [((1, 2, 3), (0,), (0,), (0,)),
                  ((1, 2), (0, 2), (0, 1, 3), (2,)),
                  ((1,), (0, 2, 3), (1, 3), (1, 2))]:
        print("Wedge (classes, distinct combined prefixes):", wedge(graph))
    print("PASS exact finite diagnostics only")
