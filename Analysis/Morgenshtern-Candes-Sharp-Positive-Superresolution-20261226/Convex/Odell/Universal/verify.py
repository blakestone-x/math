"""Finite checks for the clipping and coding lemmas. Standard library only."""
from fractions import Fraction as F
from itertools import product


def stop(endpoint, k):
    # Enumerate every independent sequence of lower, central, upper readings.
    # Merge equal residuals, retaining multiplicities.
    def tail(j):
        return F(1, 2 ** (j*j + 2*j if endpoint else j))

    states = {}
    for i in range(-32, 33):
        states[F(i, 32)*(1-tail(k))] = 1
    for j in range(1, k+1):
        weight = tail(j-1)-tail(j)
        bound = 3*tail(j+1) if endpoint else F(2, 2**(2*j+8))
        nxt = {}
        for old, count in states.items():
            for e in ((-bound, 0, bound) if j < k else (0,)):
                contribution = min(weight, max(-weight, old+e))
                new = old-contribution
                assert abs(new) <= max(0, abs(old)-weight, abs(e))
                assert abs(new) <= tail(j)-tail(k)
                nxt[new] = nxt.get(new, 0) + count
        states = nxt
    assert states == {0: 65*3**(k-1)}
    return states[0]


def records():
    # Check omitted runs and the only two allowed sources of a change.
    # Timing compressed for a finite exhaustive model. Labels are single bits.
    j, t, cutoff, horizon = 2, (3, 4), (5, 6), 10

    def read(path, k):
        return tuple(("exact", i) if i == k else
                     (min(k, t[i-1]), path[min(k, cutoff[i-1])-1])
                     for i in range(1, j+1))

    checks = 0
    for path in product(range(2), repeat=horizon):
        times = [n for n in range(j, horizon+1)
                 if n <= t[-1] or path[n-1] != path[n-2]]
        for k in range(j, horizon+1):
            for a, b in zip(times, times[1:]):
                if k < b or b > cutoff[-1]:
                    assert read(path, min(k, a)) == read(path, k)
                    checks += 1
            assert read(path, min(k, times[-1])) == read(path, k)
            checks += 1
    return checks


def brackets():
    # Independent rational bracketing recovers every finite linear test.
    cases = 0
    for vector in product((F(-5, 7), F(0), F(2, 5), F(1)), repeat=4):
        choices = []
        for value in vector:
            lo = F((value*8).__floor__(), 8)
            prob = 8*(value-lo)
            choices.append([(lo, 1-prob), (lo+F(1, 8), prob)] if prob else [(lo, 1)])
        masses = {}
        for values in product(*choices):
            point, weights = zip(*values)
            mass = F(1)
            for w in weights:
                mass *= w
            masses[point] = mass
        assert sum(masses.values()) == 1
        for i in range(4):
            assert sum(p[i]*w for p, w in masses.items()) == vector[i]
        cases += 1
    return cases


for mode in (False, True):
    print("superexponential" if mode else "dyadic",
          "finite stopping paths, through length 16",
          sum(stop(mode, k) for k in range(1, 17)))
print("unchanged readings checked", records())
print("bracketed vectors", brackets())


def multiple():
    # Check the gain construction exactly in dimensions d=m^2.
    total = 0
    for m in (1, 2, 4, 8):
        c = 4*m
        lam0 = F(1, 4*m)
        delta = F(1, 32*m*m)
        beta = delta*lam0/4
        assert beta**2 <= delta/(4*c)
        for a in (F(0), F(1, 512), F(1, 2), F(1)):
            for coordinate in (F(i, 32) for i in range(-32, 33)):
                xi = a*coordinate
                lim = max(-a, min(a, 2*m*xi))
                for eps in (F(1), F(1, 3), F(1, 17)):
                    for b in (F(1, 2**k) for k in range(12)):
                        threshold = min(lam0, b/(2*c*a)) if a else lam0
                        sigma = lam0
                        while sigma > threshold:
                            sigma /= 2
                        lam = sigma*eps
                        assert threshold/2 < sigma <= threshold
                        assert abs(lim-c*lam**2*xi) <= (1-lam**2)*a
                        gain = a+delta*(sigma*b-c*sigma**2*a)
                        assert gain**2 >= a**2+(beta*b)**2
                        total += 1
    return total


print("Hilbert multiplicity tests", multiple())
