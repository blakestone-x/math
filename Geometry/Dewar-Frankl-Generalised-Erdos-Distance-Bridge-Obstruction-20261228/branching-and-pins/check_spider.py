"""Exact finite diagnostics for the conditional spider transfer. Python 3.10+.

All orientations of the chosen small graphs are tested, with global repetitions
allowed and local triangle injectivity required. Matrix products on paired
positions are compared against direct enumeration by records. No asymptotic
bound, external geometric input or sieve is inferred from these checks.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import permutations, product
from math import prod

if not __debug__:
    raise SystemExit("Enable assertions for these diagnostics.")

P = tuple(product(range(3), repeat=2))[:-1]
V = range(len(P))
Z = tuple(product(V, repeat=2))


def distance(i, j):
    return sum((a - b)**2 for a, b in zip(P[i], P[j]))


# Asymmetric, irregular, loop-free directed relation. A reversed edge must
# carry its original color, not a label recomputed after reversing the edge.
U = {(i, j): (distance(i, j), i % 2) for i, j in Z
     if (j-i) % len(P) in ((1, 2, 3) if i % 2 == 0 else (1, 2))}
assert set(U) != {(j, i) for i, j in U}
assert len({u for u in U.values()}) > len({u[0] for u in U.values()})


def triangle(a, b, c):
    return distance(a, b), distance(b, c), distance(c, a)


# Build all local placements directly for the paired-matrix calculation.
# The central triangle has three ordered slots, and its three attachments
# can be assigned to any of them, including repeated slots.
by_local_word = defaultdict(list)
for tri in permutations(V, 3):
    by_local_word[triangle(*tri)].append(tri)
tri_pairs = tuple(tuple(zip(t, u)) for family in by_local_word.values()
                  for t, u in product(family, repeat=2))
tri_matrix = Counter((a, c) for a, _, c in tri_pairs)


@lru_cache(None)
def bridge_matrix(left, right, labels):
    matrix = Counter()
    for ((i, j), w), ((a, b), z) in product(U.items(), repeat=2):
        if (w == z if labels else w[0] == z[0]):
            x, y = (j, i) if left else (i, j)
            p, q = (b, a) if right else (a, b)
            matrix[(x, p), (y, q)] += 1
    return matrix


def apply(matrix, vec):
    out = Counter()
    for (src, dst), weight in matrix.items():
        out[src] += weight * vec[dst]
    return out


@lru_cache(None)
def branch(left, right, labels, insert):
    vec = Counter({z: 1 for z in Z})
    for i in reversed(range(len(left))):
        vec = apply(bridge_matrix(left[i], right[i], labels), vec)
        # A triangle with distinct terminals lies between bridges 1 and 2.
        if i == 1 and insert:
            vec = apply(tri_matrix, vec)
    return vec


def paired(shape, left, right, labels):
    arms, slots, insert = shape
    vecs, j = [], 0
    for i, length in enumerate(arms):
        vecs.append(branch(left[j:j+length], right[j:j+length],
                           labels, insert and i == 0))
        j += length
    if slots is None:
        return sum(prod(vec[z] for vec in vecs) for z in Z)
    return sum(prod(vec[tri[s]] for vec, s in zip(vecs, slots))
               for tri in tri_pairs)


def direct(shape, flips):
    # Build each single assignment with its list of positions and full word.
    # Repetitions in different local pieces are deliberately retained.
    arms, slots, insert = shape
    if slots is None:
        placements = [((x,), ()) for x in V]
        slots = (0,)*len(arms)
    else:
        placements = [(t, (triangle(*t),)) for t in permutations(V, 3)]
    step = 0
    for i, length in enumerate(arms):
        start = slots[i]
        for j in range(length):
            if insert and i == 0 and j == 1:
                expanded = []
                for pts, word in placements:
                    a = pts[start]
                    for b, c in permutations(V, 2):
                        if a != b and a != c:
                            expanded.append((pts+(b, c), word+(triangle(a, b, c),)))
                placements, start = expanded, -1
            expanded = []
            for pts, word in placements:
                a = pts[start]
                for b in V:
                    color = U.get((b, a) if flips[step] else (a, b))
                    if color is not None:
                        expanded.append((pts+(b,), word+(color,)))
            placements, start = expanded, -1
            step += 1
    assert step == len(flips)
    colored, injective = Counter(), Counter()
    for pts, word in placements:
        colored[word] += 1
        if len(set(pts)) == len(pts):
            injective[word] += 1
    plain, simple = Counter(), Counter()
    for word, count in colored.items():
        plain_word = tuple(t[0] if len(t) == 2 else t for t in word)
        plain[plain_word] += count
        simple[plain_word] += injective[word]
    return ((plain, simple), (colored, injective))


def dot(a, b):
    return sum(value*b.get(key, 0) for key, value in a.items())


def check_shape(name, shape):
    k = sum(shape[0])
    totals = Counter()
    for flips in product((0, 1), repeat=k):
        if flips[0]:
            continue
        opposite = tuple(1-x for x in flips)
        records = [direct(shape, f) for f in (flips, opposite)]
        for p, q in product((0, 1), repeat=2):
            f, g = (flips, opposite)[p], (flips, opposite)[q]
            if p == q:
                totals["drawings"] += records[p][1][0].total()
                totals["injective"] += records[p][1][1].total()
            for labels in (False, True):
                first, first_simple = records[p][labels]
                second, second_simple = records[q][labels]
                direct_count = dot(first, second)
                assert direct_count == paired(shape, f, g, labels)
                assert dot(first_simple, second_simple) <= direct_count
                key = ("same_" if p == q else "cross_") + ("color" if labels else "length")
                totals[key] += direct_count
                totals["checks"] += 1
    assert totals["checks"] == 4*2**k
    assert 0 < totals["injective"] <= totals["drawings"]
    if k >= 2:
        assert totals["injective"] < totals["drawings"]
    for prefix in ("same_", "cross_"):
        assert totals[prefix+"length"] >= totals[prefix+"color"]
    print(name, 2**k, *(totals[x] for x in (
        "drawings", "injective", "same_color", "same_length",
        "cross_color", "cross_length", "checks")))
    return totals


def check_parameters():
    p = F(39, 10)
    beta = (p-3)/(p-1)
    assert beta == F(9, 29)
    slope = beta/(2*(1-beta))
    assert slope == F(9, 40)
    rho_power = 1/slope
    assert rho_power == F(40, 9)
    assert 2 + rho_power == F(58, 9)
    # Write B=T^1160 and tau=T^(-5000k) rho^(40/9). The power of T
    # governing the upper bound on sigma/rho is strictly negative.
    eta_saving = F(60, 100)*F(3, 13)
    uniform_loss = F(2, 100)*(2+rho_power) + F(5000, 10**8)
    assert eta_saving > uniform_loss
    # Negative slope and intercept also certify the sign for all k>=1.
    assert F(1160, 2)/(1-beta) - 5000*slope < 0
    assert -1160*beta/(2*(1-beta)) < 0
    for k in range(1, 1001):
        b_power = (k-beta)/(2*(1-beta))
        assert b_power == F(29*k-9, 40)
        assert (k-beta)+2*beta*b_power == 2*b_power
        assert 1160*b_power - 5000*k*slope == -284*k-261
        G = 10**8*(k+1)
        assert F(2, 100)*F(58, 9) + F(5000*k, G) < uniform_loss
        assert G*F(1, 10**14*(k+1)) == F(1, 10**6)
    gain = F(15, 100) - F(202, 100)*F(5, 100)
    assert gain == F(49, 1000) > 0
    print("parameters k=1..1000", "beta", beta, "tau_power", slope,
          "uniform_eta_margin", eta_saving-uniform_loss, "gain", gain)


if __name__ == "__main__":
    print("shape orientations drawings injective same_color same_length cross_color cross_length checks")
    total = Counter()
    for k in range(1, 7):
        total.update(check_shape("path"+str(k), ((k,), None, False)))
    for lengths in product(range(1, 5), repeat=3):
        a, b, c = lengths
        if a <= b <= c and a+b+c <= 6:
            name = "star" + "".join(map(str, lengths))
            total.update(check_shape(name, (lengths, None, False)))
    for slots in ((0, 0, 0), (0, 0, 1), (0, 1, 0), (0, 1, 1), (0, 1, 2)):
        name = "triangle" + "".join(map(str, slots))
        total.update(check_shape(name, ((1, 1, 1), slots, False)))
    total.update(check_shape("path_triangle", ((3,), None, True)))
    total.update(check_shape("star_triangle", ((2, 1, 1), None, True)))
    print("total checks", total["checks"], "drawings", total["drawings"],
          "injective", total["injective"])
    check_parameters()
    print("PASS")
