"""Finite, exact checks independent of floating point libraries. Run python -B check.py."""
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import inf
from random import Random

from cutoff import Graph, edge
from decoder import Decoder, gain

R = Random(20261226)


def sets(items, lo=0, hi=None):
    items = tuple(items)
    for size in range(lo, (len(items) if hi is None else hi) + 1):
        for part in combinations(items, size):
            yield frozenset(part)


def reach(edges, allowed):
    done = {0}
    while True:
        nxt = done | {i for e in edges if done.intersection(e)
                      and set(e) <= allowed | {0} for i in e}
        if nxt == done:
            return done
        done = nxt


def brute(n, edges, panels, cycles, dist):
    """Enumerate actual visible edges and all XOR sums of measured cycles."""
    visible, known = set(), {frozenset()}
    for panel in panels:
        seen = reach(edges, panel)
        visible.update(e for e in edges if set(e) <= seen)
        for cycle, nodes in cycles:
            if nodes <= seen and cycle not in known:
                known.update([c ^ cycle for c in known])
    candidates = [2 + 2*min(dist[i], dist[j]) for i, j in edges - visible]
    candidates.extend(len(c) + 2*min(dist[i] for i in vertices)
                      for c, vertices in cycles if c not in known)
    return min(candidates, default=inf)


def graph_cases(n, edges):
    g = Graph(n, edges)
    dist = {0: 0}
    for d in range(1, n+1):
        frontier = {v for e in edges if any(u in dist for u in e) for v in e}
        dist.update({v: d for v in frontier if v not in dist})
    cycles = []
    for c in sets(sorted(edges), 3, min(len(edges), n+1)):
        ends = [v for e in c for v in e]
        if all(ends.count(v) == 2 for v in set(ends)):
            # On <=5 vertices a nonempty 2-regular simple subgraph is connected.
            cycles.append((c, set(ends)))
    sensors = set(range(1, n+1))
    tests = 0
    for w in [[0] + [1]*n, [0] + [R.randrange(4) for _ in range(n)]]:
        sweep = g.sweep(w)
        for b in range(max(w), sum(w)+1):
            panels = [s for s in sets(sorted(sensors)) if sum(w[i] for i in s) <= b]
            length = max(l for cost, l in sweep if cost <= b)
            assert length == g.explicit(panels) == brute(n, edges, panels, cycles, dist)
            tests += 1
    panels = [{i} for i in sensors] + [set(R.sample(sorted(sensors), R.randrange(n+1)))
                                        for _ in range(3)]
    assert g.explicit(panels) == brute(n, edges, panels, cycles, dist)
    for k in range(1, n+1):
        assert g.vanishing(lambda s: len(s) <= k) <= g.explicit(sets(sensors, k, k))
    return tests + 1


def system(n, edges):
    # Strict diagonal dominance of H, arbitrary rational target coefficients.
    w = {e: Q(R.choice([-3, -2, -1, 1, 2, 3]), R.choice([1, 2, 3]))
         for e in sorted(edges)}
    for i in range(1, n+1):
        w[i, i] = sum(abs(w[e]) for e in edges if i in e and 0 not in e) + R.randint(1, 3)
    return w


def decode(n, w, k, exhaustive=True):
    """Use a sensor oracle at 0 and 1, then check an unmeasured load."""
    calls = []
    def read(s, t):
        assert len(s) <= k and t in (0, 1)
        calls.append((s, t))
        return gain(w, s, t)

    d = Decoder(n, k, read)
    count = len(calls)
    assert count == len(set(calls)) == 2*len(d.observed)
    assert count <= 4*n*(n+1)
    sensors = range(1, n+1)
    panels = (sets(sensors, 1, k) if exhaustive else
              [R.sample(sensors, R.randint(1, k)) for _ in range(12)])
    predicted = 0
    for s in panels:
        t = Q(7, 3)
        assert d.predict(s, t) == gain(w, s, t)
        predicted += 1
    assert count == len(calls)
    return count//2, predicted


def examples():
    all3 = list(sets([1, 2, 3], 1))
    def gains(w, t=0):
        return [gain(w, s, t) for s in all3]

    plus = {(1, 1): 2, (2, 2): 2, (3, 3): 2, (0, 1): 1, (0, 3): 1,
            (1, 2): 1, (2, 3): 1}
    minus = {**plus, (0, 3): -1}
    assert gains(plus)[:-1] == gains(minus)[:-1]
    assert (3-gains(plus)[-1], 3-gains(minus)[-1]) == (1, 2)
    print("Three-sensor residual variances: 1 and 2")
    a = {(i, i): 1 for i in (1, 2, 3)}
    x = {**a, (0, 1): Q(1, 10), (0, 2): Q(1, 5), (0, 3): Q(1, 10),
         (1, 2): Q(1, 5), (1, 3): Q(1, 5)}
    y = {**x, (1, 2): Q(5, 7)}
    assert gains(x)[:-1] == gains(y)[:-1]
    assert (gains(x)[-1], gains(y)[-1]) == (Q(119, 2300), Q(3239, 55100))
    x = {**a, (0, 1): Q(1, 10), (0, 2): Q(1, 10), (1, 2): Q(3, 4),
         (1, 3): Q(3, 10), (2, 3): Q(2, 5)}
    y = {**x, (1, 3): -Q(3, 10)}
    assert gains(x) == gains(y) and gains(x)[-1] == Q(1, 75)
    assert gains(x, 1)[-1] != gains(y, 1)[-1]
    for w in (x, y):
        decode(3, w, 3)
    # Oppositely changing profiles (0,1) and (1,0).
    # U=1/3, V=4/3, W=2/3, lambda=6, e=10
    x = {(1, 1): 60+Q(1, 3), (2, 2): 2, (0, 1): 6, (0, 2): 1,
         (1, 2): 10+Q(2, 3)}
    y = {**x, (1, 2): 10-Q(2, 3)}
    for w in (x, y):
        for i in (1, 2):
            loaded = {**w, (i, i): w[i, i]+1}
            assert gain(loaded, (1, 2)) == Q(3, 5)
    assert gain(x, (1, 2)) != gain(y, (1, 2))
    print("One-setting and crossing-profile counterexamples: exact checks passed")

    square = [(0, 1), (1, 2), (2, 3), (3, 0), (0, 4), (4, 5), (5, 6)]
    for root, expected in [(0, inf), (4, 6)]:
        swap = {root: 0, 0: root}
        g = Graph(6, [(swap.get(i, i), swap.get(j, j)) for i, j in square])
        assert g.explicit(sets(range(1, 7), 3, 3)) == expected
        assert max(g.candidates([0]+[1]*6)[0].values()) == 3
    print("Moving the root: all edges visible in both, lengths infinity and 6")
    for n in range(2, 7):
        g = Graph(n, combinations(range(n+1), 2))
        for k in range(1, n):
            assert g.vanishing(lambda s: len(s) <= k) == k+2
            if k >= 2:
                assert g.explicit(sets(range(1, n+1), k, k)) == inf


def universal_roots():
    # Compare the vanishing-error length to direct Hamiltonian path search.
    for n in (3, 4, 5):
        count = yes = 0
        for edges in sets(combinations(range(1, n+1), 2)):
            g = Graph(n, edges | {(0, i) for i in range(1, n+1)})
            ham = any(all(edge(u, v) in edges for u, v in zip(order, order[1:]))
                      for order in permutations(range(1, n+1)))
            assert g.explicit(sets(range(1, n+1), n-1, n-1)) == inf
            assert g.vanishing(lambda s: len(s) <= n-1) == (n+1 if ham else inf)
            count += 1
            yes += int(ham)
        print(f"Universal root, n={n}: positive right limit in {yes} of {count} graphs")


def main():
    examples()
    universal_roots()
    cases = graphs = calls = fits = predictions = 0
    for n in range(1, 5):
        for edges in sets(combinations(range(n+1), 2), n):
            if len(reach(edges, set(range(n+1)))) < n+1:
                continue
            cases += graph_cases(n, edges)
            graphs += 1
            w = system(n, edges)
            for k in range(1, n+1):
                c, p = decode(n, w, k)
                calls += c
                predictions += p
                fits += 1
    assert graphs == 771
    print("Connected labelled supports on 2 through 5 vertices:", graphs)
    print("Brute graph comparisons (budgets and irregular families):", cases)
    for n in range(5, 11):
        for j in range(12):
            edges = [e for e in combinations(range(n+1), 2) if R.random() < (j+1)/13]
            c, p = decode(n, system(n, edges), R.randint(1, n), exhaustive=False)
            calls += c
            predictions += p
            fits += 1
    print("Rational decoder fits:", fits, "panels read at two settings:", calls)
    print("Exact predictions checked at load 7/3:", predictions)
    n = 12
    c, _ = decode(n, system(n, list(combinations(range(n+1), 2))), n, exhaustive=False)
    print("12 dense sensors:", c, "queried panels out of", 2**n-1)
    print("PASS")


if __name__ == "__main__":
    main()
