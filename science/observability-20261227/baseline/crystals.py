"""Exact check for two-species periodic chains. Run with python3 crystals.py.

At equal cell length n, identify words up to rotation and reflection, keeping
the species labels fixed. Sites have equal spacing, positive masses m0, m1
and positive springs k00, k01=k10, k11 between nearest neighbors only.

For squared frequency t, the state is displacement and tension in the
incoming spring. The transfer across mass m and outgoing spring k is
    M = [[k - mt, 1], [-kmt, k]] / k.
Its determinant is 1. The trace D(t) of the cell product equals 2 cos(theta)
on a Bloch mode of phase theta. Equality of all branches (with multiplicity)
for all phases implies equal D: at theta=pi/2 the n roots determine the
degree-n polynomial up to scale, and D(0)=2.

The exhaustive part uses ONE exact parameter choice to rule out universal
identities by unequal traces. Every surviving pair then has a separate
proof for ALL masses and springs. Each is AABABB versus BBABAA, up to
symmetry. Both blocks begin with the same species, so each block has a
fixed transfer matrix, including its outgoing spring. For 2x2 unimodular
X,Y, tr(X^2 Y X Y^2) = tr(Y^2 X Y X^2) by replacing X^2 by tr(X)X-I,
and likewise for Y, then using cyclicity. This proves identical bands.
Matched cyclic pair counts imply identical ideal kinematic Bragg strengths
for any two fixed scattering weights by expansion of the squared amplitude.

The pattern check concerns counts of specified species at chosen offsets,
summed over starts AND both directions. It does not model a specific lab
instrument. The minimum cell length concerns identities for all parameter
choices, not accidental coincidences at particular masses or stiffnesses.

The final check changes the model by adding uniform second-neighbor springs.
One example breaks all six identities. Any identity valid for every positive
second-neighbor stiffness would persist at zero by continuity of the Bloch
eigenvalues. Thus none hold universally in this extended model through n=18.
"""
from fractions import Fraction
from itertools import combinations, product


def canonical(word):
    return min(w[i:] + w[:i] for w in (word, word[::-1]) for i in range(len(w)))


def trace(word):
    """Scale each transfer by k to keep the entire matrix product integral."""
    a, b, c, d, den = 1, 0, 0, 1, 1
    for left, right in zip(word, word[1:] + word[0]):
        m = (12, 43)[int(left)]  # t = 1
        k = (5, 7, 13)[int(left) + int(right)]
        a, b, c, d = ((k - m)*a + c, (k - m)*b + d,
                      k*(c - m*a), k*(d - m*b))
        den *= k
    return Fraction(a + d, den)


def scan(n):
    groups = {}
    for letters in product("01", repeat=n):
        word = "".join(letters)
        if word == canonical(word):
            groups.setdefault(trace(word), []).append(word)
    counts = sum(map(len, groups.values()))
    pairs = {p for group in groups.values() for p in combinations(group, 2)}
    return counts, pairs


def twins(a, b):
    return a+a+b+a+b+b, b+b+a+b+a+a


def pair_counts(word):
    n = len(word)
    return tuple(sum(word[i] == word[(i+j) % n] == '1' for i in range(n))
                 for j in range(n))


def count(word, offsets, labels, directions=(-1, 1)):
    return sum(all(word[(i + sign*j) % len(word)] == c
                   for j, c in zip(offsets, labels))
               for i in range(len(word)) for sign in directions)


def check(condition, what):
    if not condition:
        raise AssertionError(what)


def determinant(matrix):
    """Gaussian elimination with exact rational arithmetic and row swaps."""
    rows = [list(map(Fraction, row)) for row in matrix]
    result = 1
    for i in range(len(rows)):
        pivot = next((j for j in range(i, len(rows)) if rows[j][i]), None)
        if pivot is None:
            return 0
        if pivot != i:
            rows[i], rows[pivot] = rows[pivot], rows[i]
            result *= -1
        result *= rows[i][i]
        for row in rows[i+1:]:
            if row[i]:
                factor = row[i] / rows[i][i]
                for j in range(i, len(rows)):
                    row[j] -= factor * rows[i][j]
    return result


def periodic_determinant(word, second):
    """det(K - t M) at Bloch phase zero, t=1, masses 1,2 and k=1,2,3."""
    n = len(word)
    matrix = [[0]*n for _ in range(n)]
    for i, label in enumerate(word):
        matrix[i][i] -= (1, 2)[int(label)]
        nearest = (1, 2, 3)[int(label) + int(word[(i+1) % n])]
        # Each forward bond contributes k (e_i - e_j)(e_i - e_j)^T once.
        for step, k in ((1, nearest), (2, second)):
            j = (i + step) % n
            matrix[i][i] += k
            matrix[j][j] += k
            matrix[i][j] -= k
            matrix[j][i] -= k
    return determinant(matrix)


def test_second_neighbors(blocks):
    # Both words have the same composition, hence the same det(M). Different
    # determinants at any one t prove that the frequency multisets differ.
    print("With unit second-neighbor springs, det(K - M) at phase zero:")
    for a, b in blocks:
        x, y = twins(a, b)
        check(sorted(x) == sorted(y), (x, y))
        check(periodic_determinant(x, 0) == periodic_determinant(y, 0),
              ("nearest-neighbor control", x, y))
        r, s = periodic_determinant(x, 1), periodic_determinant(y, 1)
        check(r != s, ("second-neighbor test", x, y))
        print(f"A={a:>3} B={b:>5}   {r} versus {s}")


def main():
    total = 0
    for n in range(1, 18):
        size, pairs = scan(n)
        check(not pairs, (n, pairs))
        total += size
    check(total == 9211, total)
    print(f"Lengths 1 through 17: {total} classes, no equal traces within a length.")
    size, pairs = scan(18)
    check((size, len(pairs)) == (7685, 6), (size, pairs))
    print(f"Length 18: {size} classes, {len(pairs)} pairs.")
    blocks = [('0', '01101'), ('1', '10010'), ('01', '0011'),
              ('001', '010'), ('001', '011'), ('101', '110')]
    for a, b in blocks:
        x, y = twins(a, b)
        check(a[0] == b[0] and len(x) == len(y) == 18, (a, b))
        pairs.remove(tuple(sorted((canonical(x), canonical(y)))))
        check(pair_counts(x) == pair_counts(y), (x, y))
        r, s = (count(w, (0, 3, 8, 12), "0111") for w in (x, y))
        check(r != s, (x, y, r, s))
        print(f"A={a:>3} B={b:>5}   {x}  {y}   four-site counts {r}, {s}")
    check(not pairs, pairs)

    x, y = twins("0", "01101")
    check(canonical(x) != canonical(y.translate(str.maketrans("01", "10"))),
          "label exchange")
    check([count(w, (0, 4, 8), "111", (1,)) for w in (x, y)] == [1, 0],
          "first pair, evenly spaced triples")
    print("First pair, forward 111 triples at offsets 0,4,8: 1 versus 0.")

    # Translation lets the first offset be zero. Coincident offsets reduce
    # to fewer sites or an impossible pattern, so take distinct offsets.
    x, y = twins("001", "011")
    for k in range(1, 4):
        for tail in combinations(range(1, 18), k - 1):
            offsets = (0,) + tail
            for labels in product("01", repeat=k):
                check(count(x, offsets, labels) == count(y, offsets, labels),
                      (offsets, labels))
    print("A=001, B=011 agree on every reflection-summed count up to 3 sites.")
    print("One reflection-summed 0111 count at 0,3,8,12 separates all six pairs.")
    test_second_neighbors(blocks)


if __name__ == "__main__":
    main()
