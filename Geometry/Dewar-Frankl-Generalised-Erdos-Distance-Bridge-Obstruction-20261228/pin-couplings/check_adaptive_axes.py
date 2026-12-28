"""Finite diagnostics for adaptive-axes.md. Run with python3 -I."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import gcd


def matmul(a, b):
    cols = list(zip(*b))
    return [[sum(x*y for x, y in zip(row, col)) for col in cols] for row in a]


def clipping_check():
    p = 5
    u = F(1, p)
    laws = [tuple(F(a, sum(w)) for a in w) for w in [
        (1, 1, 1, 1, 1), (0, 0, 2, 3, 4), (4, 3, 2, 1, 0),
        (1, 0, 0, 0, 0), (0, 1, 0, 0, 0), (2, 1, 2, 1, 2),
    ]]

    def b(f):
        return sum(u*abs(t-u)+(t-u)**2 for t in f)

    def clip(g, a):
        return 1 if g[a] == 1 else min(1, (1-u)/(1-g[a]))

    kernels = {}
    for f, g in product(laws, repeat=2):
        k = [[int(a != c)*clip(g, a)*clip(f, c)/(1-u)
              for c in range(p)] for a in range(p)]
        rows = [sum(x*t for x, t in zip(row, g)) for row in k]
        cols = [sum(x*t for x, t in zip(col, f)) for col in zip(*k)]
        assert max(rows+cols) <= 1
        assert 1-sum(x*t for x, t in zip(rows, f)) <= 8*(b(f)+b(g))
        kernels[f, g] = k
    tests = 0
    for f, g, h in product(laws, repeat=3):
        k, m = kernels[f, g], kernels[g, h]
        for a, c in product(range(p), repeat=2):
            val = sum(k[a][j]*g[j]*m[j][c] for j in range(p))
            assert val <= (1/(1-u) if a == c else 1)
            tests += 1
    print(f"Clipping: {len(kernels)} law pairs, {tests} two-step bounds")


def kernel_check():
    # Uniform leaves. First step is a permutation graph. The next step
    # switches between a graph and the lines, with equal cardinalities.
    p, q = 5, 13
    labels = list(product(range(p), range(q)))
    active = [3, 1, 2, 3, 3]  # bit masks for the second step
    denom = (p-1)*(q-1)

    def weight(x, y):
        if x[0] == y[0]:
            return 0
        if active[x[0]] == active[y[0]] == 3:
            return p*q * int(x[1] != y[1])
        return p*(q-1)

    k = [[weight(x, y) for y in labels] for x in labels]
    size = len(labels)
    assert set(map(sum, k)) == {size*denom}
    k2 = matmul(k, k)
    k3 = matmul(k2, k)
    for row in k2:
        assert F(sum(t*t for t in row), size**3 * denom**4) <= (
            (1 + F(1, (p-1)**3)) * (1 + F(1, (q-1)**3)))
    cap = (1 + ((1+F(2,p))**4-1)/p) * (1 + ((1+F(2,q))**4-1)/q)
    for row, row3 in zip(k2, k3):
        assert sum(t**4 for t in row) <= cap * size**5 * denom**8
        assert sum(t**4 for t in row3) <= cap * size**9 * denom**12
        assert sum(t*t for t in row3) <= (size*denom)**2 * sum(t*t for t in row)

    sub = [0, 13, 14, 26, 40, 41, 54]
    mat = [[k[x][y] for y in sub] for x in sub]
    cube = matmul(matmul(mat, mat), mat)
    trace = sum(t*t for row in cube for t in row)
    assert trace*len(sub)**6 >= sum(map(sum, mat))**6
    dist, score = {}, {}
    for x in sub:
        score[x] = int(active[labels[x][0]] == 3)
        for y in sub:
            dist[x, y] = int(active[labels[x][0]] != active[labels[y][0]])
    all_cycles = retained = 0
    for path in product(sub, repeat=6):
        edges = list(zip(path, path[1:]+path[:1]))
        w = 1
        for x, y in edges:
            w *= k[x][y]
        if not w:
            continue
        all_cycles += w
        x, y, _, _, ref, _ = path
        r = dist[x, y]
        if score[x] >= score[y] and all(dist[a, b] <= r for a, b in edges):
            assert dist[x, ref] <= 3*r and dist[y, ref] <= 3*r
            retained += w
    assert all_cycles == trace and retained*12 >= trace > 0
    projected = sum(k[x][y]*k2[x][ref]*k3[ref][y]
                    for x, y, ref in product(range(size), repeat=3))
    assert projected == sum(t*t for row in k3 for t in row)
    print(f"Kernel: {size} leaves, {len(sub)**6} restricted cycles, retained ratio {F(retained, trace)}")


def order(t, p, k):
    t %= p**k
    if not t:
        return k
    j = 0
    while t % p == 0:
        j += 1
        t //= p
    return j


def coordinate_orders(p, k):
    # Both displacements share the same x. Entries above k can vary on
    # extension to free digits. Include orders through 3k for stresses.
    n = p**k
    ords = [order(t, p, k) for t in range(n)]
    answer = {}
    for mask in product(range(2), repeat=3):
        # Residues for x of each order suffice by simultaneous unit scaling.
        a = [0] + [p**j for j in range(k)] if mask[0] else [0]
        b = range(n) if mask[1] else [0]
        c = range(n) if mask[2] else [0]
        pairs = set()
        for x in a:
            ys = {ords[(y-x) % n] for y in b}
            zs = {ords[(z-x) % n] for z in c}
            if k in ys:
                ys.update(range(k+1, 3*k+1))
            if k in zs:
                zs.update(range(k+1, 3*k+1))
            pairs.update(product(ys, zs))
        answer[mask] = pairs
    return answer


def pass_test(v, x, y, k):
    if x == y == 3:
        return v[0] == 0
    return v[0] == k if v[0] >= k else v[1] <= k


def changed_orders(p, k):
    opts = coordinate_orders(p, k)
    cases = Counter()
    for x, y, z in product(range(4), repeat=3):
        first = opts[tuple(int(bool(t & 1)) for t in (x, y, z))]
        second = opts[tuple(int(bool(t & 2)) for t in (x, y, z))]
        for (a, b), (c, d) in product(first, second):
            if a+c != b+d or a == b:
                continue
            if not (pass_test((a, c), x, y, k) and pass_test((b, d), x, z, k)):
                continue
            r = abs(a-b)
            assert 1 <= r <= k
            if not x:
                assert y and z
            else:
                e1 = min(k, max(a if x & 1 else 0, c if x & 2 else 0)) if x != y else 0
                e2 = min(k, max(b if x & 1 else 0, d if x & 2 else 0)) if x != z else 0
                assert r <= e1+e2
            cases[r] += 1
    assert set(cases) == set(range(1, k+1))
    print(f"Passing changes p={p}, k={k}: {dict(sorted(cases.items()))}")


def coordinate_fibers(p, k):
    # Clear the negative power of the multiplier in (7), then impose
    # the necessary congruence modulo p^k on coordinate residues.
    n = p**k
    cases = 0
    for r in range(-k, k+1):
        for unit in range(n):
            if unit % p == 0:
                continue
            b = pow(p, max(0, r))*unit % n
            a = (pow(p, max(0, -r))-b) % n
            ell = order(1-unit, p, k) if not r else 0
            by_x, by_y = Counter(), Counter()
            for x, y in product(range(n), repeat=2):
                if (a*x+b*y) % n == 0:
                    by_x[x] += 1
                    by_y[y] += 1
                    if not y:
                        assert order(x, p, k) >= k-ell
            assert max(by_x.values()) == p**max(r, 0)
            assert max(by_y.values()) == p**ell
            cases += 1
    print(f"Fixed-input congruences p={p}, k={k}: {cases} multipliers")


def rotations():
    # Primitive (a+ib)/(a-ib), with no two-factor or unit ambiguity.
    def power(a, b, sign):
        j = 0
        while (2*a+sign*b) % 5 == (2*b-sign*a) % 5 == 0:
            a, b = (2*a+sign*b)//5, (2*b-sign*a)//5
            j += 1
        return j

    candidates = []
    for a, b in product(range(1, 61), repeat=2):
        if gcd(a, b) != 1 or (a+b) % 2 == 0:
            continue
        j = power(a, b, 1) - power(a, b, -1)
        if j > 0:
            candidates.append((a, b, j))
    total = simultaneous = 0
    for i, (a, b, j) in enumerate(candidates):
        for c, d, l in candidates[:i]:
            sign_part = 5**min(j, l)
            f = 13**min(order(b, 13, 2), order(d, 13, 2))
            # f^2 <= q q' |u-u'|^2 / sign_part^2.
            assert (a*d-b*c) % (sign_part*f) == 0
            assert (sign_part*f)**2 <= 4*(a*d-b*c)**2
            total += 1
            simultaneous += f > 1
    assert simultaneous
    print(f"Spacing pairs with peeled 5-powers: {total}, also congruent to one at 13: {simultaneous}")


def exponents():
    assert 102*F(1, 100000) < F(1, 500)
    assert F(101, 100) + F(1, 250) <= F(102, 100)
    assert F(1, 500)+F(1, 250)+F(2, 100)+F(102, 10000) < F(5, 100)
    assert F(1, 100)+F(1, 250) < F(2, 100)
    assert F(51, 100)+F(1, 3) < F(85, 100)
    assert F(101, 100)-F(1, 3) <= F(68, 100)
    assert 51+max(51+68, 101) == 170
    # At scale 100 the two scores are nondecreasing in a,b and s,
    # so their minimum is maximized on a+b=101 and s+t=51.
    best, example = -1, None
    for a, s in product(range(102), range(52)):
        b, t = 101-a, 51-s
        val = min(s+t+max(0, b-s), 51+max(0, a-t))
        if val > best:
            best, example = val, (a, b, s, t)
    assert best <= 85
    print(f"Two directions in (12), scale 100: maximum {best} at {example}")


if __name__ == "__main__":
    clipping_check()
    kernel_check()
    for depth in (1, 2, 3):
        changed_orders(5, depth)
        coordinate_fibers(5, depth)
    rotations()
    exponents()
