#!/usr/bin/env python3
"""Optional exact regression for Section 7. No numerical angles are used."""
from collections import Counter
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("Use Python with assertions enabled.")


def canonical(F):
    return min(tuple(sorted((s * j + t) % 9 for j in F))
               for s in (-1, 1) for t in range(9))


def geometry(F):
    # Original cycle sites are 0..8; leaf at parent j is 9+j.
    order = []
    for i in range(9):
        order.append(i)
        j = (i - 4) % 9
        if j in F:
            order.append(9 + j)
    at = {v: i for i, v in enumerate(order)}
    assert len(order) == len(at) == 14
    N = {v: set() for v in order}
    for i in range(9):
        j = (i + 4) % 9
        N[i].add(j)
        N[j].add(i)
        if i in F:
            N[i].add(9 + i)
            N[9 + i].add(i)
    for j in F:
        assert (at[9 + j] - at[j]) % 14 == 7
    # Check both paths excluding the parent and coverage of all two-step chords.
    starts = set()
    for j in F:
        for direction in (-1, 1):
            path = [order[(at[9 + j] + direction * t) % 14] for t in range(7)]
            assert all(not N[v].intersection(path) for v in path)
            if direction == -1:
                path.reverse()
            starts.update(at[v] for v in path[:-2])
    assert starts == set(range(14))
    mate = []
    for i, v in enumerate(order):
        common = N[v] & N[order[(i + 1) % 14]]
        assert len(common) == 1
        mate.append(at[next(iter(common))])
    opposite = []
    for i, v in enumerate(order):
        gap = (mate[i] - mate[i-1]) % 14
        assert gap == len(N[v]) - 1
        arc = tuple((mate[i-1] + t) % 14 for t in range(gap))
        assert all(mate[k] == i for k in arc)
        opposite.append(arc)
    profile = "".join("L" if v >= 9 else ("P" if v in F else "O") for v in order)
    return profile, opposite


def check_words(opposite, a, b):
    tested = survivors = 0
    for bits in product(range(2), repeat=14):
        tested += 1
        # For a single side class use only the weak bound of two chord ranks.
        both = 0 in bits and 1 in bits
        angles = [(a, b)[k] for k in bits]
        values = [set(), set(), set()]
        for j, arc in enumerate(opposite):
            pair = bits[j-1] + bits[j] if both else 0
            B = sum(angles[k] for k in arc)
            values[pair].add(B)
            if len(values[pair]) > (1 if pair else 2):
                break
            if both and pair == 0 and b == 2*a and B:
                break
        else:
            survivors += 1
    assert tested == 16384 and survivors == 0
    return tested, survivors


def main():
    classes = Counter()
    total = 0
    for F in combinations(range(9), 5):
        total += 1
        if all(sum((i + t) % 9 in F for t in range(1, 5)) == 2 for i in F):
            geometry(F)
            classes[canonical(F)] += 1
    assert total == 126 and sum(classes.values()) == 27 and len(classes) == 3
    print("marked sets", total, "balanced", sum(classes.values()), "orbits", len(classes))
    for F, multiplicity in sorted(classes.items()):
        profile, opposite = geometry(F)
        print(F, multiplicity, profile,
              "b!=2a", check_words(opposite, 2, 3),
              "b=2a", check_words(opposite, 1, 2))


if __name__ == "__main__":
    main()
