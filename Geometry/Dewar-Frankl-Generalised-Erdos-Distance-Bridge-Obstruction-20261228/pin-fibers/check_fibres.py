"""Exact finite diagnostics for progression-fibres.md, standard Python 3.

Coordinates represent 1, sqrt(2), sqrt(3), sqrt(6) in this order. Integer
tuples and explicit denominators keep all comparisons exact. These tests
do not prove the asymptotic counting, sampling or sieve bounds.
"""
from collections import defaultdict
from itertools import product, permutations

if not __debug__:
    raise SystemExit("Run with assertions enabled.")

ZERO = (0, 0, 0, 0)
ONE = (1, 0, 0, 0)
ROOT = dict(zip((1, 2, 3, 6), (ONE, (0, 1, 0, 0),
                               (0, 0, 1, 0), (0, 0, 0, 1))))


def add(a, b):
    return tuple(x+y for x, y in zip(a, b))


def scale(k, a):
    return tuple(k*x for x in a)


def sub(a, b):
    return tuple(x-y for x, y in zip(a, b))


def mul(a, b):
    x, y, z, w = a
    u, v, r, s = b
    return (x*u+2*y*v+3*z*r+6*w*s, x*v+y*u+3*z*s+3*w*r,
            x*r+z*u+2*y*s+2*w*v, x*s+w*u+y*r+z*v)


def sq(a):
    return mul(a, a)


def box(m, rank):
    return [a+(0,)*(4-rank) for a in product(range(-m, m+1), repeat=rank)]


def correspondences():
    # Rank two, with both perpendicular and genuinely oblique directions.
    counts = []
    for c in (ZERO, ONE, ROOT[2]):
        A = add(ONE, sq(c))
        groups = defaultdict(list)
        for a, beta in product(box(3, 2), box(2, 2)):
            if a == ZERO or beta == ZERO:
                continue
            groups[add(sq(add(a, mul(c, beta))), sq(beta))].append((a, beta))
        count = 0
        for arms in groups.values():
            for (a, beta), (b, gamma) in permutations(arms, 2):
                if sq(beta) == sq(gamma) or sq(a) == sq(b):
                    continue
                s = sub(beta, gamma)
                num = add(sub(mul(A, sq(s)), scale(2, mul(c, mul(b, s)))),
                          sub(sq(b), sq(a)))
                den = scale(2, add(mul(A, s), mul(c, sub(a, b))))
                assert den != ZERO and mul(den, beta) == num
                # The quadratic in s has discriminant 4*disc.
                disc = add(sq(add(mul(A, beta), mul(c, a))), sub(sq(a), sq(b)))
                assert disc == sq(sub(mul(A, s), add(mul(A, beta), mul(c, b))))
                # Recover u numerically as z'/z with common denominator r.
                h, k = add(a, mul(c, beta)), add(b, mul(c, gamma))
                r = add(sq(h), sq(beta))
                x = add(mul(h, k), mul(beta, gamma))
                y = sub(mul(h, gamma), mul(k, beta))
                assert add(sq(x), sq(y)) == sq(r)
                assert mul(b, r) == sub(mul(sub(x, mul(c, y)), a), mul(mul(A, y), beta))
                assert mul(gamma, r) == add(mul(y, a), mul(add(x, mul(c, y)), beta))
                count += 1
        assert count
        counts.append(count)
    print("rank-two ordered comparisons, c = 0, 1, sqrt(2):", *counts)


# A rotation is (x + i b sqrt(k))/d. The four directions give distinct
# quadratic extensions of Q. Their conjugates use the opposite sign of b.
TURNS = [(x, sign*b, k, d) for x, b, k, d in
         ((3, 4, 1, 5), (1, 2, 2, 3), (1, 1, 3, 2), (5, 2, 6, 7))
         for sign in (1, -1)]


def turn(a, beta, u):
    x, b, k, d = u
    y = scale(b, ROOT[k])
    assert x*x+k*b*b == d*d
    return sub(scale(x, a), mul(y, beta)), add(mul(y, a), scale(x, beta))


def phi(a):
    return sum(x*y for x, y in zip(a, (1, 2, 3, 5)))


def rotations(m):
    # Lambda = Z + Z sqrt(2) + Z sqrt(3). For c=0, all scalar parts
    # are rational. In (7), m_v=d_v and the only obstruction tested
    # here is membership in Lambda, independent of the second row.
    D = box(m, 3)
    domain = set(D)
    beta = scale(4, ROOT[2])
    checked = projected = conflicts = witnesses = 0
    special = False
    largest = 0
    for u in TURNS:
        x, b, k, d = u
        shifts = {scale(d, a) for a in D}
        outcomes = []
        for a in D:
            t, g = turn(a, beta, u)  # numerator labels, denominator d
            assert add(sq(t), sq(g)) == scale(d*d, add(sq(a), sq(beta)))
            t2, g2 = turn(t, g, (x, -b, k, d))
            assert (t2, g2) == (scale(d*d, a), scale(d*d, beta))
            checked += 1
            # Project a+i beta to phi(a) + i sqrt(k) phi(sqrt(k) beta)/k.
            r, s = phi(a), phi(mul(ROOT[k], beta))
            assert phi(t) == x*r-b*s
            assert phi(mul(ROOT[k], g)) == k*b*r+x*s
            if r or s:
                projected += 1
            outcomes.append((a, t, g))
        for v in TURNS:
            X, B, K, E = v
            # m_v * y_v * y_u has numerator bB sqrt(kK), denominator d.
            mult = scale(b*B, mul(ROOT[k], ROOT[K]))
            assert (mult[1:] == (0, 0, 0)) == (k == K)
            assert (mul(ROOT[k], ROOT[K])[0] != 0) == (k == K)
            possible = {X*i-E*j for i, j in product(range(-m, m+1), repeat=2)}
            affine, hom = [], []
            for a, t, g in outcomes:
                val = scale(B, mul(ROOT[K], g))  # d*m_v*y_v*gamma
                part = mul(mult, a)
                assert sub(val, part) == scale(B*x, mul(ROOT[K], beta))
                if part[-1] == 0 and all(z % d == 0 for z in part[:3]):
                    hom.append(a)
                if val[-1] or any(z % d for z in val[:3]):
                    continue
                affine.append(a)
                if k == K or t not in shifts or g == ZERO:
                    continue
                # The second candidate test y_v*gamma in x_v D-D.
                if all(z//d in possible for z in val[:3]):
                    conflicts += 1
                    # This stronger condition tests an actual second turn.
                    t3, g3 = turn(t, g, v)
                    if all(z % (d*E) == 0 for z in t3) and \
                            tuple(z//(d*E) for z in t3) in domain and g3 != ZERO:
                        witnesses += 1
                        if (a, u, v) == ((-2, 6, 0, 0), (1, 2, 2, 3), (1, 1, 3, 2)):
                            assert t3 == scale(d*E, (-3, 1, -4, 0))
                            assert g3 == scale(d*E, (4, 0, -3, 1))
                            special = True
            if k != K:
                # One short coordinate is forced in each incompatible
                # product, even after translating the homogeneous condition.
                largest = max(largest, len(hom), len(affine))
                assert len(hom) <= (2*m+1)**2 and len(affine) <= (2*m+1)**2
            if affine:
                for a in affine:
                    diff = mul(mult, sub(a, affine[0]))
                    assert diff[-1] == 0 and all(z % d == 0 for z in diff[:3])
    assert special and witnesses and conflicts
    print("rank-three labels", len(D), "rotations", checked,
          "nonzero projections", projected)
    print("incompatible candidates", conflicts, "actual second turns", witnesses,
          "largest incompatible test set", largest)


def split_primes():
    # F=Q(sqrt(2)), L=F(i), c=1, beta=2+sqrt(2). For these odd primes
    # i has a residue in F_p. A tested side excludes zero in the residue
    # field of F. Check the counts independently by direct enumeration.
    counts = [0, 0, 0]
    for p in (5, 13, 17, 29, 37, 41, 53, 73, 89, 97):
        roots_i = [a for a in range(p) if (a*a+1) % p == 0]
        roots2 = [a for a in range(p) if (a*a-2) % p == 0]
        assert len(roots_i) == 2
        for i, w in product(roots_i, roots2 or [None]):
            f = 2 if w is None else 1
            hit = 0
            for x, y in product(range(p), repeat=2):
                a, b = (x+2*(1+i)) % p, (y+1+i) % p
                hit += (a == b == 0) if w is None else ((a+b*w) % p == 0)
            assert hit == p**(2-f)
            counts[f] += 1
    print("split-side tests by residue degree 1 and 2:", *counts[1:])


def orders():
    # Relative orders of V and conjugate V normalized by the minimum
    # horizontal order. Each shift adds the same scalar order to both.
    checked = survivors = 0
    for a, b in product(range(-4, 5), repeat=2):
        groups = defaultdict(set)
        passed = defaultdict(set)
        for t in range(-5, 6):
            x, y = a+t, b+t
            for left, right in product([x] if x < 0 else range(7),
                                       [y] if y < 0 else range(7)):
                groups[left+right].add((left, right))
                ok = left == 0 if x >= 0 else (right == 0 if y >= 0 else True)
                if ok:
                    passed[left+right].add((left, right))
        for h, states in groups.items():
            for pair, other in product(states, repeat=2):
                assert abs(pair[0]-other[0]) <= sum(max(0, z) for z in pair+other)
                checked += 1
            assert len(passed[h]) <= 1
            survivors += len(passed[h])
    print("equal-sum order comparisons", checked, "unique passing states", survivors)


def nonproper():
    # The relation (2,-1,0) collapses the first two coordinates.
    source = list(product(range(-2, 3), range(-3, 4), range(-4, 5)))
    image = {(x+2*y, z) for x, y, z in source}
    assert image == set(product(range(-8, 9), range(-4, 5)))
    assert len(source) > len(image)
    print("noninjective box", len(source), "labels,", len(image), "distinct values")


if __name__ == "__main__":
    correspondences()
    rotations(6)
    rotations(10)
    split_primes()
    orders()
    nonproper()
    print("PASS")

