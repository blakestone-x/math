"""The local obstruction in forced-34.md. Python 3.10+, no packages."""
from collections import Counter
from itertools import combinations, permutations

universe = frozenset(range(1, 17))
base = frozenset(range(1, 8))
core = frozenset((8, 9))
points = universe - base - core


def line(index):
    # The seven lines of the binary projective plane.
    return frozenset(z for z in points if ((z - 9) & index).bit_count() % 2 == 0)


def extensions(p, star, q):
    """List all possible neighborhoods of q, given the neighborhood of p."""
    assert q in star
    center, = p & q
    indices = sorted(q - p)
    extra = universe - p - q
    assert len(indices) == 6 and len(extra) == 3
    # A missing pair in p cannot contain the label of a row missing w.
    forbidden = {w: frozenset(next(iter(r & p)) for r in star if w not in r)
                 for w in indices}
    for new_core in combinations(p - q, 2):
        active = p - q - set(new_core)
        pairs = tuple(frozenset(pair) for pair in combinations(active, 2))
        # Map each of the six labels to a different missing pair.
        for missing in permutations(pairs):
            if any(pair & forbidden[w] for w, pair in zip(indices, missing)):
                continue
            # Disjoint missing pairs have identical extra pairs.
            # The three complementary pairs of pairs give the three choices.
            key = [min(tuple(sorted(r)), tuple(sorted(active - r))) for r in missing]
            classes = sorted(set(key))
            assert len(classes) == 3
            for order in permutations(extra):
                unused = dict(zip(classes, order))
                rows = [(p - {center} - r) | {w} | (extra - {unused[k]})
                        for w, r, k in zip(indices, missing, key)]
                yield frozenset(rows + [p])


def accepts(p, star, r):
    """Necessary incidence conditions on any additional seven-set r."""
    if r == p:
        return True
    n = len(r & p)
    if n == 0:
        return False
    if n == 1:
        return r in star
    for q in star:
        size = len(r & q)
        if not size:
            return False
        if size == 1 and (n != 4 or r & q & p):
            return False
    return True


def compatible(p, left, q, right):
    return (all(accepts(p, left, r) for r in right)
            and all(accepts(q, right, r) for r in left))


def possible(p, left, q, right):
    # There are six other neighbors on either side. Each needs a star.
    choices = {}
    for v, star, other in ((p, left, q), (q, right, p)):
        for w in star - {other}:
            assert w not in choices
            choices[w] = [s for s in extensions(v, star, w)
                          if compatible(p, left, w, s) and compatible(q, right, w, s)]
    assert len(choices) == 12
    while True:
        size = sum(map(len, choices.values()))
        for v in sorted(choices):
            for w in sorted(choices, key=lambda i: len(choices[i])):
                if v == w:
                    continue
                choices[v] = [s for s in choices[v]
                              if any(compatible(v, s, w, t) for t in choices[w])]
                if not choices[v]:
                    return False
        if sum(map(len, choices.values())) == size:
            return True  # Inconclusive, never used to eliminate a case.


def main():
    original = frozenset(core | {i} | (points - line(i)) for i in base)
    assert len(original) == 7 and all(len(s) == 7 for s in original)
    assert all(len(r & s) == 4 for r, s in combinations(original, 2))
    assert sorted(Counter(z for r in original for z in r - base).values()) == [4]*7 + [7]*2
    q = next(s for s in original if 1 in s)
    stars = list(extensions(base, original, q))
    print("Distinct stars at the next center", len(set(stars)))
    assert len(stars) == len(set(stars)) == 36
    survivors = sum(possible(base, original, q, star) for star in stars)
    print("Surviving choices after testing twelve neighboring centers", survivors)
    if survivors:
        raise SystemExit("Inconclusive")


if __name__ == "__main__":
    main()
