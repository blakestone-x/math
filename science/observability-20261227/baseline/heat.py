"""Steady thermal networks with the same measured dynamics. Run python3 heat.py.

Every hidden node emits one unit of heat, has unit capacity and has d
unit conductances to d distinct meters. Meters also have unit capacity.
Only the last d meters have ground links of conductance g. At zero meter
input this checks all steady equations with rational arithmetic. Matching
Gram matrices determine all measured dynamics by elimination, as proved
in the accompanying note. These finite tests do not prove the peak bound.
"""
from fractions import Fraction as F
from itertools import combinations


def require(cond, msg):
    if not cond:
        raise AssertionError(msg)


def incidence(d, hotter):
    """Rows are the measured neighbors of each hidden node."""
    n = (d-1)**2
    if hotter:
        labels = [tuple(range(d))] + [(i,) for i in range(d) for _ in range(d-2)]
    else:
        labels = list(combinations(range(d), 2))
        labels += [()] * (n - len(labels))
    require(len(labels) == n, 'hidden count')
    return [tuple(j if j in s else j + d for j in range(d)) for s in labels]


def gram(rows, d):
    h = [[0] * (2*d) for _ in range(2*d)]
    for row in rows:
        require(len(set(row)) == len(row) == d, 'row size')
        for i in row:
            for j in row:
                h[i][j] += 1
    return h


def equilibrium(rows, d, g):
    b = F(len(rows), d*g)
    y = [b + F(1, d-2)] * d + [b] * d
    x = [(1 + sum(y[i] for i in row)) / d for row in rows]
    residual = [F(0)] * d + [g * b] * d
    for v, row in zip(x, rows):
        require(sum(v-y[i] for i in row) == 1, 'hidden balance')
        for i in row:
            residual[i] += y[i]-v
    require(not any(residual), 'meter balance')
    return x, y


def markov_data(rows, d, g):
    """Build full thermal generator and exact measured outputs CA^j U.

    U has one channel per measured node and a common hidden-power channel.
    For a pair of N-dimensional models, equality through j = 2N-1
    suffices by Cayley-Hamilton on the block diagonal pair.
    """
    h = len(rows)
    n = h + 2*d
    a = [[0] * n for _ in range(n)]
    for i, row in enumerate(rows):
        for j in row:
            a[i][h+j] += 1
            a[h+j][i] += 1
            a[i][i] -= 1
            a[h+j][h+j] -= 1
    for j in range(h+d,n):
        a[j][j] -= g
    v = [[int(i == h+j) for j in range(2*d)] + [int(i<h)] for i in range(n)]
    output = []
    for _ in range(2*n):
        output.append(v[h:])
        v = [[sum(b*t for b,t in zip(row,column))
              for column in zip(*v)] for row in a]
    return output


def demo():
    for d in range(3, 25):
        a, b = [incidence(d, h) for h in (False, True)]
        require(gram(a, d) == gram(b, d), 'unequal response')
        require(max(len(set(r).intersection(b[0])) for r in a) == 2, 'overlap')
        for g in (1, 4, 1000, 1_000_000):
            x, y = equilibrium(a, d, g)
            u, v = equilibrium(b, d, g)
            require(y == v, 'meter mismatch')
            m, high = max(x+y), max(u+v)
            require(m == y[0] and high == m + F(1, d), 'peak formula')
            require(1 < high/m < 2-F(2, d), 'degree bound')
            if (d,g) == (3,4):
                require((m,high) == (F(4,3),F(5,3)), 'ten-node example')
                require(markov_data(a,d,g) == markov_data(b,d,g), 'dynamics')
                require(set(x).isdisjoint(u), 'one reading')
                require(min(abs(i-j) for i in x for j in u) == F(1,3), 'gap')
                require((high-m)/(high+m) == F(1,9), 'relative error')
                print('Exact dynamic response check passed for powers 0 to 19.')
                print('Ten nodes. Meter temperatures in both networks:', *y)
                print('Hidden A:', *x, '  Hidden B:', *u)
                print('Ratio:', high/m)
            if g == 1_000_000 and d in (3,4,8,16,24):
                print('d =', d, ' H =', len(a), ' g =', g, ' ratio =',
                      round(float(high/m), 8), ' supremum =', 2-F(2,d))
    print('All 88 exact pairs passed for d = 3 through 24.')


if __name__ == '__main__':
    demo()
