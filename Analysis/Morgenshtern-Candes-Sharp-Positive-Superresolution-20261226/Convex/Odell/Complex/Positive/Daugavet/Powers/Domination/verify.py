"""Finite checks of identities in the paper. Only Python's standard library is needed."""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb

Q = F(1)
I = ((Q, 0), (0, Q))
Z = ((0, 0), (0, 0))


def mul(a, b):
    return tuple(tuple(sum(x*y for x, y in zip(row, col))
                       for col in zip(*b)) for row in a)


def tr(a):
    return tuple(zip(*a))


def add(a, b, c=1):
    return tuple(tuple(x+c*y for x, y in zip(u, v)) for u, v in zip(a, b))


def psd(a):
    (x, y), (z, w) = a
    return y == z and x >= 0 and w >= 0 and x*w >= y*y


def letter(i):
    # Two different noncommuting projections on each side.
    p = ((Q, 0), (0, 0))
    q = ((F(9, 25), F(12, 25)), (F(12, 25), F(16, 25)))
    if i == 2:
        return I, I, Z, Z
    p, q = (p, q) if i == 0 else (q, p)
    u = mul(p, ((F(1, 2), 0), (0, F(2, 3))))
    v = mul(q, ((F(2, 3), 0), (0, F(1, 3))))
    y = ((F(1, 3), F(1, 4)), (F(-1, 5), i*F(1, 6)))
    l = mul(add(I, p, -1), add(I, q, -1))
    return u, v, y, l


def apply(u, x, v):
    return mul(mul(u, x), tr(v))


def form(l, r, k=2):
    # Mixed coefficient for the cube of a fixed functional.
    def f(x):
        return x[0][0]-2*x[0][1]+3*x[1][0]+x[1][1]
    return comb(3, k)*f(l)**(3-k)*f(r)**k


def check_word(word):
    left = right = I
    row = col = total = Z
    terms = []
    for j in word:
        u, v, y, l = letter(j)
        z = apply(tr(left), y, tr(right))
        terms = [(apply(u, b, v), c) for b, c in terms] + [(l, z)]
        row = add(row, mul(z, tr(z)))
        col = add(col, mul(tr(z), z))
        left, right = mul(u, left), mul(v, right)
        total = add(apply(u, total, v), l, (-1)**len(terms))
        assert psd(add(I, mul(total, tr(total)), -1))
        assert psd(add(add(I, mul(tr(left), left), -1), row, -1))
        assert psd(add(add(I, mul(tr(right), right), -1), col, -1))
    return sum(form(l, apply(left, z, right)) for l, z in terms)


def law(n):
    for w in product(range(3), repeat=n):
        p = Q
        a = b = I
        for j in w:
            p *= (F(1, 6), F(1, 3), F(1, 2))[j]
            u, v, *_ = letter(j)
            a, b = mul(u, a), mul(v, b)
        yield p, a, b, w


def split(n):
    value = 0
    for s in range(n):
        for p, a, b, _ in law(s):
            for q, c, d, _ in law(n-1-s):
                for r, u, v, (j,) in law(1):
                    _, _, y, l = letter(j)
                    low = apply(mul(a, tr(a)), y, mul(b, tr(b)))
                    value += p*q*r*form(apply(c, l, d),
                                       apply(c, apply(u, low, v), d))
    return value


for n in range(1, 5):
    exact = sum(p*check_word(w) for p, _, _, w in law(n))
    assert exact == split(n) and exact != 0
    print(f"Length {n}, all {3**n} words, common mean {exact}")

for m in [2, 4, 8, 16, 32]:
    walsh = [[(-1)**((i & j).bit_count()) for j in range(m)] for i in range(m)]
    assert all(sum(a*b for a, b in zip(u, v)) == m*(i == j)
               for i, u in enumerate(walsh) for j, v in enumerate(walsh))
    for n in [3, 4, 7]:
        # Polynomial value on the i-th row and the corresponding basis vector.
        for i in range(m):
            a = [F(t, 3) for t in walsh[i]]
            b = [int(j == i) for j in range(m)]
            assert sum((sum(x*y for x, y in zip(row, a))/m)**2*b[j]**(n-2)
                       for j, row in enumerate(walsh)) == F(1, 9)
print("Walsh orthogonality and block readings passed through order 32")

for n in range(2, 8):
    edges = list(combinations(range(n+1), 2))
    stars = [[int(i == a)-int(i == b) for a, b in edges] for i in range(n+1)]
    for h in stars:
        assert sum(F(sum(x*y for x, y in zip(h, row)), n)**n
                   for row in stars) == 1+n*F(-1, n)**n
    for signs in product((-1, 1), repeat=n+1):
        assert max(abs(sum(x*y for x, y in zip(signs, col)))
                   for col in zip(*stars)) <= 2
print("Signed-star diagonal formula and all signed sums passed for degrees 2 to 7")
