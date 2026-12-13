#!/usr/bin/env python3
"""Independent full-difference census for the proposed eleven-pair theorem.

This implementation deliberately does not import or reproduce the candidate's
X/D feature split.  A support is represented by its complete set of nonzero
differences between signed support points.  Two distinct-shell supports have a
repeated signed cross-sum exactly when their difference signatures intersect.
Shell points are generated from nonnegative triples, permutations and signs,
rather than by scanning a signed coordinate box.
"""

from collections import defaultdict
from itertools import combinations, permutations, product
from math import isqrt

SHELLS = (32, 33, 441, 2466, 2467)


def neg(p):
    return tuple(-x for x in p)


def add(p, q):
    return tuple(x+y for x, y in zip(p, q))


def sub(p, q):
    return tuple(x-y for x, y in zip(p, q))


def axis(p):
    assert any(p)
    q = neg(p)
    return p if p > q else q


def shell_lines(t):
    points = set()
    r = isqrt(t)
    for a in range(r+1):
        for b in range(a, r+1):
            c2 = t-a*a-b*b
            if c2 < 0:
                break
            c = isqrt(c2)
            if c < b or c*c != c2:
                continue
            for base in set(permutations((a, b, c))):
                for signs in product((-1, 1), repeat=3):
                    p = tuple(s*x for s, x in zip(signs, base))
                    if any(p):
                        points.add(axis(p))
    return tuple(sorted(points))


VECTORS = {t: shell_lines(t) for t in SHELLS}


def signed_points(support):
    return tuple(sorted({p for q in support for p in (q, neg(q))}))


def difference_signature(support):
    """All unoriented nonzero differences of signed support points."""
    pts = signed_points(support)
    return frozenset(axis(sub(p, q)) for p, q in combinations(pts, 2))


def collide_sig(sa, sb):
    return not sa.isdisjoint(sb)


def collide_literal(a, b):
    """Definition-level repeated signed cross-sum test."""
    seen = set()
    for p in signed_points(a):
        for q in signed_points(b):
            s = add(p, q)
            if s in seen:
                return True
            seen.add(s)
    return False


def internal_fours(t):
    """Four-line supports with a collision, via equal signed differences."""
    pts = signed_points(VECTORS[t])
    buckets = defaultdict(list)
    for p, q in combinations(pts, 2):
        if axis(p) == axis(q):
            continue
        buckets[axis(sub(p, q))].append((p, q))
    out = set()
    for pairs in buckets.values():
        for left, right in combinations(pairs, 2):
            support = {axis(p) for p in left+right}
            if len(support) == 4:
                out.add(tuple(sorted(support)))
    return tuple(sorted(out))


def main():
    doubles = {t: tuple(combinations(VECTORS[t], 2)) for t in SHELLS}
    dsig = {t: tuple(difference_signature(a) for a in doubles[t])
            for t in SHELLS}
    dindex = {t: defaultdict(set) for t in SHELLS}
    for t in SHELLS:
        for i, sig in enumerate(dsig[t]):
            for key in sig:
                dindex[t][key].add(i)

    fours = {t: internal_fours(t) for t in SHELLS}
    fsig = {t: tuple(difference_signature(a) for a in fours[t])
            for t in SHELLS}
    findex = {t: defaultdict(set) for t in SHELLS}
    for t in SHELLS:
        for i, sig in enumerate(fsig[t]):
            for key in sig:
                findex[t][key].add(i)

    role_counts = defaultdict(int)
    masks = defaultdict(int)
    total = 0
    first = None
    literal_checks = 0

    for tf in SHELLS:
        rest = tuple(t for t in SHELLS if t != tf)
        for singles in combinations(rest, 2):
            td = tuple(t for t in rest if t not in singles)
            for attach_choice in product((0, 1), repeat=2):
                for q0 in VECTORS[singles[0]]:
                    for q1 in VECTORS[singles[1]]:
                        qs = (q0, q1)
                        qkeys = (axis(tuple(2*x for x in q0)),
                                 axis(tuple(2*x for x in q1)))
                        dom0 = dindex[td[0]].get(qkeys[attach_choice[0]], ())
                        dom1 = dindex[td[1]].get(qkeys[attach_choice[1]], ())
                        for i in dom0:
                            s0 = dsig[td[0]][i]
                            for j in dom1:
                                s1 = dsig[td[1]][j]
                                if not collide_sig(s0, s1):
                                    continue
                                c0 = set().union(*(findex[tf][x] for x in s0))
                                c1 = set().union(*(findex[tf][x] for x in s1))
                                ca = (set(findex[tf].get(qkeys[0], ())) |
                                      set(findex[tf].get(qkeys[1], ())))
                                for k in c0 & c1 & ca:
                                    sf = fsig[tf][k]
                                    if not collide_sig(sf, s0):
                                        continue
                                    if not collide_sig(sf, s1):
                                        continue
                                    A0, A1, AF = doubles[td[0]][i], doubles[td[1]][j], fours[tf][k]
                                    assert collide_literal(A0, A1)
                                    assert collide_literal(AF, A0)
                                    assert collide_literal(AF, A1)
                                    assert any(collide_literal(AF, (q,)) for q in qs)
                                    literal_checks += 4
                                    role = (tf, singles, td, attach_choice)
                                    mask = tuple(key in sf for key in qkeys)
                                    role_counts[role] += 1
                                    masks[(role, mask)] += 1
                                    total += 1
                                    if first is None:
                                        first = (tf, AF, singles, qs, td, A0, A1, attach_choice)

    print("shell line counts", {t: len(VECTORS[t]) for t in SHELLS})
    print("double counts", {t: len(doubles[t]) for t in SHELLS})
    print("internal four counts", {t: len(fours[t]) for t in SHELLS})
    print("role rows")
    for item in sorted(role_counts.items()):
        print(item)
    print("attachment masks")
    for item in sorted(masks.items()):
        print(item)
    print("total", total)
    print("literal collision assertions", literal_checks)
    print("first", first)


if __name__ == "__main__":
    main()
