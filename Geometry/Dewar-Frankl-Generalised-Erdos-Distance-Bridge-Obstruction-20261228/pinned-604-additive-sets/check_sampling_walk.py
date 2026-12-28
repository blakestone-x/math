"""Finite checks for sampling-walk.md. Python 3.10+, standard library."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import prod


def coupling(B, q, r):
    orbits = defaultdict(list)
    for z in product(B, repeat=r):
        orbits[tuple((v - z[0]) % q for v in z)].append(z)
    pairs = []
    for orbit in orbits.values():
        mass = F(1, len(B)**r * len(orbit))
        for z, w in product(orbit, repeat=2):
            s = (w[0] - z[0]) % q
            assert all((b - a) % q == s for a, b in zip(z, w))
            pairs.append((z, w, s, mass))
    mu = defaultdict(F)
    left, right = defaultdict(F), defaultdict(F)
    for z, w, s, mass in pairs:
        left[z] += mass
        right[w] += mass
        mu[s] += mass
    assert left == right and len(left) == len(B)**r
    assert set(left.values()) == {F(1, len(B)**r)}
    assert sum(mu.values()) == 1
    assert all(mu[s] == mu[(-s) % q] for s in mu)
    assert q * max(mu.values()) <= F(q, len(B))**r
    print(f"coupling: q={q}, |B|={len(B)}, r={r}, occupied orbits={len(orbits)}, "
          f"pairs={len(pairs)}, max mass={max(mu.values())}")
    return pairs


def walk():
    q, B, r, m = 13, (0, 1, 2, 5), 2, 2
    pairs = coupling(B, q, r)
    differences = {(u - v) % q for u, v in product(B, repeat=2)}

    def empirical(z, x):
        return F(sum((x - b) % q in differences for b in z), len(z))

    f = [empirical(B, x) for x in range(q)]
    assert all(f[b] == 1 for b in B)
    forward_bias = {}
    for x in range(q):
        forward, backward, wrong = F(), F(), F()
        for z, w, s, mass in pairs:
            y = (x + s) % q
            assert empirical(z, x) == empirical(w, y)
            forward += mass * (f[x] - empirical(z, x))
            backward += mass * (f[x] - empirical(w, x))
            wrong += mass * (f[y] - empirical(w, y))
        assert forward == backward == 0
        forward_bias[x] = wrong
    assert any(forward_bias.values())  # Reverse errors need not center forward.

    means = [F() for _ in range(q)]
    u2, v2, diff2 = F(), F(), F()
    forward_cross, backward_cross = F(), F()
    for path in product(pairs, repeat=m):
        weight = prod(pair[3] for pair in path)
        last = []
        for start in range(q):
            x, U, V = start, [], []
            for z, w, s, _ in path:
                U.append(f[x] - empirical(z, x))
                x = (x + s) % q
                V.append(f[x] - empirical(w, x))
            assert sum(U) - sum(V) == f[start] - f[x]
            last.append(x)
            means[start] += weight * f[x]
            u2 += weight * sum(U)**2 / q
            v2 += weight * sum(V)**2 / q
            diff2 += weight * (sum(U) - sum(V))**2 / q
            forward_cross += weight * U[0] * U[1] / q
            backward_cross += weight * V[0] * V[1] / q
        assert sorted(last) == list(range(q))  # Uniform given the entire path.
    assert forward_cross == backward_cross == 0
    assert u2 == v2 and u2 <= F(m, 4*r)
    jensen = sum((a - b)**2 for a, b in zip(f, means)) / q
    assert 0 < jensen <= diff2 <= 2 * (u2 + v2)
    print(f"walk: paths={len(pairs)**m}, maximum wrong-time bias="
          f"{max(map(abs, forward_bias.values()))}, E U^2=E V^2={u2}, "
          f"both cross terms vanish")
    print(f"Jensen: ||f-g||_2^2={jensen} <= E(U-V)^2={diff2}")


def kernels_and_box():
    q, M = 4093, 50
    assert all(q % p for p in range(2, 65))

    def fejer(s):
        coeff = defaultdict(F)
        for u, v in product(range(s), repeat=2):
            coeff[(u-v) % q] += F(1, s)
        for j in range(q):
            assert coeff[j] == max(F(), 1-F(min(j, q-j), s))
        return coeff

    small, big = fejer(M), fejer(2*M)
    kernel = [2*big[j]-small[j] for j in range(q)]
    assert all(kernel[j % q] == 1 for j in range(-M, M+1))
    assert all(kernel[j] == 0 for j in range(2*M, q-2*M+1))

    # A concrete frequency lattice with generators (1,64) modulo q.
    v, w = (1, 64), (63, -61)
    assert v[0]*w[1] - v[1]*w[0] == -q
    assert all((a*64-b) % q == 0 for a, b in (v, w))
    radii = [max(map(abs, step)) for step in (v, w)]
    assert prod(radii) <= q
    L, R = (q // (16 * length) for length in radii)  # Width 1/8.
    steps = list(product(range(-L, L+1), range(-R, R+1)))
    box = {}
    for i, j in steps:
        x, y = i*v[0]+j*w[0], i*v[1]+j*w[1]
        assert 8 * max(abs(x), abs(y)) <= q
        assert (64*x-y) % q == 0
        box[x % q] = (i, j)
    assert len(box) == len(steps) and len(box) * 16**2 >= q

    # The actual cyclic map is i+63j on A={0,1,2}^2. Test all differences
    # of eight-term sums and recover each coefficient pair of the box.
    def image(i, j):
        return (i+63*j) % q

    for i, j in product(range(-16, 17), repeat=2):
        assert (image(i, j) == 0) == (i == j == 0)
    lifted = {image(i, j): (i, j) for i, j in product(range(-4, 5), repeat=2)}
    assert len(lifted) == 81
    assert all(lifted[t] == coeff for t, coeff in box.items())
    print(f"kernel: {2*M+1} frequencies reproduced exactly; "
          f"cyclic box: q={q}, lengths={2*L+1},{2*R+1}, "
          f"distinct lifted points={len(box)}")


if __name__ == "__main__":
    walk()
    kernels_and_box()
