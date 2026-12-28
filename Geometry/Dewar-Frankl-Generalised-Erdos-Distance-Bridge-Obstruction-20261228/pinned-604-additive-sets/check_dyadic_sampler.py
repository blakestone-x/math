"""Exact finite checks for dyadic-sampler.md. Python 3.10+, standard library."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import product
from math import isqrt
from random import Random


def plus(*vectors):
    return tuple(map(sum, zip(*vectors)))


def scale(a, v):
    return tuple(a*x for x in v)


def difference(u, v):
    return plus(u, scale(-1, v))


def convolution(*vectors):
    out = vectors[0]
    q = len(out)
    for v in vectors[1:]:
        out = tuple(sum(a*v[(i-j) % q] for j, a in enumerate(out) if a)
                    for i in range(q))
    return out


def measure(q, samples):
    return tuple(Q(samples.count(i), len(samples)) for i in range(q))


def shift(h, t):
    return tuple(h[(i-t) % len(h)] for i in range(len(h)))


def averages(U, V):
    return [scale(Q(1, 2), plus(u, v)) for u, v in zip(U, V)]


def estimator(nu, F, U, V, C):
    D = averages(U, V)
    out = convolution(D[0], nu, nu)
    for i, c in enumerate(C):
        term = difference(convolution(U[i], V[i], c),
                          convolution(D[i+1], c, nu))
        out = plus(out, scale(-Q(1, 2**(i+1)), term))
    return convolution(out, F)


def expansion(nu, F, U, V, C):
    """Right side of (8), evaluated separately from the estimator."""
    D = [difference(d, nu) for d in averages(U, V)]
    out = scale(Q(1, 2**len(C)), convolution(D[-1], nu, nu))
    for i, c in enumerate(C):
        error = difference(c, nu)
        H = plus(convolution(difference(U[i], nu), difference(V[i], nu), c),
                 scale(2, convolution(D[i], error, nu)),
                 scale(-1, convolution(D[i+1], error, nu)))
        out = plus(out, scale(-Q(1, 2**(i+1)), H))
    return convolution(out, F)


def algebra():
    rng = Random(604)
    tests = 0
    for q in (5, 8, 13):
        B = [0, 1, 3]
        nu = measure(q, B)
        F = tuple(int(i in (0, 1, 4)) for i in range(q))
        f = convolution(nu, nu, nu, F)
        for R in (2, 5, 16):
            J = (R-1).bit_length()

            def draw(i):
                # ceil(R / sqrt(2^i)) using integers only.
                r = 1 + isqrt((R*R-1) // (2**i))
                assert (r-1)**2 * 2**i < R**2 <= r**2 * 2**i
                return measure(q, rng.choices(B, k=r))

            U = [draw(i) for i in range(J+1)]
            V = [draw(i) for i in range(J+1)]
            C = [draw(i) for i in range(J)]
            fz = estimator(nu, F, U, V, C)
            assert difference(fz, f) == expansion(nu, F, U, V, C)
            for t in range(q):
                u = [shift(b, 2**i*t) for i, b in enumerate(U)]
                v = [shift(b, 2**i*t) for i, b in enumerate(V)]
                c = [shift(b, (1-2**(i+1))*t) for i, b in enumerate(C)]
                assert estimator(nu, F, u, v, c) == shift(fz, t)
                tests += 1
            # Only the terminal batch should have any uncanceled linear term.
            for level in range(J+1):
                u = [nu] * (J+1)
                u[level] = measure(q, [0])
                e = difference(estimator(nu, F, u, [nu]*(J+1), [nu]*J), f)
                if level < J:
                    assert not any(e)
                else:
                    assert any(e)
                    expect = convolution(difference(u[level], nu), nu, nu, F)
                    assert e == scale(Q(1, 2**(J+1)), expect)
    print(f"identities: moduli 5,8,13; R=2,5,16; translations={tests}; "
          "all nonterminal linear terms cancel")


def quadratic():
    q, B = 7, [0, 1, 3]
    nu = measure(q, B)
    F = (1, 0, 0, 1, 1, 0, 1)
    r, s = 2, 3
    U = [difference(measure(q, z), nu) for z in product(B, repeat=r)]
    V = [difference(measure(q, z), nu) for z in product(B, repeat=s)]
    terms = [convolution(a, b, F) for a, b in product(U, V)]
    variances = []
    for values in zip(*terms):
        assert sum(values) == 0
        assert max(map(abs, values)) <= 1
        second = sum(a*a for a in values)/len(values)
        assert second <= Q(3, r*s)
        variances.append(second)
        # Here min(r,s)/2=1. On this entire interval, the two preceding
        # bounds and exp(x)<=1+x+x^2 for |x|<=1 imply (4) in the example.
    print(f"quadratic terms: sizes={r},{s}; pairs={len(terms)}; "
          f"largest second moment={max(variances)}")


def resampling():
    # Minimal batches to enumerate the whole orbit coupling for J=1.
    q, B = 7, [0, 1, 2]
    multipliers = (1, 1, -1, 2, 2)
    nu = measure(q, B)
    F = (0, 1, 0, 1, 0, 0, 0)
    f = convolution(nu, nu, nu, F)
    orbits = defaultdict(list)
    values = {}
    for z in product(B, repeat=len(multipliers)):
        key = tuple((v-a*z[0]) % q for v, a in zip(z, multipliers))
        orbits[key].append(z)
        u, v, c, up, vp = [measure(q, [b]) for b in z]
        values[z] = estimator(nu, F, [u, up], [v, vp], [c])
    assert tuple(sum(row)/len(values) for row in zip(*values.values())) == f
    left, right, mu = defaultdict(Q), defaultdict(Q), defaultdict(Q)
    pairs = 0
    for orbit in orbits.values():
        mass = Q(1, len(values)*len(orbit))
        for z, w in product(orbit, repeat=2):
            s = (w[0]-z[0]) % q
            assert all((v+a*s) % q == v2
                       for v, a, v2 in zip(z, multipliers, w))
            assert shift(values[z], s) == values[w]
            left[z] += mass
            right[w] += mass
            mu[s] += mass
            pairs += 1
    assert left == right and set(right.values()) == {Q(1, len(values))}
    assert len(mu) > 1 and all(mu[s] == mu[(-s) % q] for s in mu)
    assert mu[0] == Q(len(orbits), len(values))
    assert q*max(mu.values()) <= Q(q, len(B))**len(multipliers)
    print(f"resampling: tuples={len(values)}, orbits={len(orbits)}, "
          f"ordered pairs={pairs}, zero increment mass={mu[0]}")
    print("exact mean, both uniform marginals and symmetric increments pass")


def variation():
    q, B = 7, [0, 1, 3]
    nu = measure(q, B)
    triple = convolution(nu, nu, nu)
    law = convolution(triple, nu)
    best = [Q()] * q
    for F in product((0, 1), repeat=q):
        f = convolution(triple, F)
        for t in range(q):
            test = sum(f[(t-b) % q] - f[-b % q] for b in B) / len(B)
            direct = sum(law[s] * (F[(t-s) % q]-F[-s % q]) for s in range(q))
            assert test == direct
            best[t] = max(best[t], abs(test))
    for t in range(q):
        assert best[t] == sum(map(abs, difference(shift(law, t), law))) / 2
    print(f"total variation: tested {2**q} events at {q} shifts, "
          f"maximum discrepancy={max(best)}")


if __name__ == "__main__":
    algebra()
    quadratic()
    resampling()
    variation()
