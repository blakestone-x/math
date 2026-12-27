"""Exact examples for finite-degree.md and log-doubling.md. Python 3.10+."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product


def split():
    # beta_1 = 1+i. For p=1 mod 4 split into the two evaluations at roots of -1.
    points = list(product(range(-6, 7), repeat=2))
    n = singles = dual = generated = 0
    for p in [5, 13, 17, 29, 37, 41, 53]:
        roots = [x for x in range(p) if (x*x+1) % p == 0]
        assert len(roots) == 2 and all((1+x) % p for x in roots)
        for x, y in points:
            if not (x or y):
                continue
            n += 1
            mask = tuple((x+u*y) % p == 0 for u in roots)
            generates = x != y  # imag((x+iy)/(1+i)) != 0
            generated += generates
            if sum(mask) == 1:
                singles += 1
                assert generates
                # Every new difference carrying this support generates too.
                for a, b in points:
                    if (a, b) == (x, y):
                        continue
                    if tuple((a-x+u*(b-y)) % p == 0 for u in roots) == mask:
                        assert a-x != b-y
            dual += all(mask)
    assert dual and singles and generated < n
    print('Gaussian place checks:', n, 'single hits:', singles, 'double hits:', dual)


def cubic():
    # w a nonreal cube root of 2, t the real one. Coefficients of
    # |a+bw+cw^2|^2 in 1,t,t^2 are unique since t has degree three.
    radii = defaultdict(set)
    for a, b, c in product(range(-7, 8), repeat=3):
        if not (a or b or c):
            continue
        key = (a*a-2*b*c, 2*c*c-a*b, b*b-a*c)
        radii[key].add((a, b, c))
    for hits in radii.values():
        assert len(hits) == 2
        assert all(tuple(-x for x in v) in hits for v in hits)
    print('Nonreal cubic radii with only opposite vectors:', len(radii))


def numerical():
    checked = 0
    for cp in (1, 13, 10**4, 10**12):
        sig = F(1, 200*(cp+4))
        rho = F(1, 10**15)*F(1, 10**5)*sig
        assert 6*rho/100 < rho
        for p in (F(1), F('.02')):
            scale = sig * p / 10**5
            assert rho < scale*F('.003')
            assert scale*F('.005')+rho < scale*F('.006')
            assert F('.003') < F('.005') < F('.006') < F('.02') < F('.05')
            assert F('.45')-sig*(cp+F('.5')) > F('.4')
            nu = F(1, 10**4)*sig/10**8
            assert 6*nu/10**6 < nu/100
            assert F(1, 10**4)*sig*p*F('.003') > nu/100
            assert F(120, 300) < F(1, 2)
            assert F(20, 10**5) < F(1, 300)
            checked += 1
    # Smallest floor(j/3C) logs: total <= C L yields sum <= L/3.
    trials = 0
    for c in (1, 2, 3, 7, 10):
        for j in range(3*c, 201):
            costs = sorted(((i+2)**3+7) % 131 + 1 for i in range(j))
            assert 3*c*sum(costs[:j//(3*c)]) <= sum(costs)
            trials += 1
    print('Exponent profiles:', checked, 'small-factor selections:', trials)


if __name__ == '__main__':
    split()
    cubic()
    numerical()
    print('Finite examples only. No certification of asymptotics or external inputs.')
