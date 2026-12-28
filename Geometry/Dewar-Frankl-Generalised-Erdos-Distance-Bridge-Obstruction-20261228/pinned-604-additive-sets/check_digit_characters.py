"""Exact finite illustrations of digit-characters.md, standard library Python 3.10+."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import prod


def entropy(values):
    """exp(N H) for an empirical law with N observations."""
    counts = Counter(values)
    n = sum(counts.values())
    return F(n**n, prod(m**m for m in counts.values()))


def plus(x, y):
    return tuple(a+b for a, b in zip(x, y))


def minus(x, y):
    return tuple(a-b for a, b in zip(x, y))


def scale(a, x):
    return tuple(a*b for b in x)


def reduce(x, q):
    return tuple(a % q for a in x)


def center(x, q):
    return tuple((a+q//2) % q-q//2 for a in x)


def matrix(x):
    # Companion in §3 for P = Z^3+Z+1, irreducible modulo two.
    a, b, c = x
    return b, c, -a-b


def orbit(x, q):
    return tuple(y[0] % q for y in (x, matrix(x), matrix(matrix(x))))


def parseval():
    # Evaluate products of Fourier coefficients exactly as sums of roots
    # of unity, keeping multiplicities in the cyclic group algebra.
    q = 5
    G = list(product(range(q), repeat=3))
    C = [(0, 0, 0), (1, 2, 0), (1, 1, 1), (0, 1, 1)]
    n = 2
    assert all((i**3+i+1) % 2 for i in range(2))
    assert len({reduce(matrix(x), q) for x in G}) == len(G)
    for x in G:
        assert plus(plus(matrix(matrix(matrix(x))), matrix(x)), x) == (0, 0, 0)
        assert orbit(x, q) == x
    support = Counter({(0, 0, 0): 1})
    copies = []
    current = C
    for _ in range(3):
        for _ in range(n):
            copies.append(current)
            nxt = Counter()
            for x, m in support.items():
                for y in current:
                    nxt[reduce(plus(x, y), q)] += m
            support = nxt
        current = [reduce(matrix(x), q) for x in current]
    collisions = sum(m*m for m in support.values())
    assert collisions*len(support) >= len(C)**(6*n)
    powers = Counter()
    for chi in G:
        coeff = Counter({0: 1})
        for block in copies:
            differences = Counter(sum(a*b for a, b in zip(chi, minus(x, y))) % q
                                  for x in block for y in block)
            nxt = Counter()
            for i, u in coeff.items():
                for j, v in differences.items():
                    nxt[(i+j) % q] += u*v
            coeff = nxt
        powers.update(coeff)
    assert len(set(powers[j] for j in range(1, q))) == 1
    assert powers[0]-powers[1] == len(G)*collisions
    print(f"Parseval: |G|={len(G)}, |C|={len(C)}, n={n}, "
          f"support={len(support)}, ordered collisions={collisions}")


def lift():
    # G=(Z/q)^3 x Z/11, D the last factor.
    # On this factor use multiplication by 2, with P(2)=11.
    q = 1009
    near = list(product((-1, 0, 1), repeat=3))
    outlier = (502, -501, 499)
    C = [reduce(x, q)+(i % 11,) for i, x in enumerate(near+[outlier])]
    C += [reduce(near[0], q)+(7,)]
    assert len(set(C)) == len(C)

    def L(x):
        return reduce(matrix(x[:3]), q)+(2*x[3] % 11,)

    def sub(x, y):
        return reduce(minus(x[:3], y[:3]), q)+((x[3]-y[3]) % 11,)

    def phi(x):
        return orbit(x[:3], q)

    assert all(phi(L(x)) == reduce(matrix(phi(x)), q) for x in C)
    assert len(set(map(phi, C))) == len(C)-1
    assert all(sub(sub(L(L(L(x))), scale(-1, L(x))), scale(-1, x))
               == (0, 0, 0, 0) for x in C)
    Y = [center(phi(x), q) for x in C]
    Xdiff = [sub(x, L(y)) for x in C for y in C]
    Ydiff = []
    wraps = []
    for x, y in product(Y, repeat=2):
        z = minus(x, matrix(y))
        w = minus(z, center(z, q))
        if max(map(abs, x+y))*27 <= q:
            assert not any(w)
        wraps.append(w)
        Ydiff.append(z)
    images = list(map(phi, Xdiff))
    assert [reduce(z, q) for z in Ydiff] == images
    assert entropy(zip(images, wraps)) == entropy(Ydiff)
    assert entropy(Ydiff) <= entropy(images)*entropy(wraps)
    n = len(C)
    assert entropy(images)/entropy(Y)**n <= entropy(Xdiff)/entropy(C)**n
    assert entropy(Ydiff)/entropy(Y)**n <= entropy(Xdiff)*entropy(wraps)/entropy(C)**n
    assert any(any(w) for w in wraps)
    print(f"character lift: |C|={n}, quotient support={len(set(Y))}, "
          f"nonzero wraps={sum(any(w) for w in wraps)}/{n*n}")


def filtration():
    # lambda=2 and T=P(2)=11. Embed Q^2 as Q+Q sqrt(2).
    A = [(x, y) for y, width in zip((0, 1, 5, 6), (11, 5, 6, 4))
         for x in range(width)]
    n = len(A)
    places = [lambda x: (),                       # full Z_11^2
              lambda x: (x[1] % 11,),             # Z_11 x 11 Z_11
              lambda x: (x[1],),                  # Z_11 x 0
              lambda x: (x[0] % 11, x[1]),        # 11 Z_11 x 0
              lambda x: x]                        # 0
    ds = (1, 2)
    differences = {d: [minus(x, scale(d, y)) for x in A for y in A] for d in ds}
    E = []
    H = []
    for project in places:
        h = entropy(map(project, A))**n
        e = prod(entropy(map(project, differences[d]))/h for d in ds)
        H.append(h)
        E.append(e)
    assert E[0] == H[0] == 1
    assert E[1] < E[2] and E[3] <= E[4]
    assert H[1] == H[2] and H[3] == H[4] == n**(n*n)
    cumulative = 1
    for i in (0, 2):
        before, after = places[i:i+2]
        source = defaultdict(list)
        for x in A:
            source[before(x)].append(x)
        h = prod(entropy(map(after, block))**n for block in source.values())
        assert h == H[i+1]/H[i]
        gamma = prod(entropy(after(minus(x, scale(d, y))) for x in C for y in D)
                     for C in source.values() for D in source.values()
                     for d in ds)/h**2
        assert 1 <= gamma <= E[i+1]/E[i]
        cumulative *= gamma
        next_block = lambda x: (before(x), reduce(x, 11))
        h0 = entropy(map(next_block, A))**n/H[i]
        assert h <= h0 <= entropy(plus(x, scale(11, y)) for x in A for y in A)/n**(n*n)
        print(f"refinement: rank={2-i//2}, |G|={11**(2-i//2)}, "
              f"classes={len(source)}->{len(set(map(after, A)))}, "
              f"strict cost slack={gamma < E[i+1]/E[i]}")
    assert cumulative <= E[-1]


if __name__ == "__main__":
    parseval()
    lift()
    filtration()
