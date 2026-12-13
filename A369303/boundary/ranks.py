"""Rank estimates. Python 3.10+, exact arithmetic. Run via verify.py."""
from fractions import Fraction as Q
from functools import cache
from itertools import product


@cache
def avoid(m, s, dd, prev=0, base=10):
    """Number of suffixes avoiding s pairs, including a possible join."""
    a, b = 1, int(prev)
    for _ in range(m):
        a, b = base*a-b, s*a-dd*b
    return a


@cache
def biases():
    """Eta[j][m] for strips reached by at least j current cutoffs.

    OLD K is nonempty. If the current singleton reaches the strip,
    or a prefix already gives the required current hit, subtract nothing.
    """
    eta = [[Q() for _ in range(17)] for _ in range(11)]
    for k in range(1, 10):
        for s in range(k, 10):
            for d, p, subtract in product(range(1, 10), range(10), range(2)):
                previous = 1-subtract
                for m in range(1, 17):
                    n = (avoid(m, k, d<=k, 0<p<=k)
                         - subtract*avoid(m, s, d<=s, 0<p<=s))
                    assert n >= 9*previous
                    if n:
                        j = s if subtract else 10
                        eta[j][m] = max(eta[j][m], 1-Q(9*previous, n))
                    previous = n
    for j in range(9, 1, -1):
        for m in range(1, 17):
            eta[j][m] = max(eta[j][m], eta[j+1][m])
    return eta


def check_bias():
    e = biases()
    error = 10000 + 360*sum(10**m*max(Q(), *(e[j][m]-e[j][16]
                              for j in range(2, 11))) for m in range(1, 16))
    assert error < 10**16
    print('bias excess incl. margins <', int(error)+1)
    for j in range(2, 11):
        print('  rank', j, 'eta', e[j][16])


@cache
def rho(b, i, r):
    if r <= i:
        eta = sum(biases()[j][16] for j in range(i+1, 11))/(10-i)
        return 1-(10-i)*(1-eta)/9
    if b <= 5:
        # Four-digit bias bound in ../symbolic. Here dd is guaranteed.
        return Q(1000*i, 10000-108*(b+1))
    return Q(i, 9)


@cache
def hit(j, s, dd):
    return 1-Q(avoid(j, s, dd), 10**j)


@cache
def weight(b, i, r, s, j):
    if j == 0:
        return Q()
    p = hit(j, s, r<=s)
    z = hit(j-1, s, r<=s)
    outside = (10-i)*z/10 if r<=i else p-i*z/10
    return p + outside/rho(b, i, r)


@cache
def error(b, i, r, s, j):
    if j == 0:
        return Q()
    return (error(b, i, r, s, j-1)
            + 10**j*(weight(b, i, r, s, j)-weight(b, i, r, s, j-1)))


def ranks(b, pct, r, slack=0):
    """Return upper bounds through rank b+1. r is the position of dd."""
    D = [0]
    for i in range(1, b+1):
        eps = 10**16+3 if r<=i else 40*10**4+3
        options = []
        for j in range(10, 29):
            a = weight(b, i, r, i, j)
            if a <= Q(10000, pct):
                continue
            cost = error(b, i, r, i, j) + eps/rho(b, i, r) + slack
            c = a
            for h in range(i-1, 0, -1):
                term, c = min(((c-x)*D[h]+error(b, i, r, h, v), x)
                              for v in range(j+1)
                              if (x := weight(b, i, r, h, v)) <= c)
                cost += term
            options.append(cost/(a-Q(10000, pct)))
        D.append(int(min(options)))
    return D


def holes(D, m):
    assert D == sorted(D)
    ans = Q()
    for i in range(1, len(D)):
        f = Q(avoid(m, i, 1), 10**m)
        assert f >= Q(avoid(m, i, 0), 10**m)
        ans += f*(D[i]-D[i-1])+10**m
    return min(D[-1], int(ans))


def check_row(b, pct, m, cap):
    cases = range(1, b+2) if b>=7 else [b+1]
    D = [max(z) for z in zip(*(ranks(b, pct, r) for r in cases))]
    val = holes(D, m) if m else D[-1]
    print('  b', b, 'beta times 10000', pct, 'D', *D)
    print('   ', 'hole' if m else 'distance', 'bound', val, '<', cap)
    assert val < cap
