"""Exact order and averaging checks for all-powers.md. Python 3.10+, no packages."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def span(s):
    return max(0, *s)-min(0, *s)


def order_overlap():
    # The comparison planes of TL (9), homogenized in r. Coordinate
    # planes make every cone pointed. The two extra planes make the
    # equal-profile subspace a union of faces. On each cone both spans
    # and the slack are linear. A sum of absolute errors is convex, so
    # checking the extreme rays suffices, including those with r = 0.
    tl = run_path(str(Path(__file__).with_name("check_three_labels.py")))
    primitive, det, lhs2 = tl["primitive"], tl["det"], tl["twice_lhs"]
    basis = [tuple(int(i == j) for i in range(5)) for j in range(5)]
    planes = set(basis)
    for group in zip(*(tl["pieces"](*v) for v in basis)):
        for x, y in combinations(zip(*group), 2):
            planes.add(primitive([a-b for a, b in zip(x, y)]))
    planes.update(((1, 0, -1, 0, 0), (0, 1, 0, -1, 0)))
    rays = set()
    for rows in combinations(sorted(planes), 4):
        z = primitive([(-1)**i*det(tuple(row[:i]+row[i+1:] for row in rows))
                       for i in range(5)])
        if not any(z):
            continue
        assert all(sum(x*y for x, y in zip(row, z)) == 0 for row in rows)
        for sign in (-1, 1):
            if sign*z[-1] >= 0:
                rays.add(tuple(sign*x for x in z))

    for charge in (2, 1):
        used = 0
        ratios = []
        for z in rays:
            y, w, r = z[:2], z[2:4], z[4]
            if charge == 1 and y != w:
                continue
            used += 1
            error = abs(span(y)-r)+abs(span(w)-r)
            slack2 = 2*charge*r-lhs2(z)
            assert error <= slack2
            if slack2:
                ratios.append(F(2*error, slack2))
        assert max(ratios) == 2
        print("span charge", charge, "planes", len(planes), "rays", used,
              "maximum error/slack", max(ratios))

    # Ordered first-side valuations. Use the higher arm as input so
    # side one expands. A positive minimum precludes a zero profile.
    alphabet = ((0, 0), (0, 2), (2, 0), (-3, 1), (1, -3), (1, 1),
                (2, 2), (-1, -1), (10**20, 1), (1, -10**20))
    counts = Counter()
    for x, y in product((1, 2, 4, 10**20), repeat=2):
        orders = (0, x, x+y)
        for states in product(alphabet, repeat=3):
            overlap = min(max(0, *s) for s in states)
            slack2 = 0
            for i, j in combinations(range(3), 2):
                lo, hi = states[i], states[j]
                charge = len({lo, hi, (0, 0)})-1
                r = orders[j]-orders[i]
                diff = 2*charge*r-lhs2((*hi, *lo, r))
                assert diff >= 0
                slack2 += diff
            assert overlap <= slack2
            counts["triples"] += 1
            counts["positive overlap"] += overlap > 0
    print("ordered triples", dict(counts))


def scalar_case(u, positions, weights, unlisted, counts):
    # Each distinct position represents one order, with all repeats
    # encoded by its mass. All expectations below are scaled by n^2.
    n = sum(weights)
    q = weights[unlisted] if unlisted >= 0 else 0
    h = n-q
    v = [max(0, u+abs(x)) for x in positions]
    e = [max(0, abs(x)-u) for x in positions]
    V = n*sum(a*b for a, b in zip(v, weights))
    E = n*sum(a*b for a, b in zip(e, weights))
    m = g = j = b = c = ll = mixed = 0
    for i, x in enumerate(positions):
        if i != unlisted:
            b += 2*weights[i]**2*e[i]
        for l in range(i):
            y = positions[l]
            r = abs(x-y)
            gain = min(r, u+max(x, y), u-min(x, y))
            assert gain <= min(v[i], v[l])
            assert r-gain >= max(e[i], e[l])
            mass = 2*weights[i]*weights[l]
            m += mass*r
            g += mass*gain
            c += mass*(2*(r-gain)-e[i]-e[l])
            if unlisted in (i, l):
                mixed += mass*(r-gain)
            else:
                j += mass*r
                ll += mass*(r-gain)
    s2 = 2*V-4*g+3*j
    assert min(s2, b, c) >= 0
    if 5*q >= 2*n:
        assert j <= 9*s2
    else:
        assert V <= 16*s2
    assert j <= 11*s2
    assert 2*ll <= 6*s2
    assert 2*h*sum(w*a for i, (w, a) in enumerate(zip(weights, e))
                   if i != unlisted) <= b+6*s2
    # Square positive parts only. This keeps the root bounds exact.
    assert max(0, mixed-c)**2 <= 2*E*(b+6*s2)
    assert max(0, 2*(m-g)+j-17*s2-2*c)**2 <= 8*E*(b+6*s2)
    if not (s2 or b or c):
        assert not j and m == g
        counts["zero total error"] += 1
    counts["distributions"] += 1
    counts["unlisted mass at least 2/5"] += 5*q >= 2*n
    counts["negative mean gain"] += g < 0


def scalar_endgame():
    # In the small-q branch the coefficient of U is
    # 1/2 - 51q/20 + 7q^2/2. Verify its minimum exactly.
    assert F(1, 2)-F(51, 20)**2/14 > F(1, 32)
    counts = Counter()
    big = 10**20
    for size in range(1, 6):
        for positions in combinations((-big, -3, -1, 0, 1, 3, big), size):
            for u in (-big, -3, -1, 0, 1, 3, big):
                for weights in ((1,)*size, tuple(range(1, size+1)),
                                (big,)+(1,)*(size-1), (1,)*(size-1)+(big,)):
                    for unlisted in range(-1, size):
                        scalar_case(u, positions, weights, unlisted, counts)
    # Also exercise many orders with a single very small gap after
    # rescaling. The estimates have no positive minimum-gap parameter.
    positions = (-big, *range(-50, 51), big)
    for u, unlisted in product((-big, -1, 0, 2, big), (-1, 0, 51)):
        scalar_case(u, positions, (big,)+(1,)*102, unlisted, counts)
    assert all(counts.values())
    print("scalar endgame", dict(counts), "largest support", len(positions))


if __name__ == "__main__":
    order_overlap()
    scalar_endgame()
