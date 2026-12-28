"""Finite identities for one-sided-chain.md. No asymptotic claims are tested."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from random import Random


def constants():
    a, tau, eta = F(1, 8), F(1, 16), F(1, 10**5)
    assert 2 * a < F(1, 2)
    for lam, c in ((eta, F(5, 1000)), (F(1, 100), F(99, 100))):
        extra = 2 * lam + 2 * eta
        assert extra - c / 32 < 0
        assert extra + (1-c) / 32 < F(4, 100)
    assert F(5, 100) < tau
    print('Exponent margins verified for both witnesses')


def subgroups(p):
    zero = [(0, 0)]
    full = list(product(range(p), repeat=2))
    rows = [[(x, x*t % p) for x in range(p)] for t in range(p)]
    return [zero, full, [(0, x) for x in range(p)]] + rows


def lifted_counts(p, x, y, r, swap):
    # u = (p^r,1/p^r) on split sides, with a possible exchange.
    # Only the expanding coordinate needs extra digits. Count one
    # complete cycle of the y extension relative to the fixed pin.
    b = p**r
    i, j = (1, 0) if swap else (0, 1)
    out = Counter()
    for t in range(b):
        shifted = y[j] - x[j] + p*t
        if shifted % b == 0:
            z = [0, 0]
            z[i] = (x[i] + b*(y[i]-x[i])) % p
            z[j] = (x[j]+shifted//b) % p
            out[tuple(z)] += 1
    return out


def jacobians():
    p = 5
    points = list(product(range(p), repeat=2))
    count = fixed = strict = 0
    for r, swap in product((1, 2), (0, 1)):
        b = p**r
        vals = {(x, y): lifted_counts(p, x, y, r, swap)
                for x, y in product(points, repeat=2)}
        for y, z in product(points, repeat=2):
            assert sum(vals[x, y][z] for x in points) == 1
            count += 1
        for Y, Z in product(subgroups(p), repeat=2):
            if len(Y) != len(Z):
                continue
            if len({y[0] for y in Y}) != len({z[0] for z in Z}):
                continue
            for x in points:
                total = sum(vals[x, y][z] for y in Y for z in Z)
                assert F(total, b*len(Y)) <= F(1, b)
                strict += total < len(Y)
                fixed += 1
    print('Fixed target Jacobians', count, 'fixed pin coset bounds', fixed,
          'strict', strict)


def stability():
    # Verify the overlap-to-translation inequality in section 4.
    q = 5
    count = strong = 0
    for masses in product(range(6), repeat=q):
        n = sum(masses)
        if not n:
            continue
        d = [sum(abs(masses[i]-masses[(i+t) % q]) for i in range(q))
             for t in range(q)]
        minimum = min(sum(masses[i]*d[i-x] for i in range(q)) for x in range(q))
        for t in range(q):
            if d[t] < n:
                assert d[t]*n <= 4*minimum
                count += 1
                strong += 0 < d[t] < n
    print('Overlap inequalities', count, 'nontrivial', strong)


def witnesses():
    # The path of marked levels gets a fixed fraction of the logarithmic
    # cost, so one can choose a single witness even with overlaps.
    examples = 0
    both = (0, 0)
    for labels in product(range(1, 8), repeat=4):
        for weights in ((1, 2, 3, 4), (1, 1000, 1, 3), (503, 1, 1, 1)):
            E = sum(c for z, c in zip(labels, weights) if z & 6)
            scores = [sum(c for z, c in zip(labels, weights) if z & bit)
                      for bit in (1, 2, 4)]
            total = sum(weights)
            if 100*E >= total:
                assert 200*max(scores[1:]) >= total
                both = (both[0]+1, both[1])
            else:
                assert 100*scores[0] >= 99*total
                both = (both[0], both[1]+1)
            examples += 1
    assert min(both) > 0
    print('Support allocations', examples, 'second endpoint / pin', both)


def random_path_check():
    # Conditional cores for a toy model. Calculate a fixed endpoint
    # importance correction directly with rational probabilities.
    h = 3
    rng = Random(89)
    checks = 0
    for _ in range(20):
        branches = {(i, x, y): tuple(rng.randint(1, 5) for _ in range(3))
                    for i in range(h) for x in range(3) for y in range(3)}
        original = Counter()
        changed = Counter()

        def walk(i, X, Y, a, b, c):
            if i == h:
                original[Y] += a
                changed[Y] += b*c
                return
            xd = branches[i, X[-1], 0]
            yd = branches[i, 1, Y[-1]]
            for y in range(3):
                u = F(yd[y], sum(yd))
                masses = [F(w, sum(xd))*F(3, 2)*(x != y)
                          for x, w in enumerate(xd)]
                B = sum(masses)
                for x in range(3):
                    if masses[x]:
                        walk(i+1, X+(x,), Y+(y,), a*u*masses[x],
                             b*u*masses[x]/B, c*B)
        walk(0, (0,), (0,), F(1), F(1), F(1))
        assert original == changed
        checks += len(original)
    print('Conditional probability kernel checks', checks)


def chain():
    # Scaled-down symbol model for section 7. The first symbol has two
    # colors, wide has four symbols, narrow has two in the same alphabet.
    words = [(0,), (1,)]
    wide, narrow = range(4), range(2)
    for i in range(2):
        nxt = []
        for w in words:
            aa, bb = (wide, narrow) if w[-1] % 2 == 0 else (narrow, wide)
            nxt.extend(w+(x,y) for x in aa for y in bb)
        words = nxt
    assert len(words) == 2*8**2
    for j in range(1, 5):
        levels = Counter(w[:j] for w in words)
        trans = Counter(w[:j+1] for w in words)
        probs = {F(v, levels[s[:-1]]) for s, v in trans.items()}
        assert probs == {F(1, 2), F(1, 4)}
    checks = 0
    for mask in range(1, 16):
        first = tuple(j for j in range(5) if mask >> j & 1)
        second = tuple(j for j in range(5) if j not in first)
        A = {tuple(w[i] for i in first) for w in words}
        B = {tuple(w[i] for i in second) for w in words}
        assert len(A)*len(B) > len(words)
        checks += 1
    print('Coupled labels', len(words), 'strict bipartitions', checks)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Use assertions for these checks')
    constants()
    jacobians()
    stability()
    witnesses()
    random_path_check()
    chain()
    print('PASS')
