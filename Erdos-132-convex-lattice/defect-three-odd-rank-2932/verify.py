"""Auxiliary exact checks for the defect-three argument, standard Python."""
from itertools import product
from math import comb


def dimensions():
    cases = [(m, k) for m in range(1, 7) for k in range(1, m + 1)
             if m - 3 <= k and 2*k <= m and m + 1 <= 2**k]
    assert cases == [(6, 3)]
    print("closed support:", cases)
    for k in (5, 6, 7):
        degrees = [j for j in range(10-k, k+1) if not k % j]
        assert degrees == [k]
        assert 10-k > 2*(7-k)
        print("stabilizer:", k, degrees, "kernel margin:", (10-k)-2*(7-k))
    rows = 0
    for q in range(11, 14):
        assert q > 3*3 and q > 2+4+4 and q-2*3 > 4
        for r in range(4):
            assert q-r > 7
            if q == 11:
                # v-s >= 14-1-q
                assert 14-1-q >= 2
                continue
            for j in (1, 2, 3):
                assert q-r-j > 5
                assert q-r-j-2 > 2
                rows += 1
    print("positive image rows:", rows)
    assert rows == 24
    for s in range(1, 301, 2):
        n = max(21, 2*s + 7)
        assert n >= s+14
        assert 2*(n-11) > 3*s or (s == 7 and n-11 == 10)
    print("odd-rank boundary samples: 150")


def grid(a, b):
    return [((i, j), (-1)**(a+b-i-j)*comb(a, i)*comb(b, j))
            for i in range(a+1) for j in range(b+1)]


def norm(p):
    return p[0]**2 + p[1]**2


def delta(p, q):
    return (p[0]-q[0])**2 + (p[1]-q[1])**2


def moment_norm(g, a, b):
    # Gaussian integers as pairs.
    u = v = 0
    for (x, y), w in g:
        r, s = w, 0
        for z in [y]*a + [-y]*b:
            r, s = r*x-s*z, r*z+s*x
        u += r
        v += s
    return u*u + v*v


def moments():
    tests = positive = 0
    for l in range(2, 8):
        for t in range(l+1):
            g = grid(t, l-t)
            assert all(moment_norm(g, j, k-j) == 0
                       for k in range(l) for j in range(k+1))
            for j in range(l//2+1, l+1):
                assert sum(w * norm(p)**(l-j) for p, w in g) == 0
                for i in range(1, j+1):
                    lhs = (-1)**l * sum(
                        w*z * norm(p)**(l-j) * delta(p, q)**i
                        for p, w in g for q, z in g)
                    rhs = 0 if i < j else sum(
                        comb(j, k)*comb(j, l-k)*moment_norm(g, k, l-k)
                        for k in range(l-j, j+1))
                    assert lhs == rhs
                    tests += 1
                    positive += rhs > 0
            # Destination polynomial after subtracting the value at zero.
            for p in [(7, -3), (-4, 9), (1, 2)]:
                if l >= 3:
                    assert sum(w*(delta(p, q)**2-norm(q)**2 +
                                  4*norm(q)*(p[0]*q[0]+p[1]*q[1]))
                               for q, w in g) == 0
                if l >= 5:
                    assert sum(w*(delta(p, q)**3-norm(q)**3 +
                                  6*norm(q)**2*(p[0]*q[0]+p[1]*q[1]))
                               for q, w in g) == 0
    assert positive
    print("weighted radial checks:", tests, "positive:", positive)


def mixed():
    # Test the two-system polynomial identity; the systems need not
    # be actual field conjugates for this independent algebra check.
    p = [(1, 3), (-1, 4), (2, 8)]
    q = [(5, -1), (2, 8), (3, 6)]
    pairs = list(product(range(3), repeat=2))
    vectors = []
    for i, j in product((1, 2), repeat=2):
        w = {(x, y): ((x == 0)-(x == i))*((y == 0)-(y == j))
             for x, y in pairs}
        assert all(sum(w[x, y] for x in range(3)) == 0 for y in range(3))
        assert all(sum(w[x, y] for y in range(3)) == 0 for x in range(3))
        moments = [sum(w[x, y]*p[x][u]*q[y][v] for x, y in pairs)
                   for u, v in product(range(2), repeat=2)]
        vectors.append((w, moments))
    for (w, a), (z, b) in product(vectors, repeat=2):
        lhs = sum(w[x, y]*z[i, j]*delta(p[x], p[i])*delta(q[y], q[j])
                  for x, y in pairs for i, j in pairs)
        assert lhs == 4*sum(r*s for r, s in zip(a, b))
        if w == z:
            assert lhs > 0
    print("mixed bilinear checks:", len(vectors)**2)


if __name__ == "__main__":
    dimensions()
    moments()
    mixed()
