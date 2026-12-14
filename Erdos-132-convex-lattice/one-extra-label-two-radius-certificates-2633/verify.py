"""Verify the polynomial and rigidity certificates in theorem.md (standard library)."""
from itertools import combinations, combinations_with_replacement as multisets, product
from math import isqrt


if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

P = 2730001
assert all(P % n for n in range(2, isqrt(P) + 1))


def circle(m, generator):
    assert pow(generator, m, P) == 1
    assert all(pow(generator, k, P) != 1 for k in range(1, m))
    chords = tuple((2 - pow(generator, k, P) - pow(generator, m - k, P)) % P
                   for k in range(1, m // 2 + 1))
    return chords + ((1,) if m == 13 else ())


def gram(T, x, y, z):
    a, b, c = T - x, T - y, T - z
    return T**3 + 2*a*b*c - T*(a*a + b*b + c*c)


def factors(palette, radius):
    """Return the 36 polynomials with powers of z removed, constant term first."""
    T = 2*radius
    polynomials = []

    def add(f, order, triple):
        # Check the complete formula by interpolation at four distinct arguments.
        assert f[0] % P and f[-1] % P
        assert len(f) in (2, 3) and order + len(f) - 1 <= 3
        for z in range(4):
            asserted = z**order * sum(a*z**i for i, a in enumerate(f))
            assert (gram(T, *triple(z)) - asserted) % P == 0
        polynomials.append(f)

    for x, y in multisets(palette, 2):
        f = (-T*(x-y)**2, 2*(T*T - (T-x)*(T-y)), -T)
        order = int(x == y)
        add(f[order:], order, lambda z: (x, y, z))
    for x in palette:
        add((-T*x*x, 4*T*x, -2*x), 0, lambda z: (x, z, z))
    add((3*T, -2), 2, lambda z: (z, z, z))
    assert len(polynomials) == 36
    assert sum(len(f)-1 for f in polynomials) == 64
    return polynomials


def multiply(f, g):
    out = [0]*(len(f) + len(g) - 1)
    for i, a in enumerate(f):
        for j, b in enumerate(g):
            out[i+j] = (out[i+j] + a*b) % P
    return out


def certificate(palette, radius):
    base = 1
    triples = list(multisets(palette, 3))
    assert len(triples) == 84
    for sub in triples:
        base = base * gram(2*radius, *sub) % P
    assert base != 0
    f = [1]
    for g in factors(palette, radius):
        f = multiply(f, g)
    assert len(f) == 65 and f[0] and f[-1]
    return base, f


def coprime(f, g):
    assert len(f) == len(g) and len(f) in (64, 65) and f[-1] and g[-1]
    while g:
        h = f[:]
        inv = pow(g[-1], -1, P)
        while len(h) >= len(g):
            q = h[-1]*inv % P
            k = len(h) - len(g)
            for i, a in enumerate(g):
                h[i+k] = (h[i+k] - q*a) % P
            while h and h[-1] == 0:
                h.pop()
        f, g = g, h
    assert len(f) == 1 and f[0]


def remove_root(f, root):
    """Divide by z-root, checking the zero remainder."""
    assert len(f) == 65 and f[-1]
    q = [f[-1]]
    for a in f[-2:0:-1]:
        q.append((a + q[-1]*root) % P)
    assert (f[0] + q[-1]*root) % P == 0
    return q[::-1]


def test(name, palette, guards, cases, exceptions=None):
    assert len(set(palette)) == len(palette) == 7
    assert all(0 < x < P for x in palette)
    assert len(set(guards)) == len(guards) and set(guards) <= set(palette)
    certs = [certificate(palette, r) for r in guards]
    base = 1
    for b, f in certs:
        base = base*b % P
    count = exceptional = 0
    for i, j in combinations(range(1, len(guards)+1), 2):
        f = certs[i-1][1]
        g = certs[j-1][1]
        if exceptions and (i, j) in exceptions:
            z = exceptions[i, j]
            f = remove_root(f, z)
            g = remove_root(g, z)
            exceptional += 1
        coprime(f, g)
        count += 1
    assert count == cases and exceptional == len(exceptions or {})
    print(name, "radii", len(certs), "base product", base,
          "pairs", count, "adjusted", exceptional)


def det(a, b, c, x, y, z):
    """Twice the Gram matrix: squared norms a,b,c; pair squares x,y,z."""
    t, u, v = a+b-x, a+c-y, b+c-z
    return (8*a*b*c + 2*t*u*v - 2*(a*v*v+b*u*u+c*t*t)) % P


def check_stars(palette, exceptions):
    tests = profiles = 0
    for (i, j), new in exceptions.items():
        values = palette + (new,)
        bridge = (i, j) == (3, 6)
        for k in (i, j):
            r = values[k-1]
            choices = [t for t in multisets(range(1, 9), 3)
                       if gram(2*r, *(values[h-1] for h in t)) % P == 0]
            if bridge:
                expected = (9-k, 9-k, 8)
            else:
                expected = tuple(sorted((k, min(2*k, 15-2*k), 8)))
            assert choices == [expected]
            x, y, z = (values[h-1] for h in expected)
            # ABC have squared sides AB=x, AC=y, BC=z. Center O has
            # squared radius r. Additional point sees A,B,C,O at a,b,c,d.
            feasible = 0
            for a, b, c, d in product(values, repeat=4):
                profiles += 1
                if (det(a, b, c, x, y, z) == 0 and
                    det(a, b, d, x, r, r) == 0 and
                    det(a, c, d, y, r, r) == 0 and
                    det(b, c, d, z, r, r) == 0):
                    feasible += 1
            assert feasible == (0 if bridge else 3)
            tests += 1
    assert tests == 14 and profiles == 57344
    print("circle-15 rigidity:", tests, "stars,", profiles, "profiles")


lattice = (1, 3, 4, 7, 9, 12, 13)
test("lattice", lattice, (9, 12), 1)
for m, generator, cases in ((13, 2242308, 15), (14, 28383, 21), (15, 1284398, 21)):
    palette = circle(m, generator)
    exceptions = {}
    if m == 15:
        for triangle in ((1, 4, 6), (2, 3, 7)):
            for i, j in combinations(triangle, 2):
                exceptions[i, j] = palette[i-1]*palette[j-1] % P
        exceptions[3, 6] = 5
        residues = set(exceptions.values())
        assert len(residues) == 7 and not residues.intersection({0, *palette})
        print("circle-15 exceptional residues", *exceptions.values())
        check_stars(palette, exceptions)
    test("circle-" + str(m), palette, palette[:m//2], cases, exceptions)

# Exact feasibility checks for the lattice examples in the sharpness proof.
for r, sides in ((1, (1, 1, 3)), (3, (3, 3, 9)), (4, (4, 4, 12)),
                 (7, (1, 3, 7)), (13, (3, 4, 13))):
    assert set(sides) <= set(lattice) and 0 < min(sides) <= max(sides) < 4*r
    assert gram(2*r, *sides) == 0
print("Verified modulo", str(P) + ":", "1848 base determinants and 58 pair tests.")
