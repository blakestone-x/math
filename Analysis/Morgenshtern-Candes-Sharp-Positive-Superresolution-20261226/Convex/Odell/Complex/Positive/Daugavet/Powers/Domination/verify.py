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

# Order 3 in the real selector construction. Here alpha=1/2.
# Q(t)=(3-t)/2, D(t)=(1-t/4)(1-t). The bound holds on [0,4].
def scale(a, t):
    return add(Z, a, t)


def total(items):
    result = Z
    for item in items:
        result = add(result, item)
    return result


def selector(a):
    q = add(scale(I, F(3, 2)), a, F(-1, 2))
    r = mul(add(I, a, F(-1, 4)), add(I, a, -1))
    diff = add(add(I, mul(r, r), -1), mul(a, mul(q, q)), -1)
    assert psd(diff)
    return q, r


def rotation(x, y, z):
    return ((F(x, z), F(-y, z)), (F(y, z), F(x, z)))


def bands(left, right, first, second):
    return tuple(mul(mul(left, a), tr(right)) for a in
                 [((first, 0), (0, 0)), ((0, 0), (0, second))])


u, v = rotation(3, 4, 5), rotation(5, 12, 13)
data = [bands(I, u, Q, F(1, 3)), bands(u, v, F(3, 4), F(1, 4)),
        bands(v, I, F(4, 5), F(1, 6)), bands(tr(v), tr(u), Q, F(1, 8))]


def support(x):
    a = mul(x, tr(x))
    return scale(a, 1/(a[0][0]+a[1][1]))


def row(indices, right=False):
    rem = I
    terms = {}
    for j in range(3):
        blocks = {(i, k): support(tr(x) if right else x)
                  for i in indices for k, x in enumerate(data[i])
                  if (2 if k and i > 0 else k) == j}
        a = total(blocks.values())
        q, r = selector(a)
        for key, p in blocks.items():
            terms[key] = mul(mul(rem, q), p)
        rem = mul(rem, r)
        mass = total(mul(t, tr(t)) for t in terms.values())
        assert psd(add(add(I, mass, -1), mul(rem, tr(rem)), -1))
    return terms

for mask in range(16):
    indices = [i for i in range(4) if mask & (1 << i)]
    left, right = row(indices), row(indices, True)
    x = total(mul(mul(t, data[i][k]), tr(right[i, k]))
              for (i, k), t in left.items())
    assert psd(add(I, mul(x, tr(x)), -1))
    if len(indices) == 1:
        assert x == total(data[indices[0]])
    # The positive interval selector uses the same Q but acts on whole inputs.
    positives = [total(mul(y, tr(y)) for y in data[i]) for i in indices]
    b = total(positives)
    q, _ = selector(b)
    pieces = []
    for a in positives:
        mat, _ = selector(a)
        (r, s), (t, w) = mat
        inv = scale(((w, -s), (-t, r)), 1/(r*w-s*t))
        pieces.append(mul(inv, mul(a, inv)))
    z = mul(q, mul(total(pieces), q))
    assert psd(z) and psd(add(I, z, -1))
    if len(indices) == 1:
        assert z == b
print("All 16 activation patterns passed for the real rows and positive interval")
