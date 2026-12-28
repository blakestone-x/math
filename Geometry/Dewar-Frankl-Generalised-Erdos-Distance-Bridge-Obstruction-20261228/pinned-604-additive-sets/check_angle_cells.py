"""Exact cells in a degree-six example. Run with Python 3.10+."""

from collections import Counter, defaultdict
from fractions import Fraction as Q
from itertools import product

from check_sampled_rotations import (
    AUT, Eisenstein, POW, Z, conjugate, difference, emb, norm, times,
)


def lift(a, nu):
    return a, emb(a, nu), conjugate(emb(conjugate(a), nu))


def proportional(a, b, j):
    return times(a[0], b[j]) == times(a[j], b[0])


def experiment():
    # Use an explicitly marked subset for the cell computation. This
    # example tests the identities, not the small-rho hypothesis.
    sites = [(Eisenstein(i, j), Z, Z) for i, j in product(range(3), repeat=2)]
    sites += [(Eisenstein(i, 0), w, Z) for i, w in product(range(3), POW)]
    marked = sites[:-2]
    n = len(sites)
    assert len(set(sites)) == n and AUT[0] == (0, 1)
    arm_mass = Q(1, n*(n-1))
    marginal = [Counter() for _ in range(3)]
    inv_h = Q(0)
    total_circles = 0
    cells = {nu: Counter() for nu in AUT[1:]}
    probs = Counter()
    direct = Counter()
    max_line = Counter()
    degrees = Counter()
    first_only = 0
    outside = 0
    for x in sites:
        groups = defaultdict(list)
        for y in sites:
            if y != x:
                groups[norm(difference(y, x))].append(y)
        total_circles += len(groups)
        for g in groups.values():
            mass = arm_mass / len(g)
            for y, z in product(g, repeat=2):
                for count, a in zip(marginal, (x, y, z)):
                    count[a] += mass
                inv_h += mass / len(g)
                if x not in marked or y not in marked or z not in marked:
                    outside += mass
        if x not in marked:
            continue
        arms = {y: difference(y, x) for y in marked if y != x}
        hits = Counter()
        for nu in AUT[1:]:
            vec = {y: lift(a, nu) for y, a in arms.items()}
            for y, a in vec.items():
                line = {x}
                for z, b in vec.items():
                    first, third = (proportional(a, b, j) for j in (1, 2))
                    first_only += int(first and not third)
                    if first and third:
                        line.add(z)
                max_line[nu] = max(max_line[nu], len(line))
                g = groups[norm(a[0])]
                cell = line.intersection(g)
                assert y in cell
                cells[nu][len(cell)] += 1
                probs[nu] += arm_mass * Q(len(cell), len(g))
                for z in g:
                    if z in vec:
                        ok = proportional(a, vec[z], 1)
                        assert ok == (z in cell)
                        if ok:
                            direct[nu] += arm_mass / len(g)
                            hits[y, z] += 1
        for y in arms:
            g = groups[norm(arms[y])]
            for z in g:
                if z in arms:
                    k = 1 + hits[y, z]
                    assert 6 % k == 0
                    e = 6 // k
                    degrees[e] += arm_mass / len(g)
                    if e < 6:
                        assert Q(k-1, 5) >= Q(1, 2*e)
    assert all(len(c) == n and set(c.values()) == {Q(1, n)} for c in marginal)
    assert probs == direct and inv_h == total_circles * arm_mass
    assert first_only > 0
    assert outside + sum(degrees.values()) == 1
    assert sum(probs.values()) == sum(p*(6//e - 1) for e, p in degrees.items())
    print("sites", n, "marked", len(marked), "E(1/h)", inv_h, "outside mass", outside)
    print("collinearities excluded by third coordinate", first_only)
    for nu, hist in cells.items():
        assert sum(hist.values()) == len(marked)*(len(marked)-1)
        print("embedding", nu, "largest line", max_line[nu],
              "cell sizes and arm counts", sorted(hist.items()), "mass", probs[nu])
    for e in sorted(degrees):
        print("degree", e, "mass within marked set", degrees[e])


if __name__ == "__main__":
    experiment()
