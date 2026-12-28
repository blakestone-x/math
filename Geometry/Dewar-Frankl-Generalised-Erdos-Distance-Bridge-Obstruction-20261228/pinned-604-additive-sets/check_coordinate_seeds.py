"""Exact diagnostics for coordinate-seeds.md. Python 3.10+, standard library."""

from collections import Counter, defaultdict
from itertools import product

from check_random_pins import add_to_basis, comparisons, equation, kernel, lift


def normal(q):
    return (-2 * q[0], -2 * q[1], 1)


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def sub(a, b, h=1):
    return tuple(x - h * y for x, y in zip(a, b))


def solve(test):
    """Rows u encode (-2 q_1, -2 q_2, 1) dot u = 0."""
    basis = {}
    for a, b, c in test:
        add_to_basis({0: -2 * a, 1: -2 * b, 2: c}, basis)
        if 2 in basis:
            return None
    assert set(basis) == {0, 1}
    x, y, h = next(kernel(basis, 3))
    assert h == 1
    return x, y


def lifted(n, rows, seeds):
    """Sampled comparisons after substituting Y_s = h W_s."""
    unknown = sorted(set(range(n)) - seeds.keys())
    pos = {y: 3 * j for j, y in enumerate(unknown)}
    last = 3 * len(unknown)
    basis, cert = {}, set()
    for x, y, z in rows:
        if x not in seeds:
            continue
        r = defaultdict(int)
        for t, sign in ((y, 1), (z, -1)):
            a = normal(seeds[x])
            if t in seeds:
                r[last] += sign * dot(a, lift(seeds[t]))
            else:
                for j, c in enumerate(a):
                    r[pos[t] + j] = c * sign
        if add_to_basis(r, basis):
            cert.add((x, y, z))
    assert last not in basis and len(cert) <= last
    vectors = []
    for v in kernel(basis, last + 1):
        vectors.append([tuple(h * v[-1] for h in lift(seeds[t]))
                        if t in seeds else tuple(v[pos[t]:pos[t] + 3])
                        for t in range(n)])
    return vectors, cert


def tests(rows, seeds, known, full):
    # The local affine equations at y give (4) by elementary duality.
    local = defaultdict(dict)
    for x, y, z in rows:
        if x in seeds and y not in known and z in known:
            a = normal(seeds[x])
            row = dict(enumerate(a))
            row[3] = -dot(a, lift(known[z]))
            add_to_basis(row, local[y])
    options = {}
    for _, y, z in rows:
        if (y, z) in options:
            continue
        choices = {'full': full[y, z]}
        if y in known and z in known:
            choices['known'] = [sub(lift(known[y]), lift(known[z]))]
        elif y in known or z in known:
            u, w = (z, y) if y in known else (y, z)
            assert 3 not in local[u]
            choices['cross'] = [sub(v[:3], lift(known[w]), v[3])
                                for v in kernel(local[u], 4)]
        options[y, z] = options[z, y] = choices
    return options


def independent(rows):
    basis, out = {}, []
    for row in rows:
        if add_to_basis(dict(enumerate(row)), basis):
            out.append(row)
            if len(out) == 3:
                break
    return out


def decode(n, rows, seeds, count):
    vectors, cert = lifted(n, rows, seeds)
    full, pairs = {}, defaultdict(list)
    for x, y, z in rows:
        if (y, z) not in full:
            full[y, z] = full[z, y] = independent(sub(v[y], v[z]) for v in vectors)
        pairs[x, y].append(z)
    known, steps, used = dict(seeds), [], Counter()
    for _ in range(count):
        options = tests(rows, seeds, known, full)
        steps.append((set(range(n)) - known.keys(), options))
        new = {}
        for (x, y), ends in pairs.items():
            if x in known or x in new or len(ends) < 2:
                continue
            z, w = ends
            for (first, a), (second, b) in product(
                    options[y, z].items(), options[y, w].items()):
                answer = solve(a + b)
                if answer is not None:
                    new[x] = answer
                    used.update([first, second])
                    cert.update([(x, y, z), (x, y, w)])
                    break
        known.update(new)
    steps.append((set(range(n)) - known.keys(), None))
    return known, steps, cert, used


def motions(points, cert, sample):
    basis = {}
    for x in sample:
        for j in range(2):
            add_to_basis({2 * x + j: 1}, basis)
    for x, y, z in sorted(cert):
        row = {}
        for j in range(2):
            a, b, c = (points[t][j] for t in (x, y, z))
            row.update({2 * x + j: c - b, 2 * y + j: b - a, 2 * z + j: a - c})
        add_to_basis(row, basis)
    return 2 * len(points) - len(basis)


def audit(points, rows, sample, rounds, complete=False):
    n = len(points)
    seeds = {i: points[i] for i in sample}
    known, steps, cert, used = decode(n, rows, seeds, rounds)
    assert all(p == points[i] for i, p in known.items())
    assert len(cert) <= 5 * (n - len(seeds))
    if complete:
        assert len(known) == n and len(used) == 3
        assert motions(points, cert, seeds) == 0
        print("sites", n, "seeds", sample, "unknown", [len(f) for f, _ in steps])
        print("tests", sorted(used.items()), "certificate", len(cert),
              "fixed-seed nullity", 0)
        return
    eligible = Counter(x for x, _, _ in rows)
    assert len(eligible) == n   # cyclic neighbors, every first target eligible
    out = []
    for i, (f, options) in enumerate(steps[:-1]):
        misses = {(x, y, z) for x, y, z in rows
                  if all(any(dot(normal(points[x]), u) for u in test)
                         for test in options[y, z].values())}
        counts = Counter(x for x, _, _ in misses)
        assert all(y in f or z in f for x, y, z in misses)
        assert all(v <= 4 * len(f) for v in counts.values())
        for x in steps[i + 1][0]:
            assert counts[x] >= eligible[x] // 2
        out.append((f, misses))
    return out


def reverse(points, rows, sample, rounds, threshold):
    base = audit(points, rows, sample, rounds)
    deleted = {x: audit(points, rows, set(sample) - {x}, rounds) for x in sample}
    total = Counter()
    for i, (f, misses) in enumerate(base):
        old, cost = {}, Counter()
        for x in sample:
            fx, mx = deleted[x][i]
            assert f <= fx and misses <= mx
            if len(fx) > 2 * len(f):
                total['large'] += 1
                continue
            old[x] = fx
            cost.update(fx - f)
        g = f | {z for z, d in cost.items() if d > threshold}
        assert threshold * len(g - f) <= sum(cost.values())
        cross = defaultdict(list)
        for x, fx in old.items():
            other = {}
            for p, y, z in rows:
                if p in sample and p != x and y in g and z in g:
                    add_to_basis(equation(points[p], y, z), other)
            for p, y, z in deleted[x][i][1]:
                if p != x:
                    continue
                if (fx - f) & {y, z}:
                    total['lost'] += 1
                elif y in g and z in g:
                    assert add_to_basis(equation(points[p], y, z), dict(other))
                    total['private'] += 1
                else:
                    if y not in f:
                        y, z = z, y
                    assert y in f and z not in g | fx
                    cross[y].append((p, z))
                    total['cross'] += 1
        for choices in cross.values():
            span, selected = {}, []
            for x, z in choices:
                if add_to_basis(dict(enumerate(normal(points[x]))), span):
                    selected.append((x, z))
            assert len(selected) <= 3
            for x, z in choices:
                usable = {}
                for p, w in selected:
                    if p != x and w not in old[x]:
                        add_to_basis(dict(enumerate(normal(points[p]))), usable)
                assert add_to_basis(dict(enumerate(normal(points[x]))), usable)
                assert any(x == p or w in old[x] for p, w in selected)
            assert len(choices) <= 4 * len(selected) * (1 + threshold)
    print("deletions", len(sample), "rounds", rounds, "threshold", threshold,
          "counts", sorted(total.items()))
    return total


def grid(side):
    return [(3 * i - 4 * j + 7, 4 * i + 3 * j - 2)
            for i, j in product(range(side), repeat=2)]


if __name__ == "__main__":
    sites = grid(6)
    audit(sites, comparisons(sites), [19, 20, 25, 2, 3], 4, complete=True)
    result = reverse(sites, comparisons(sites), [19, 20, 25, 2, 3], 4, 1)
    assert result['private'] and result['cross'] and result['lost']
