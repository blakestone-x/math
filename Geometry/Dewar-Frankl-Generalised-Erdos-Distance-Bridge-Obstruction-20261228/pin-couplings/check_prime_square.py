"""Rational checks for prime-square.md. Run with Python 3.10+ and assertions."""

from collections import Counter
from fractions import Fraction as F
from itertools import product
from math import isqrt, prod
from random import Random

if not __debug__:
    raise RuntimeError("run with assertions enabled")


def weights(p):
    w = [F(1, 1+isqrt(j**3-1)) for j in range(1, p+1)]
    return [x/sum(w) for x in w]


def chi(x):
    return x+x*x/4


def coeff(s):
    return [x-chi(y) for x, y in zip(s, s[1:])]


def score_parameters():
    # Exercise the interpolation, including nonzero slack on every level.
    # Upper cell masses use the largest choice down a single path.
    cases = cells = 0
    for p, k in product((5, 13, 17), range(1, 6)):
        b = weights(p)
        assert b[0] >= F(1, 3)
        laws = []
        for a in (F(0), F(1, 4), F(1, 2)):
            for r in (F(0), F(1, 2), F(3, 4)):
                s = [F(1)]+[a*r**i for i in range(k)]+[F(0)]
                c = coeff(s)
                assert min(c) >= 0 and sum(c) <= 1 and c[0] >= F(7, 16)
                laws.append(s)
                for j in range(k+1):
                    masses = [b[0]**min(i, j)/p**max(0, j-i) for i in range(k+1)]
                    actual = sum(u*v for u, v in zip(c, masses))
                    telescope = masses[0]
                    for i in range(1, k+1):
                        slope = masses[i]-masses[i-1]*(1+s[i]/2)
                        assert (slope > 0) == (i <= j)
                        telescope += ((masses[i]-masses[i-1])*s[i]
                                      -masses[i-1]*s[i]**2/4)
                    assert telescope == actual
                    if j == 0:
                        assert actual <= 1-s[1]**2/4
                    if j == 1:
                        assert actual <= b[0]/2+F(7, 16*p)-b[0]*s[2]**2/4
                    cells += 1
        for s, t in product(laws, repeat=2):
            for a in (F(1, 13), F(1, 2), F(3, 4)):
                u = [(1-a)*x+a*y for x, y in zip(s, t)]
                for j, (x, y, z) in enumerate(zip(coeff(s), coeff(t), coeff(u))):
                    assert z-(1-a)*x-a*y == a*(1-a)*(s[j+1]-t[j+1])**2/4
                    assert z >= 0
                cases += 1
    print("hierarchy interpolations", cases, "cell bounds", cells)


def tree_tail():
    # Optimal assignment of product weights to a general objective v.
    # Sampling integer v and arbitrary exceptional sets also tests ties.
    rng = Random(1703)
    cases = detours = 0
    p = 5
    b = weights(p)
    for k in (1, 2, 3, 4):
        for _ in range(8):
            v = [rng.randrange(20) for _ in range(p**k)]
            h = [F(1)]*len(v)
            ranks = [[] for _ in v]

            def visit(indices, depth):
                if depth == k:
                    return v[indices[0]]
                parts = [indices[a::p] for a in range(p)]
                sub = [visit(child, depth+1) for child in parts]
                order = sorted(range(p), key=lambda a: -sub[a])
                for rank, a in enumerate(order):
                    for i in parts[a]:
                        h[i] *= b[rank]
                        ranks[i].append(rank)
                return sum(sub[a]*w for a, w in zip(order, b))

            optimum = visit(list(range(len(v))), 0)
            assert sum(h) == 1 and sum(x*y for x, y in zip(h, v)) == optimum
            for m in range(p):
                excluded = rng.sample(range(len(v)), m)
                tail = optimum-sum(h[i]*v[i] for i in excluded)
                for i, a in enumerate(v):
                    if i not in excluded:
                        assert tail >= b[m]**k*a
                        detours += max(ranks[i]) > m
                        cases += 1
    assert 0 < detours < cases
    print("tree tail inequalities", cases, "paths leaving top ranks", detours)


def clip(prob, p):
    return F(1) if prob == 1 else min(F(1), F(p-1, p)/(1-prob))


def kernel(a, b, i, j):
    p = len(a)
    return F(p, p-1)*clip(b[i], p)*clip(a[j], p)*(i != j)


def clipping():
    tests = transfers = positive = 0
    for p in (5, 13, 17):
        u = [F(1, p)]*p
        v = u[:]
        v[0] += F(1, 3*p)
        v[1] -= F(1, 3*p)
        w = weights(p)
        for a, b in product((u, v, v[::-1]), repeat=2):
            for j in range(p):
                assert sum(a[i]*kernel(a, b, i, j) for i in range(p)) <= 1
                tests += 1
        # True optimizing values on a depth-one uniform cell at k=2.
        # The competitor uses the maximum first cell and puts minimum
        # conditional mass on the digit excluded by the fixed endpoint.
        gamma = w[0]/2+F(7, 16*p)
        for d in (F(0), F(1, 2*p), F(1, p), F(1, 4)):
            c = coeff([F(1), F(1, 2), d, F(0)])
            z = [(c[0]/p+c[1]*w[0]+p*c[2]*w[0]*x)/gamma for x in w]
            assert sum(z)/p == 1-d**2*w[0]/(4*gamma)
            for a, b in product((u,), (u, v, v[::-1])):
                for j in range(p):
                    actual = sum(a[i]*kernel(a, b, i, j)*z[i] for i in range(p))
                    # Worst case for the increment drops no mass from
                    # the positive d term and uses b0 <= 1/p.
                    assert actual <= 1+(d/(p-1)-d*d/4)*w[0]/gamma
                    assert actual <= 1+w[0]/(gamma*(p-1)**2)
                    positive += actual > 1
                    transfers += 1
    assert positive
    print("clipped rows", tests, "cell transfers", transfers,
          "positive errors", positive)


def orders_and_tests():
    changes = moving = excluded = 0
    p = 5
    for k in range(1, 5):
        for j in range(k+1):
            # Translate pin center to zero. A pair with equal centers
            # has order j by the test, otherwise use the first mismatch.
            centers = range(p**j)
            orders = {c: next((r for r in range(j) if c % p**(r+1)), j)
                      for c in centers}
            for a, b in product(centers, repeat=2):
                h, l = orders[a], orders[b]
                if l >= h:
                    continue
                assert l < j and a % p**(l+1) == 0 and b % p**(l+1)
                moving += h == j < k
                changes += 1
            if j == k or k > 3:
                continue
            q = p**k
            # Matched cosets of depth j, with one projection varied.
            cell = range(1 % p**j, q, p**j)
            for u in (2, 3, p+2):
                counts = [Counter() for _ in range(3)]
                for x, y in product(cell, repeat=2):
                    z = (x+u*(y-x)) % q
                    assert z in cell
                    if (y-x) % p**(j+1) == 0:
                        for c, value in zip(counts, (x, y, z)):
                            c[value] += 1
                        excluded += 1
                assert all(all(c[i]*p == len(cell) for i in cell) for c in counts)
    assert moving
    print("ordered center changes", changes, "moving cells", moving,
          "conditional exclusions", excluded)


def prefixes():
    # L is the normalized exclusion of two equal uniform prefix digits.
    # Each prefix predicts at most one tail class. Within a prefix pair
    # allow the sharp common-uniform coupling, with success min(a,b).
    p = 5
    n = 3*p
    labels = range(n)
    u = [F(1, p)]*p
    L = [[kernel(u, u, i % p, j % p) for j in labels] for i in labels]
    L2 = [[sum(L[i][l]*L[l][j] for l in labels)/n for j in labels] for i in labels]
    row8 = max(sum(x**8 for x in row)/n for row in L2)
    assert all(sum(row) == n for row in L)
    rng = Random(604)
    cases = strict = 0
    for width in (2, 3, 5, 7):
        for _ in range(10):
            b = [rng.randrange(width) for _ in labels]
            a = [F(rng.randint(0, 10), 10) for _ in labels]
            mu = [sum(a[i] for i in labels if b[i] == r)/n for r in range(width)]
            eta = max(mu)
            assert eta > 0 and sum(mu) <= 1
            cost = independent = composed = F(0)
            for i, j in product(labels, repeat=2):
                if b[i] == b[j]:
                    cost += L[i][j]*min(a[i], a[j])/n**2
                    independent += L[i][j]*a[i]*a[j]/n**2
                    composed += L2[i][j]*a[i]*a[j]/n**2
            assert cost**2 <= independent and independent**2 <= composed
            assert composed**8 <= row8*eta**7
            assert cost**32 <= row8*eta**7
            strict += cost > independent
            cases += 1
    assert strict
    # At k=2,r=1, agreeing centers allow an arbitrary relation on
    # second digits from forcing the first digit of the output.
    for p in (5, 13):
        for target in range(p):
            rows, cols = Counter(), Counter()
            for x, y in product(range(p), repeat=2):
                if (2*(y-x)-target) % p == 0:
                    rows[x] += 1
                    cols[y] += 1
            assert all(rows[t] == cols[t] == 1 for t in range(p))
    print("prefix coupling estimates", cases, "above independence", strict)


def one_level(a, b, q):
    # exp L_(1/q), exp(2C) at log(a),log(b).
    return 1+((a+b)/2-1)/q, (1+a)*(1+b)/4


def orientation():
    rng = Random(2026)
    sequences = plus = minus = fired = 0
    for q in (4, 8):
        # 2*q^2 log 2 exceeds the allowed threshold q^2.
        threshold = 2*q*q
        values = (-4*threshold, -threshold, -3, 0, 1, 2, threshold, 3*threshold)
        for trial in range(51):
            if trial == 0:
                # Many individually modest negative terms can favor the
                # smaller parameter even in the preferred orientation.
                ds = [(10*threshold, 0)]+[(-3, -3)]*80
            else:
                ds = [(rng.choice(values), rng.choice(values)) for _ in range(4)]

            def factors(q0, sign):
                vals = [one_level(F(2)**(sign*a), F(2)**(sign*b), q0) for a, b in ds]
                return prod(x for x, y in vals), prod(y for x, y in vals)

            f, c = factors(q, 1)
            g, d = factors(q, -1)
            assert f**q >= c and g**q >= d and c*d >= 1
            assert f*g <= (c*d)**4
            if f**(2*q)*d < g**(2*q)*c:
                ds = [(-a, -b) for a, b in ds]
                f, c, g, d = g, d, f, c
            assert f**(2*q)*d >= g**(2*q)*c
            assert f**(2*q) >= c*d
            l, _ = factors(q**3, 1)
            D = max(f, l)
            up = sum(max(a, b) for a, b in ds if max(a, b) >= threshold)
            down = sum(-min(a, b) for a, b in ds if -min(a, b) >= threshold)
            assert D**q >= 2**((q-3)*down)
            assert D**(q+8) >= 2**((q-2)*up)
            plus += up > 0
            minus += down > 0
            fired += l > f
            sequences += 1
    assert plus and minus and fired
    print("oriented sequences", sequences, "large positive", plus,
          "large negative", minus, "second parameter larger", fired)


if __name__ == "__main__":
    score_parameters()
    tree_tail()
    clipping()
    orders_and_tests()
    prefixes()
    orientation()
