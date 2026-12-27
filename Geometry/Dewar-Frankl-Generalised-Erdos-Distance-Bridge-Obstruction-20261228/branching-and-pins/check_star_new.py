"""Finite diagnostics for star-new.md. Python 3.10+, standard library only.

The fixture checks relations between finite counts and selected exponents.
None of the uniform drawing, incidence or arithmetic hypotheses is tested.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import prod

if not __debug__:
    raise SystemExit("Enable assertions when running these checks.")

P = tuple(product(range(3), range(3)))
V = tuple(range(len(P)))


def dist(a, b):
    return sum((x-y)**2 for x, y in zip(P[a], P[b]))


def arm(a, b, choice):
    return dist(a, b), (choice*a + b) % 2


def allowed(a, b, choice):
    return a != b and (a + b + choice) % 4 != 0


def center_record(p):
    return tuple(dist(a, b) for a, b in combinations(p, 2))


def compute(w, slots):
    family = defaultdict(list)
    by_length = defaultdict(set)
    terminals = set(slots)
    s = set(V[:-2])
    for p in permutations(V, w):
        if not all(p[j] in s for j in terminals):
            continue
        rec = center_record(p)
        family[rec].append(p)
        x, y, z = (p[j] for j in slots)
        for a, b, c in permutations(set(V)-set(p), 3):
            by_length[dist(x, a)].add((rec, dist(y, b), dist(z, c)))
    y_r = {r: len(words) for r, words in by_length.items()}
    cutoff = sorted(y_r.values())[len(y_r)//2-1]
    low = {r for r, num in y_r.items() if num <= cutoff}
    assert 0 < len(low) < len(y_r)

    mixed = Counter()
    total_mass = 0
    for choice, weight in [(0, F(2, 5)), (1, F(3, 5))]:
        arms = {x: [a for a in V if allowed(x, a, choice)] for x in V}
        first = {x: [a for a in arms[x] if dist(x, a) in low] for x in V}
        good = Counter(dist(x, a) for x in s for a in arms[x] if dist(x, a) not in low)
        for r, m in good.items():
            mixed[r] += weight*m
        total_mass += weight*sum(good.values())
        # Count all labeled words directly. Only the central drawing is
        # required to be injective in the relaxed product upper bound.
        relaxed, actual, n_r = Counter(), Counter(), Counter()
        for rec, placements in family.items():
            for p in placements:
                x, y, z = (p[j] for j in slots)
                for a, b, c in product(first[x], arms[y], arms[z]):
                    record = rec, arm(x, a, choice), arm(y, b, choice), arm(z, c, choice)
                    relaxed[record] += 1
                    if len(set(p+(a, b, c))) == w+3:
                        actual[record] += 1
                        n_r[dist(x, a)] += 1
        coll = sum(num**2 for num in relaxed.values())
        actual_coll = sum(num**2 for num in actual.values())
        assert actual_coll < coll
        assert sum(F(n*n, 8*y_r[r]) for r, n in n_r.items()) <= actual_coll

        def paired(edge_sets):
            return {(x, y): sum(arm(x, a, choice) == arm(y, b, choice)
                                for a, b in product(edge_sets[x], edge_sets[y]))
                    for x, y in product(s, repeat=2)}

        counts = paired(first), paired(arms), paired(arms)
        pairs = [tuple((p[j], q[j]) for j in slots)
                 for placements in family.values() for p, q in product(placements, repeat=2)]
        assert coll == sum(prod(counts[i][z] for i, z in enumerate(triple)) for triple in pairs)
        # Marginal domination and Holder work even with coincident slots.
        cubics = []
        for i, matrix in enumerate(counts):
            marginal = Counter(triple[i] for triple in pairs)
            cap = max(Counter(p[slots[i]] for p in placements).most_common(1)[0][1]
                      for placements in family.values())
            assert max(marginal.values()) <= cap*len(s)**(len(terminals)-1)*len(V)**(w-len(terminals))
            cubics.append(sum(matrix[triple[i]]**3 for triple in pairs))
        assert coll**3 <= prod(cubics)
        print("w", w, "slots", slots, "choice", choice, "relaxed", coll, "injective", actual_coll)
    support = {r for r in y_r if r not in low}
    assert total_mass == sum(mixed.values()) and set(mixed) <= support
    assert total_mass**2 <= len(support)*sum(v*v for v in mixed.values())
    assert cutoff*len(support) < sum(y_r.values())


def exponents():
    # All nonincreasing nonzero degree sequences on a six-by-six product
    # admit the rank lower bound with constant 1/3.
    from itertools import combinations_with_replacement
    cases = 0
    for seq in combinations_with_replacement(range(7), 6):
        mass = sum(seq)
        if mass:
            assert max(d**3*j*j for j, d in enumerate(reversed(seq), 1)) * 27*len(seq) >= mass**3
            cases += 1
    assert 8*116 - 500 - 450 == -22
    assert 2*1160 - 10000//4 == -180
    assert F(12, 100) + F(10000, 10**8) < F(18, 130)
    assert (3*F(4, 10) - 3*F(21, 100) - 3*F(4, 100))/6 == F(75, 1000)
    print("rank sequences", cases, "parameter checks PASS")


if __name__ == "__main__":
    for w, slots in ((1, (0, 0, 0)), (3, (0, 0, 0)), (3, (0, 0, 1)), (3, (0, 1, 2))):
        compute(w, slots)
    exponents()
    print("PASS")
