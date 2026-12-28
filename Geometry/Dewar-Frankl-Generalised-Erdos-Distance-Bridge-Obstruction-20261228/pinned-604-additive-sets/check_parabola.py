"""Exact finite examples for parabola.md. Python 3.10+, standard library."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import isqrt


if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def add(x, y):
    return x[0]+y[0], x[1]+y[1]


def sub(x, y):
    return x[0]-y[0], x[1]-y[1]


def mul(x, y):
    a, b = x
    c, d = y
    return a*c-b*d, a*d+b*c


def norm(x):
    return x[0]**2+x[1]**2


def div(x, d):
    n = norm(d)
    a, b = mul(x, (d[0], -d[1]))
    return F(a, n), F(b, n)


def rank(rows):
    mat = [list(map(F, row)) for row in rows]
    n = 0
    for col in range(len(mat[0])):
        pivot = next((r for r in range(n, len(mat)) if mat[r][col]), None)
        if pivot is None:
            continue
        mat[pivot], mat[n] = mat[n], mat[pivot]
        a = mat[n][col]
        mat[n] = [t/a for t in mat[n]]
        for r in range(n+1, len(mat)):
            if mat[r][col]:
                t = mat[r][col]
                mat[r] = [x-t*y for x, y in zip(mat[r], mat[n])]
        n += 1
    return n


def affine_rank(pairs):
    return rank([v+w+(1,) for v, w in pairs])-1


def rank_three():
    # All first/second grid indices are nonnegative. The rational
    # parameter is much larger in height than any interpolation minor.
    pairs = [((r, s), (4+sign*s, r)) for r, s, sign in
             product(range(5), range(1, 5), (-1, 1))]
    assert affine_rank(pairs) == 3
    polynomials = 0
    for v, w in pairs:
        assert w[1] == v[0] and abs(w[0]-4) == v[1]
        for t in (F(0), F(-7, 3), F(10**120+1, 31)):
            assert norm(add((t, 0), v)) == norm(add((-4, t), w))
        polynomials += 1
    extra = ((1, 1), (6, 2))
    assert affine_rank(pairs+[extra]) == 4
    print("rank-three identities", polynomials, "rank with extra pair", 4)


def recover(matches, j, e1, e2):
    # Recover both linear coefficients from two differences, without
    # substituting the known offsets into the linear system.
    X, Y, U, V = matches[j]
    rows = []
    for i, (x, y, u, v) in enumerate(matches):
        if i == j:
            continue
        s, t = x-X, (v-V)/e2
        assert u-U == s and y-Y == e1*t
        rows.append((s, t, -(e1**2-e2**2)*t**2/2))
        if len(rows) == 2:
            break
    (s, t, r), (a, b, c) = rows
    det = s*b-a*t
    assert det
    h, linear = (c*t-r*b)/det, (s*c-a*r)/det
    assert h == U-X and linear == e1*Y-e2*V
    return h, -linear/e2


def parabolas():
    # A single first piece sees several parabolas. The output shift,
    # orientation, plane and vertical parameter can all change.
    d = (3, 4)
    center = (100000, 100000)
    D = 64
    T0 = F(10**135+1, 37)
    L0 = T0**2/(4*D)
    first = sub(mul(d, (L0, T0)), center)
    L, T = div(first, d)
    data = set()
    seen = set()
    examples = Counter()
    for theta, other in product(
            map(F, ("0", "1/2", "-1/2", "3/4", "2", "-3/2")),
            ((-4, 3), (0, -5), (5, 0))):
        assert norm(d) == norm(other)
        second = sub(mul(other, (L0, theta*T0)), center)
        pairs = []
        matches = []
        for t in range(-7, 8):
            x, y = D*(theta**2-1-t*t), 2*D*theta*t
            v = add(center, mul(d, (x, y)))
            w = add(center, mul(other, (D*(1-theta**2-t*t), 2*D*t)))
            assert all(0 <= a < 200000 and a.denominator == 1 for a in v+w)
            pairs.append((v, w))
            seen.add(v)
            arm, new = add(first, v), add(second, w)
            assert norm(arm) == norm(new)
            matches.append(div(arm, d)+div(new, other))
        assert affine_rank(pairs) == 2
        assert affine_rank([(w, v) for v, w in pairs]) == 2
        examples["planes"] += 1
        bs = set()
        for j, (v, _) in enumerate(pairs):
            h, b = recover(matches, j, theta, 1)
            bs.add(b)
            X, Y, U, V = matches[j]
            assert V == theta*Y+b
            assert h and theta**2 != 1
            A = (1-theta**2)/(2*h)
            B = -theta*b/h
            C = -(h*h+b*b)/(2*h)
            assert X == A*Y**2+B*Y+C
            r, s = div(v, d)
            linear = 2*A*s+B
            constant = A*s*s+B*s+C-r
            assert L == A*T*T+linear*T+constant
            data.add((A, linear, constant))
            x = r+constant-linear**2/(4*A)
            y = s-linear/(2*A)
            assert theta*b == (1-theta**2)*y
            assert x == C-A*y**2
            assert theta**4-(1+4*A*x)*theta**2-4*A*A*y*y == 0
            square = (1+4*A*x)**2 + (4*A*y)**2
            assert square == (2*theta**2-1-4*A*x)**2
            assert isqrt(square.numerator)**2 == square.numerator
            assert isqrt(square.denominator)**2 == square.denominator
            examples["matches"] += 1
            if not theta:
                # Reversing would put a zero in the forbidden position.
                assert y == 0
                examples["forced orientation"] += 1
            else:
                backward = [z[2:]+z[:2] for z in matches]
                g, c = recover(backward, j, 1, theta)
                assert g == -h and c == -b/theta
                examples["reverse checked"] += 1
        assert len(bs) == len(pairs)  # b is not the plane's fixed intercept.
    assert len(data) == 1
    A, linear, constant = data.pop()
    for alt in ((3, 4), (-6, -8), (1, 0), (0, -5), (-4, 3)):
        # Test the top coefficient after a change of coordinates.
        alpha, imag = div(d, alt)
        coeff = []
        for t in range(5):
            l = A*t*t+linear*t+constant
            a, b = div(mul(d, (l, t)), alt)
            assert (a, b) == (alpha*l-imag*t, imag*l+alpha*t)
            coeff.append(a-(2*b*b+3*b+4))
        for _ in range(4):
            coeff = [b-a for a, b in zip(coeff, coeff[1:])]
        assert coeff == [-24*2*imag**2*A**2]
        examples["nonparallel quartics"] += bool(imag)
    print("parabola examples", dict(examples))
    print("common triples", 1, "distinct first indices", len(seen))


def gaussian_counts():
    total = 0
    for pi in ((2, 1), (3, 2), (4, 1), (5, 2)):
        p = norm(pi)
        for j, power in ((1, pi), (2, mul(pi, pi))):
            size = p**j
            root = (-power[0]*pow(power[1], -1, size)) % size
            assert (root*root+1) % size == 0
            residues = Counter()
            M = 47
            for a, b in product(range(M), repeat=2):
                r = (a+root*b) % size
                # A multiple of the ideal generator after subtracting r.
                assert all(x.denominator == 1 for x in div((a-r, b), power))
                residues[r] += 1
            assert max(residues.values()) <= 8*(1+F(M*M, size))
            assert sum(residues.values()) == M*M
            if j == 1:
                for diff in range(p):
                    assert sum((x-y) % p == diff
                               for x, y in product(range(p), repeat=2)) == p
            total += M*M
    print("Gaussian residue checks", total, "split primes", 4, "powers", 2)


if __name__ == "__main__":
    rank_three()
    parabolas()
    gaussian_counts()
