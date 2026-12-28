"""Exact finite examples for real-shifts.md. Python 3.10+, standard library."""

from collections import Counter
from itertools import combinations, product
from math import isqrt

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def add(x, y):
    return tuple(a+b for a, b in zip(x, y))


def sub(x, y):
    return tuple(a-b for a, b in zip(x, y))


def scale(x, n):
    return tuple(a*n for a in x)


def rank(rows):
    rows = list(rows)
    k = 0
    for j in range(len(rows[0])):
        i = next((l for l in range(k, len(rows)) if rows[l][j]), None)
        if i is None:
            continue
        rows[k], rows[i] = rows[i], rows[k]
        for l in range(k+1, len(rows)):
            rows[l] = sub(scale(rows[l], rows[k][j]), scale(rows[k], rows[l][j]))
        k += 1
    return k


class Field:
    # The pure fields have t^n=2 with t positive (Eisenstein at 2).
    # The second quartic example has basis 1, sqrt(2), sqrt(3), sqrt(6).
    def __init__(self, n, biquad=False):
        self.n, self.biquad = n, biquad
        self.basis = [tuple(int(i == j) for i in range(n)) for j in range(n)]
        self.one = self.basis[0]
        self.zero = scale(self.one, 0)
        self.table = []
        for i, j in product(range(n), repeat=2):
            if biquad:
                k = i ^ j
                c = (2 if i & j & 1 else 1)*(3 if i & j & 2 else 1)
            else:
                k = (i+j) % n
                c = 2 if i+j >= n else 1
            self.table.append((i, j, k, c))

    def mul(self, x, y):
        out = [0]*self.n
        for i, j, k, c in self.table:
            out[k] += x[i]*y[j]*c
        return tuple(out)

    def degree(self, x):
        powers = [self.one]
        for _ in range(1, self.n):
            powers.append(self.mul(x, powers[-1]))
        return rank(powers)

    def norm2(self, z):
        x, y = z
        return add(self.mul(x, x), self.mul(y, y))

    def cmul(self, z, w):
        x, y = z
        a, b = w
        return (sub(self.mul(x, a), self.mul(y, b)),
                add(self.mul(x, b), self.mul(y, a)))

    def embedding(self, x, j):
        if self.biquad:
            return tuple((-1)**((i & j).bit_count())*a for i, a in enumerate(x))
        # t -> zeta^j t. For n=3,4 use the two blocks 1,zeta over
        # the real field, so complex conjugates are compared exactly.
        roots = {2: ((1, 0), (-1, 0)),
                 3: ((1, 0), (0, 1), (-1, -1)),
                 4: ((1, 0), (0, 1), (-1, 0), (0, -1))}[self.n]
        return tuple(a*roots[i*j % self.n][block]
                     for block in (0, 1) for i, a in enumerate(x))


def shifted(f, z, v):
    return tuple(add(a, scale(f.one, b)) for a, b in zip(z, v))


def length_fields(f, offsets):
    M = 17
    counts = Counter()
    for a in offsets:
        lines = []
        for i, j in combinations(range(f.n), 2):
            def diff(x):
                return sub(f.embedding(x, i), f.embedding(x, j))

            c = diff(f.norm2(a))
            b, d = (scale(diff(x), 2) for x in a)
            assert any(b+d)  # the coordinates generate the whole field
            lines.append((i, j, c, b, d))
        hits = Counter()
        lost = 0
        for r, s in product(range(M), repeat=2):
            z = shifted(f, a, (r, s))
            length = f.norm2(z)
            values = [f.embedding(length, j) for j in range(f.n)]
            degree = f.degree(length)
            assert degree == len(set(values))
            exceptional = False
            for i, j, c, b, d in lines:
                observed = sub(values[i], values[j])
                assert observed == add(c, add(scale(b, r), scale(d, s)))
                if not any(observed):
                    hits[i, j] += 1
                    exceptional = True
            assert exceptional == (degree < f.n)
            lost += exceptional
            counts[degree] += 1
        assert max(hits.values(), default=0) <= M
        assert 0 < lost <= len(lines)*M
    name = "biquadratic" if f.biquad else f"root of x^{f.n}-2"
    print(name, "length degrees", dict(sorted(counts.items())))


def rotations(f):
    M = 13
    t = f.basis[1]
    a = (t, add(t, f.basis[-1]))
    grid = list(product(range(M), repeat=2))
    v0, w0 = (6, 4), (5, 7)
    assert f.degree(f.norm2(shifted(f, a, v0))) == f.n
    counts = Counter()
    # A rotation is (A+iB)/D. Keep denominators in F unexpanded.
    for slope in (t, add(t, f.one), add(scale(t, 3), f.basis[-1])):
        square = f.mul(slope, slope)
        turns = [(sub(f.one, square), scale(slope, 2), add(f.one, square)),
                 (scale(f.one, 3), scale(f.one, 4), scale(f.one, 5))]
        for A, B, D in turns:
            rational = rank((A, B, D)) == 1
            assert rational == (D == scale(f.one, 5))
            assert f.norm2((A, B)) == f.mul(D, D)
            # Arrange one known match. A second one would express u
            # as a quotient of two nonzero Gaussian integer differences.
            image = f.cmul((A, B), shifted(f, a, v0))
            offset = tuple(sub(x, scale(D, w)) for x, w in zip(image, w0))
            target = {tuple(add(x, scale(D, j)) for x, j in zip(offset, w)): w
                      for w in grid}
            matches = []
            for v in grid:
                z = shifted(f, a, v)
                y = f.cmul((A, B), z)
                if y not in target:
                    continue
                w = target[y]
                matches.append((v, w))
                assert f.norm2(y) == f.mul(f.mul(D, D), f.norm2(z))
                assert f.cmul((A, scale(B, -1)), y) == tuple(
                    f.mul(f.mul(D, D), x) for x in z)
            assert (v0, w0) in matches
            assert (len(matches) == 1) == (not rational)
            counts["rational" if rational else "outside Q(i)"] += len(matches)
    print("rotation matches", f.n, dict(counts))


def roots(a, p, depth):
    values = list(range(p))
    for j in range(1, depth+1):
        if j > 1:
            values = [x+k*p**(j-1) for x in values for k in range(p)]
        values = [x for x in values if not (x*x-a) % p**j]
        assert len(values) == 2
    return sorted(values)


def order_cap(x, p, depth):
    return sum(x % p**j == 0 for j in range(1, depth+1))


def split_primes():
    # At primes splitting completely in Q(sqrt(2),i), the choices
    # t -> T, i -> I define four maps to Z/p^j. Conjugation fixes T.
    f = Field(2)
    M, depth = 79, 4
    grid = list(product(range(M), repeat=2))
    cost = Counter()
    counts = Counter()
    for p in (17, 41, 73):
        for T in roots(2, p, depth):
            I, J = roots(-1, p, depth)
            assert (I+J) % p**depth == 0
            for i in (I, J):
                # d = (t+r)+i(2t+s). The first free coordinate is
                # determined modulo p^j at each specified depth.
                levels = Counter()
                for r, s in grid:
                    x, y = T+r, 2*T+s
                    v = order_cap(x+i*y, p, depth)
                    w = order_cap(x-i*y, p, depth)
                    assert max(v, w) < depth
                    assert order_cap(x*x+y*y, p, depth) == min(depth, v+w)
                    for j in range(1, v+1):
                        levels[j] += 1
                    cost[r, s] += v*p.bit_length()
                for j in range(1, depth+1):
                    assert levels[j] <= M*(1+(M-1)//p**j)
                    counts["free bounds"] += 1

            # A factor with orders (1,0) at the selected conjugate
            # pair. Common clearing must be subtracted from both.
            a = (-T-I) % p
            if (a+T+I) % (p*p) == 0:
                a += p
            pi = ((a, 1), f.one)
            bar = ((a, 1), scale(f.one, -1))
            assert order_cap(a+T+I, p, depth) == 1
            groups = {}
            for j, k in product(range(-2, 3), repeat=2):
                z = (f.one, f.zero)
                for factor in [pi]*(2+j)+[bar]*(2+k):
                    z = f.cmul(z, factor)
                x, y = (b+c*T for b, c in z)
                pair = tuple(order_cap(x+i*y, p, depth)-2 for i in (I, J))
                assert pair == (j, k)
                key = f.norm2(z)
                assert groups.setdefault(key, j+k) == j+k
                counts["uncleared pairs"] += 1
                if j*k < 0:
                    counts["opposite signs"] += 1
                else:
                    assert abs(j)+abs(k) == abs(groups[key])
            assert len(groups) == 9
    # Markov on an integer upper approximation to the log-weighted
    # positive orders. All tested primes and embeddings enter together.
    total = sum(cost.values())
    cutoff = (10*total+M*M-1)//(M*M)
    tail = sum(w > cutoff for w in cost.values())
    assert 0 < tail and 10*tail <= M*M
    print("split primes", dict(counts), "Markov tail", tail, "of", M*M)


def ramified_orders():
    # K=Q(sqrt(2),i)=Q(zeta_8). The unique prime over 2 has e=4
    # and norm 2. Its order on an integer is v_2 of the absolute norm.
    f = Field(2)
    t = f.basis[1]
    M = 47
    checked = 0
    highest = 0
    for s in range(M):
        values = []
        for r in range(M):
            a, b = f.norm2(shifted(f, (t, t), (r, s)))
            n = abs(a*a-2*b*b)
            assert n > 0
            v = (n & -n).bit_length()-1
            values.append(v)
            highest = max(highest, v)
        for j in range(1, max(values)+1):
            modulus = 2**((j+3)//4)
            hits = [r for r, v in enumerate(values) if v >= j]
            assert len({r % modulus for r in hits}) == 1
            assert len(hits) <= (M-1)//modulus+1
            checked += 1
    assert highest > 4
    print("ramified prime fibers", checked, "maximum order", highest)


def relative_units():
    # A nontorsion unit of F(i), F=Q(cuberoot(2)), of norm one over F.
    # Its inverse is its complex conjugate, again integral. A nonreal
    # embedding is essential to see growth despite fixed real lengths.
    f = Field(3)
    a, b = (7, -8, 2), (8, 2, -6)
    assert f.norm2((a, b)) == f.one
    # For t=cuberoot(2), sum |sigma(a+i b)|^2 over the six embeddings.
    # The two real restrictions give modulus one. The other four
    # moduli are R, R, 1/R, 1/R with R>=1 by relative norm and
    # conjugation. Orthogonality on the three cube roots gives
    # 1+R^2+R^(-2) = 3*sum_j (a_j^2+b_j^2)*t^(2j).
    # Hence log R > 1, so powers also occupy distinct unit log bins.
    assert 3*sum(c*c for c in a+b)-2 > 9
    z = (f.one, f.zero)
    bins = set()
    for _ in range(20):
        assert f.norm2(z) == f.one
        size = max(map(abs, z[0]+z[1]))
        bins.add(size.bit_length())
        z = f.cmul(z, (a, b))
    assert len(bins) == 20
    print("distinct coefficient bins for relative unit powers", len(bins))


if __name__ == "__main__":
    for n in (2, 3, 4):
        field = Field(n)
        t = field.basis[1]
        offset = (scale(t, 2), scale(field.mul(t, t), 2))
        length_fields(field, [shifted(field, offset, (-8, -8))])
        rotations(field)
    field = Field(4, biquad=True)
    length_fields(field, [shifted(field, field.basis[1:3], (-8, -8))])
    split_primes()
    ramified_orders()
    relative_units()
