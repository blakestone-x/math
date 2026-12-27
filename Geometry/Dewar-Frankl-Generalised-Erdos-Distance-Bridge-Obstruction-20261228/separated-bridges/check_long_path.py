"""Python 3.10+ diagnostics for long-path.md, using integer squared lengths.

For k=3 the transitions are a singleton then a triangle with distinct
terminals. Test one and two periods, counting all chains including repeats.
The product fixture gives uniform chain weights within each initial phase.
No test here certifies the asymptotic or geometric inputs.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product

if not __debug__:
    raise SystemExit("Enable assertions to run this diagnostic.")

P = tuple(product(range(2), range(3))) + ((2, 1),)
V = range(len(P))
S = (range(3), range(3, 7))
U = tuple(product(*S))


def distance(i, j):
    x, y = P[i]
    u, v = P[j]
    return (x-u)**2 + (y-v)**2


def color(i, j):
    # Labels travel with the original X -> Y segment, even in reverse.
    return distance(i, j), i % 2


def direct(phase):
    """Enumerate one block a-b-c, triangle c-t-e, e-f and join on e-f."""
    base = Counter(color(*e) for e in U)
    assert len(base) > len({r for r, _ in base})
    X, Y = S[phase], S[1-phase]
    blocks = defaultdict(list)
    counts, injective = Counter(), Counter()
    for a, b, c, t, e, f in product(X, Y, X, V, X, Y):
        if len({c, t, e}) != 3:
            continue
        tri = distance(c, t), distance(t, e), distance(e, c)
        edges = ((a, b), (c, b), (e, f))
        w = tuple(color(*(edge[::-1] if phase else edge)) for edge in edges)
        word = w[0], w[1], tri, w[2]
        blocks[a, b].append(((e, f), word))
        counts[word] += 1
        if len({a, b, c, t, e, f}) == 6:
            injective[word] += 1
    # Independent check via injections. Missing global injections must
    # not remove words from the full comparison-matrix calculation.
    check = Counter()
    for a, b, c, t, e, f in permutations(V, 6):
        if {a, c, e} <= set(X) and {b, f} <= set(Y):
            tri = distance(c, t), distance(t, e), distance(e, c)
            colors = ((color(b, a), color(b, c), color(f, e)) if phase else
                      (color(a, b), color(c, b), color(e, f)))
            check[colors[0], colors[1], tri, colors[2]] += 1
    assert check == injective and 0 < injective.total() < counts.total()

    # Uniform outgoing multiplicity also checks the normalization in a phase.
    d = len(X)*len(Y)*(len(X)-1)*(len(P)-2)
    assert len(blocks) == len(U) and all(len(v) == d for v in blocks.values())
    pairs = Counter()
    for first in blocks.values():
        for shared, w in first:
            for _, u in blocks[shared]:
                assert w[-1] == u[0]
                pairs[w + u[1:]] += 1
    assert pairs.total() == len(U)*d*d
    # Both overlapping blocks must recover the one-period distribution.
    for off in (0, 3):
        marginal = Counter()
        for word, n in pairs.items():
            marginal[word[off:off+4]] += n
        assert marginal == Counter({w: d*n for w, n in counts.items()})
    for i in (0, 1, 3, 4, 6):
        marginal = Counter()
        for word, n in pairs.items():
            marginal[word[i]] += n
        assert marginal == Counter({w: d*d*n for w, n in base.items()})
    print("phase", phase, "3_edges", counts.total(), "injective",
          injective.total(), "5_edges", pairs.total())
    return counts, pairs


def factors(phase, labeled):
    """Entry, exit and local record for the four successive factors."""
    edges = [(i, j, color(i, j) if labeled else distance(i, j)) for i, j in U]
    reverse = [(j, i, c) for i, j, c in edges]
    if phase:
        edges, reverse = reverse, edges
    singleton = [(v, v, ()) for v in S[1-phase]]
    triangle = [(i, j, (distance(i, t), distance(t, j), distance(j, i)))
                for i, j in permutations(S[phase], 2) for t in V if t not in (i, j)]
    return edges, singleton, reverse, triangle


def compare(left, right):
    matrix = Counter()
    for (i, j, r), (a, b, s) in product(left, right):
        if r == s:
            matrix[(i, a), (j, b)] += 1
    return matrix


def paired(phase, other, labeled, periods):
    left, right = factors(phase, labeled), factors(other, labeled)
    matrices = [compare(A, B) for A, B in zip(left, right)]
    v = Counter(product(V, repeat=2))
    for matrix in matrices*periods + matrices[:1]:
        out = Counter()
        for (src, dst), weight in matrix.items():
            out[dst] += v[src]*weight
        v = out
    return v.total()


def remove_labels(counts):
    lengths = Counter()
    for word, n in counts.items():
        lengths[tuple(c if i % 3 == 2 else c[0] for i, c in enumerate(word))] += n
    return lengths


def check_words():
    direct_counts = [direct(p) for p in range(2)]
    for periods in (1, 2):
        words = [a[periods-1] for a in direct_counts]
        for labeled in (True, False):
            if not labeled:
                words = [remove_labels(w) for w in words]
            collisions = []
            for p, q in product(range(2), repeat=2):
                observed = sum(n*words[q][w] for w, n in words[p].items())
                assert observed == paired(p, q, labeled, periods) > 0
                collisions.append(observed)
            assert collisions[1] == collisions[2]
            # Initial orientation is a fair coin. Phase totals can differ.
            totals = [w.total() for w in words]
            mass = Counter()
            for p in range(2):
                for w, n in words[p].items():
                    mass[w] += F(n, 2*totals[p])
            assert mass.total() == 1
            mix = sum(F(collisions[2*p+q], 4*totals[p]*totals[q])
                      for p, q in product(range(2), repeat=2))
            assert mix == sum(v*v for v in mass.values())
            print("periods", periods, "labeled", labeled,
                  "collisions_00_01_10_11", *collisions, "mixed_probability", mix)


def check_exponents():
    for k in range(3, 201):
        p = F(4*k-3, 5)
        x = (p-F(2*(k-1), 3))/(2*k)
        r = F(k+2, 6*k)
        assert x == F(1, 15)+F(1, 30*k) == F(1, 20)+r/10
        cap = F((2*k+1)*6, 15*(7*k-1))
        assert cap == (p-F(2*(k-1), 3))*6/(7*k-1) > F(1, 10)
        assert cap - F(1, 10) == F(k+5, 10*(7*k-1))
    print("exponents k=3..200 PASS")


if __name__ == "__main__":
    check_words()
    check_exponents()
    print("PASS")
