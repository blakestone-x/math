"""Exact series expansion and independent enumeration. Python 3.10+.

No transition tables or symbolic algebra are used here. Inputs are coefficient
lists in ascending order, also used by the symbolic verifier check.py.
"""
from collections import Counter
from fractions import Fraction
from itertools import product

if not __debug__:
    raise SystemExit("Enable assertions.")

P_NUM = (-2, 30, -171, 401, 162, -3037, 5570, 2077, -18894, 15476, 19290,
         -31777, -6671, 28075, 2847, -22013, 3038, 9736, -3437, -1492, 808, -4, -28)
P_DEN = (2, -24, 93, -26, -707, 1395, 1288, -6244, 2067, 11952, -11169,
         -10545, 17560, 2275, -13618, 3064, 5380, -2478, -906, 701, -2, -70, 12)
Q_NUM, Q_DEN = (0, 0, 2), (1, -2, -3)
B_NUM = (4, -26, 44, 19, -121, 102, -4, -15, -9, 4, 2)
B_DEN = (2, -6, -9, 21, 8, -27, -2, 13, 0, -2)
DELTA = (1, -4, 2, 0, 1)


def expand(num, den, n):
    out = []
    for i in range(n + 1):
        rhs = (num[i] if i < len(num) else 0) - sum(
            den[j]*out[i-j] for j in range(1, min(i+1, len(den))))
        out.append(Fraction(rhs, den[0]))
    return out


def formula(n):
    p = expand(P_NUM, P_DEN, n)
    q = expand(Q_NUM, Q_DEN, n)
    b = expand(B_NUM, B_DEN, n)
    # u = Delta^(-1/2) solves 2 Delta u' + Delta' u = 0.
    u = [1]
    for i in range(1, n+1):
        rhs = -sum((2*i-j)*DELTA[j]*u[i-j] for j in range(1, min(i+1, 5)))
        u.append(Fraction(rhs, 2*i))
    a = [p[i] + sum(b[j]*u[i-j] for j in range(i+1)) for i in range(n+1)]
    assert all(x.denominator == 1 for x in a+q)
    return list(map(int, a)), list(map(int, q))


def decode(h, v):
    """Construct a permutation directly from the two cut projections."""
    b, t = v.count('B'), v.count('T')
    n = b + t + len(h)
    values = {a: [] for a in 'LRC'}
    for i, a in enumerate(h):
        values[a].append(n-t-i)
    streams = {'B': iter(range(1, b+1)), 'T': iter(range(n-t+1, n+1)),
               'C': iter(values['C'])}
    return (*values['L'], *(next(streams[a]) for a in v), *values['R'])


def direct(n):
    out = set()
    for c in range(n+1):
        for hlen in range(c, n+1):
            vlen = n + c - hlen
            horizontal = [h for h in product("LRC", repeat=hlen) if h.count("C") == c]
            vertical = [v for v in product("BTC", repeat=vlen) if v.count("C") == c]
            for h, v in product(horizontal, vertical):
                out.add(decode(h, v))
    return Counter(sum(i == x for i, x in enumerate(p, 1)) for p in out)


def main():
    a, q = formula(100)
    print("n total direct counts for k = 4,...,n")
    for n in range(10):
        row = direct(n)
        print(n, sum(row.values()), *(row[k] for k in range(4, n+1)))
        for k in range(4, n+1):
            assert a[n-k] + k*q[n-k] == row[k]
    # The k >= 4 columns of ../../avoidance.txt through 13, followed by
    # the additional rows of ../certificate.txt at 14, 15 and 16.
    reference = [
        [1],
        [0, 1],
        [11, 0, 1],
        [28, 13, 0, 1],
        [125, 32, 15, 0, 1],
        [436, 139, 36, 17, 0, 1],
        [1615, 476, 153, 40, 19, 0, 1],
        [5634, 1737, 516, 167, 44, 21, 0, 1],
        [19931, 5998, 1859, 556, 181, 48, 23, 0, 1],
        [69096, 21025, 6362, 1981, 596, 195, 52, 25, 0, 1],
        [239893, 72376, 22119, 6726, 2103, 636, 209, 56, 27, 0, 1],
        [826762, 249735, 75656, 23213, 7090, 2225, 676, 223, 60, 29, 0, 1],
        [2845725, 856286, 259577, 78936, 24307, 7454, 2347, 716, 237, 64, 31, 0, 1],
    ]
    assert sum(map(len, reference)) == 91
    for n, row in enumerate(reference, 4):
        assert row == [a[n-k] + k*q[n-k] for k in range(4, n+1)]
    print("All 91 reference entries through length 16 agree.")
    for i in range(1, 101):
        assert 2*q[i] == 3**(i-1) - (-1)**(i-1)
    print("n [z^n]D_4 [z^n]D_5")
    for n in (13, 16, 20, 30, 50, 100):
        print(n, *(a[n-k] + k*q[n-k] for k in (4, 5)))


if __name__ == "__main__":
    main()
