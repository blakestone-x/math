"""Finite tests for low-prime-tests.md. Python 3.11+, standard library.

All checks except the final power calculation use rational arithmetic.
The last calculation checks the local power estimates numerically.
"""

from collections import Counter
from decimal import Decimal as D, localcontext
from fractions import Fraction as F
from itertools import product


if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def excludes(tie, side):
    return tie[side] and not tie[1-side]


def orders(p):
    # Differences on both sides of a matched pair of cells, through
    # two more digits. Remove order >= 2 on each side.
    patterns = Counter()
    for a, b in product(range(1, p*p), repeat=2):
        tie = (int(a % p == 0), int(b % p == 0))
        patterns[tie] += 1
    allowed = []
    for i in (0, 1):
        good = {v for v in patterns if not excludes(v, i)}
        assert len(good) == len(set(map(sum, good))) == 3
        allowed.append(good)
    # Choosing a different side per arm would break the argument.
    assert any(v != w and sum(v) == sum(w) for v in allowed[0] for w in allowed[1])
    assert patterns[1, 1] == (p-1)**2
    print("orders modulo", p*p, "multiplicities", sorted(patterns.items()))


def law(p, shift):
    out = Counter()
    for i in range(p):
        out[i, (i+shift) % p] += F(2, 3*p)
        out[i, (shift-i) % p] += F(1, 3*p)
    for j in (0, 1):
        for a in range(p):
            assert sum(w for x, w in out.items() if x[j] == a) == F(1, p)
    assert sum(out.values()) == 1 and len(out) < p*p
    return out


def average(table, row, col):
    return sum(v*row[x]*col[y] for (x, y), v in table.items())


def kernel(p, f, g, side):
    e = {(x, y): int(excludes((x[0] == y[0], x[1] == y[1]), side))
         for x in f for y in g}
    r = {x: sum(g[y]*e[x, y] for y in g) for x in f}
    s = {y: sum(f[x]*e[x, y] for x in f) for y in g}
    m = average(e, f, g)
    assert max([*r.values(), *s.values()]) <= F(1, p)
    assert len(set(r.values())) > 1 and len(set(s.values())) > 1
    K = {(x, y): (1-bad)*(1+r[x]+s[y]-m)/(1+F(8, p*p))
         for (x, y), bad in e.items()}
    assert all((K[z] == 0) == bool(e[z]) for z in e)
    for weights, rows in (
        (g, ([K[x, y] for y in g] for x in f)),
        (f, ([K[x, y] for x in f] for y in g)),
    ):
        for row in rows:
            mass = sum(w*v for w, v in zip(weights.values(), row))
            dev = sum(w*abs(v-1) for w, v in zip(weights.values(), row))
            assert 1-F(10, p*p) <= mass <= 1
            assert dev <= F(6, p)
    second = average({z: a*a for z, a in K.items()}, f, g)
    assert abs(second-(1+m))*p*p <= 32
    return K


def tables(p, f, g):
    K = [kernel(p, f, g, i) for i in (0, 1)]
    B = {z: (K[0][z]+K[1][z])/2 for z in K[0]}
    assert min(B.values()) > 0
    for x in f:
        u = sum(g[y] for y in g if (x[0] == y[0]) != (x[1] == y[1]))/2
        assert u <= F(1, p)
        # (5) at exponent 2, with c(2) = 1/2.
        moment = sum(w*B[x, y]**2 for y, w in g.items())
        assert abs(moment-(1+F(1, 2)*u))*p*p <= 32
    return K, B


def dependent():
    # At the second prime each history chooses its own graph shift.
    p, q = 5, 7
    f, g = law(p, 1), law(p, 2)
    first, B = tables(p, f, g)
    cache = {}
    total, mixed, cases = [F(0)]*4, F(0), 0
    for (x, y), value in B.items():
        pair = (x[0] % 2, 2+y[1] % 2)
        if pair not in cache:
            a, b = (law(q, offset) for offset in pair)
            K, C = tables(q, a, b)
            cache[pair] = a, b, K, C
        a, b, K, C = cache[pair]
        for (u, v), other in C.items():
            cases += 1
            vals = [first[i][x, y]*K[j][u, v] for i, j in product((0, 1), repeat=2)]
            assert sum(vals) == 4*value*other
            # A rectangle depending on both levels of each label.
            if (x[0]+u[1]) % 2 == 0 and (y[1]+v[0]) % 3 != 0:
                w = f[x]*g[y]*a[u]*b[v]
                mixed += w*value*other
                for i, z in enumerate(vals):
                    total[i] += w*z
    assert len(cache) == 4 and 0 < min(total) < mixed < max(total)
    assert sum(total) == 4*mixed
    print("dependent paths", cases, "second-level laws", len(cache))
    print("rectangle mass averaged over four common choices", mixed)
    print("best fixed choice", max(total))


def single_ties():
    # Measure the Hamming event counted in section 6 at a finite cutoff.
    primes = (5, 13, 17, 29, 37, 41, 53)
    raw, passing = [F(1)], [F(1)]
    words = 1
    for p in primes:
        a = F(p-1, p*p)
        words *= p*p
        for law, chance in ((raw, 2*a), (passing, a/(1-a))):
            law[:] = [x*(1-chance)+y*chance
                      for x, y in zip(law+[0], [0]+law)]
    assert sum(raw) == sum(passing) == 1
    normalizer = sum(v/2**j for j, v in enumerate(raw))
    for j, v in enumerate(raw):
        assert passing[j]*normalizer*2**j == v
    degree = words*sum(raw[:2])  # adjacency for at most one single tie
    assert degree.denominator == 1 and degree < words
    assert sum(passing[:2]) > sum(raw[:2])
    print("single-tie model, cutoff 1, degree", degree, "of", words)
    print("exact tilt identities", len(raw))


def powers():
    # Uniform independent coordinates on each local symbol. There are
    # two possible values of B, each the mean of the two side choices.
    with localcontext() as ctx:
        ctx.prec = 55
        p = D(1000000007)
        t = D(1)/128
        u = (p-1)/p**2
        a = (1+u)/(1+8/p**2)

        def moment(r):
            return (1-2*u)*a**r+2*u*(a/2)**r

        one = D(1)
        kappa = one-D(2).ln()
        b = D(2).ln()**2/2
        normalizer = moment(1-t)
        high = moment(1-t*t)/normalizer**(1+t)
        back = moment(1-2*t)/normalizer**2
        first = (kappa*t-high.ln()/u)/t**2
        second = back.ln()/u/t**2
        assert D(".95")*b < first < D("1.05")*b
        assert D("1.95")*b < second < D("2.05")*b
        assert high.ln() < moment(1+t).ln()
        print("numerical power check, t = 1/128")
        print("normalized saving", format(first/b, ".8f"), "limit 1")
        print("normalized return cost", format(second/b, ".8f"), "limit 2")
        print("denominator exponent", format(kappa/4, ".10f"))


if __name__ == "__main__":
    orders(5)
    dependent()
    single_ties()
    powers()
