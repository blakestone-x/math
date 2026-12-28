"""Finite exact checks for sparse-tangents.md. Python 3.10+, standard library."""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import gcd
from random import Random


def sub(a, b):
    return a[0] - b[0], a[1] - b[1]


def dot(a, b):
    return a[0] * b[0] + a[1] * b[1]


def project(v):
    x, y = v
    d = gcd(x, y)
    assert d
    if x < 0 or (x == 0 and y < 0):
        d = -d
    return x // d, y // d


def check_groups():
    # The two pools use the same group indices, even at their lower limits.
    D = 32
    m, R = D // 16, 4 * D
    sizes = [(512 * D, 512 * D + 17), (512 * D + 1, 0), (0, 512 * D)]
    total = 0
    for repeated, singles in sizes:
        groups = [[] for _ in range(2 * R)]
        for i in range(repeated):
            groups[i % len(groups)].append(project((0, (-1)**i * (i + 1))))
        for i in range(singles):
            groups[i % len(groups)].append(project((1, i)))
        for chosen in combinations(groups, m):
            tested = set().union(*chosen)
            if repeated:
                assert (0, 1) in tested
                tested.remove((0, 1))
            if singles:
                assert len(tested) >= 4 * D > D
            total += 1
    print(f"groups: D={D}, m={m}, selections={total}, all three pool patterns pass")


def comparisons(P):
    rows, eligible = [], []
    for x in range(len(P)):
        circles = defaultdict(list)
        for y in range(len(P)):
            if x != y:
                d = sub(P[x], P[y])
                circles[dot(d, d)].append(y)
        targets = 0
        for C in circles.values():
            if len(C) >= 3:
                targets += len(C)
                for i, y in enumerate(C):
                    for z in (C[i-1], C[(i+1) % len(C)]):
                        rows.append((x, y, z))
        eligible.append(targets)
    assert min(eligible) > 0
    assert len(set(rows)) == len(rows)
    assert set(rows) == {(x, z, y) for x, y, z in rows}
    return rows, min(eligible)


def line(a, b):
    x, y = project(sub(a, b))
    return x, y, y * a[0] - x * a[1]


def collinearities(P, C):
    lines = defaultdict(set)
    all_sites = set(range(len(P)))
    for i, j in combinations(all_sites, 2):
        lines[line(P[i], P[j])].update((i, j))
    designated = {i: max((l for l in lines if i in lines[l]),
                         key=lambda l: (len(lines[l]), l)) for i in all_sites}
    z = {l: sum(designated[y] != l for y in pts) for l, pts in lines.items()}
    for l in lines:
        intersecting = {designated[y] for y in lines[l] if designated[y] != l}
        assert z[l] == len(intersecting)
        assert all(len(lines[d]) >= len(lines[l]) for d in intersecting)
    weights = {(x, p): z[line(P[x], P[p])]
               for x in all_sites for p in all_sites - {x}}
    assert sum(weights.values()) == sum(
        len(pts) * (len(pts) - 1) * z[l] for l, pts in lines.items())
    rng = Random(604)
    samples = [all_sites] + [set(rng.sample(sorted(all_sites), k))
                             for k in range(2, len(P)) for _ in range(3)]
    deleted = 0
    for S in samples:
        W = sum(weights[x, p] for x in S for p in S - {x})
        kept = defaultdict(set)
        cost = 0
        for x, y, u in C:
            if x not in S:
                continue
            if any((l := line(P[a], P[x])) != designated[a]
                   and lines[l] & (S - {a, x}) for a in (y, u)):
                cost += 1
                continue
            for a in (y, u):
                kept[a, line(P[a], P[x])].add(x)
        assert all(l == designated[y] or len(xs) == 1 for (y, l), xs in kept.items())
        assert cost <= 4 * W
        deleted += cost
    assert deleted
    # Check the random halving expectation by exhaustive division of a small S.
    S = set(range(10))
    W = sum(weights[x, p] for x in S for p in S - {x})
    assert W
    crossing = [sum(weights[x, p] for x in I for p in S - set(I))
                for I in combinations(sorted(S), len(S) // 2)]
    assert 4 * sum(crossing) >= len(crossing) * W
    assert 3 * sum(8 * v >= W for v in crossing) >= len(crossing)
    print(f"collinearities: n={len(P)}, lines={len(lines)}, W(P)={sum(weights.values())}, "
          f"samples={len(samples)}, rows charged={deleted}")


class Basis:
    """Integer elimination, dividing by the gcd after every pivot."""
    def __init__(self):
        self.rows = {}

    def new(self, row, insert=False):
        row = list(row)
        for i in range(len(row)):
            if row[i] == 0:
                continue
            if i not in self.rows:
                if insert:
                    self.rows[i] = row
                return True
            b = self.rows[i]
            row = [b[i] * r - row[i] * s for r, s in zip(row, b)]
            divisor = gcd(*row)
            if divisor > 1:
                row = [r // divisor for r in row]
        return False


def tangent(P, triple, full):
    x, y, z = triple
    # Full = gradient of half the difference of squared distances.
    # Without x, use its negative as the target row.
    r = [0] * (2 * len(P))
    if full:
        r[2*x:2*x+2] = sub(P[z], P[y])
        r[2*y:2*y+2] = sub(P[y], P[x])
        r[2*z:2*z+2] = sub(P[x], P[z])
    else:
        r[2*y:2*y+2] = sub(P[x], P[y])
        r[2*z:2*z+2] = sub(P[z], P[x])
    return r


def anchors(n, T):
    basis = Basis()
    for i in sorted(T):
        for j in (2*i, 2*i+1):
            row = [0] * (2*n)
            row[j] = 1
            assert basis.new(row, True)
    return basis


def propagate(P, C, targets, T, minimum):
    known = set(T)
    history = [set(known)]
    while len(known) < len(P):
        span = anchors(len(P), known)
        for x, y, z in C:
            if x in T and y < z:
                span.new(targets[x, y, z], True)
        missed = Counter()
        passes = Counter()
        for x, y, z in C:
            if y > z:
                continue  # Reversal negates the row and exchanges first targets.
            if span.new(targets[x, y, z]):
                missed[x] += 2
                assert y not in known or z not in known
            else:
                passes[x, y] += 1
                passes[x, z] += 1
        eligible = Counter(x for (x, _), d in passes.items() if d == 2)
        additions = {x for x, h in eligible.items() if 2 * h >= minimum} - known
        for x in set(range(len(P))) - known - additions:
            assert minimum <= 2 * missed[x] <= 8 * (len(P) - len(known))
        if not additions:
            break
        known |= additions
        history.append(set(known))
    return history


def residual(P, triple):
    x, y, z = triple
    a, b = sub(P[x], P[y]), sub(P[x], P[z])
    return dot(a, a) - dot(b, b)


def validate(P, C, T):
    B = anchors(len(P), T)
    kept = []
    for f in C:
        if B.new(tangent(P, f, True), True):
            kept.append(f)
            if len(B.rows) == 2 * len(P):
                break
    assert len(kept) == 2 * (len(P) - len(T))
    U = [(x + i % 5, y - i % 3) for i, (x, y) in enumerate(P)]
    V = [(x - i % 2, y + i % 7) for i, (x, y) in enumerate(P)]
    double_midpoint = [(x + u, y + v) for (x, y), (u, v) in zip(U, V)]
    delta = [d for a, b in zip(U, V) for d in sub(a, b)]
    for f in kept:
        assert residual(P, f) == 0
        assert residual(U, f) - residual(V, f) == sum(
            a*b for a, b in zip(tangent(double_midpoint, f, True), delta))
    return len(kept)


def check_grid():
    P = list(product(range(6), repeat=2))
    C, minimum = comparisons(P)
    collinearities(P, C)
    targets = {f: tangent(P, f, False) for f in C}
    # Nested prefixes in a fixed collection of random permutations.
    rng = Random(20261228)
    histogram = Counter()
    best = None
    for _ in range(10):
        perm = rng.sample(range(len(P)), len(P))
        prev = [set()]
        for k in range(2, 13):
            T = set(perm[:k])
            hist = propagate(P, C, targets, T, minimum)
            for i, K in enumerate(prev):
                assert K <= hist[min(i, len(hist)-1)]
            prev = hist
            if len(hist[-1]) == len(P):
                histogram[k] += 1
                candidate = (len(hist), -k, sorted(T), [len(K) for K in hist])
                if best is None or candidate > best:
                    best = candidate
                break
    assert sum(histogram.values()) == 10 and best
    _, _, T, counts = best
    certificate = validate(P, C, T)
    print(f"grid: ordered rows={len(C)}, minimum eligible={minimum}, "
          f"first successful prefix counts={dict(sorted(histogram.items()))}")
    print(f"anchor indices={T}, known counts={counts}, "
          f"certificate rows={certificate}, midpoint identities pass")

    sample = set(rng.sample(range(len(P)), 10))
    for erased in sorted(sample):
        remaining = sample - {erased}
        assert len(propagate(P, C, targets, remaining, minimum)[-1]) == len(P)
        deleted = set()
        surviving = []
        for f in C:
            x = f[0]
            if x not in remaining and x not in deleted:
                deleted.add(x)
            else:
                surviving.append(f)
        assert minimum // 4 == 1 and len(deleted) == len(P) - len(remaining)
        validate(P, surviving, remaining)
    print("erasures: all ten single anchor losses, one ordered row removed per "
          "unanchored site, certificates pass")


if __name__ == "__main__":
    check_groups()
    check_grid()
