"""Finite certificates and independent numerical stress tests. Python 3.9+."""
from itertools import combinations
from math import comb, factorial


def check(condition, context):
    if not condition:
        raise ArithmeticError(context)


def v(n):
    return (n & -n).bit_length() - 1 if n else float('inf')


def div_mod(n, d, bits):
    """Return n/d modulo 2**bits, allowing any odd part in d."""
    shift = v(d)
    check(v(n) >= shift, (n, d, bits))
    m = 1 << bits
    return ((n >> shift) * pow(d >> shift, -1, m)) % m


def pascal(n):
    row = [1]
    for _ in range(n):
        row = [x+y for x, y in zip(row + [0], [0] + row)]
    return row


def falling(x, k):
    p = 1
    for i in range(k):
        p *= x-i
    return p


def even():
    print('Even coefficients mod 32, i = 1 to 6')
    pairs = [(1, 4), (11, 12), (31, 28), (7, 28), (23, 28)]
    for q, pair in enumerate(pairs, 2):
        row = pascal(2**q - 1)
        out = []
        for i in range(1, 7):
            n = sum((x*x - 1)**i for x in row)
            out.append(div_mod(n, (1 << (q+2))*factorial(i), 5))
        print(q, out)
        check(out == list(pair) + [0]*4, (q, out))


def poly(x):
    # Ordinary coefficients modulo 2**16, low degree first.
    p = [0]*8
    f = [1]
    for i in range(1, 8):
        f = [a - (i-1)*b for a, b in zip([0]+f, f+[0])]
        c = div_mod(x * (x*x-1)**i, 2*factorial(i), 16)
        for j, y in enumerate(f):
            p[j] = (p[j] + c*y) % 65536
    return p


def odd():
    print('Odd base, ordinary coefficients, degrees 1 to 7')
    for q in (4, 5):
        row = pascal(2**q-1)
        polynomials = [poly(x if k % 2 == 0 else -x)
                       for k, x in enumerate(row)]

        def moment(weight):
            return [sum(weight(k)*p[i] for k, p in enumerate(polynomials))
                    % 65536 for i in range(1, 8)]

        def reduced(data, shift, bits):
            return [div_mod(a, 1 << shift, bits) for a in data]

        out = reduced(moment(lambda k: (-1)**k), 3*q - 3, 3)
        check(out == [3, 6] + [0]*5, (q, out))
        print('q =', q, 'alternating / 2^(3q-3) mod 8', out)
        if q == 5:
            bounds = []
            for j in range(8):
                data = moment(lambda k: falling(k, j))
                bound = min([16] + [v(a) for a in data])
                check(bound >= 7, (j, data))
                bounds.append(bound)
            print('Falling moments j = 0 to 7, minimum v2 capped at 16', bounds)
            for j, bits, a in ((1, 4, 2), (3, 2, 1), (4, 1, 0)):
                data = reduced(moment(lambda k: k**j), 7, bits)
                check(data == [a]+[0]*6, (j, data))
                print('Power', j, '/ 128 mod', 1 << bits, data)


def direct():
    # Each modular subtraction retains the exact number of guard bits
    # needed for the largest dyadic gap, plus a margin for all rows.
    bits = 200
    m = 1 << bits
    h = 1 << 127
    evens = list(range(0, 36, 2)) + [h, h+2, h+30, 3*h+30, 2**52+2]
    odds = [i+1 for i in evens]
    ce = co = 0
    prev = {}
    for q in range(1, 12):
        n = 2**q-1
        half = [comb(n, j) % m for j in range((n+1)//2)]
        f = {r: 2*sum(pow(x, r, m) for x in half) % m
             for r in evens + odds}
        if q >= 2:
            a, b = [(1, 4), (11, 12), (31, 28), (7, 28), (23, 28)][min(q, 6)-2]
            for r, t in combinations(evens, 2):
                d = r-t
                y = f[r]-f[t]
                check(bits >= v(d)+max(q+6, 2*q), (q, d))
                expected = (a + b*((r+t)//2-1)) % 32
                check(div_mod(y, d << (q+1), 5) == expected, (q, r, t))
                check(v(y - 2*(prev[r]-prev[t])) == v(d)+2*q-1, (q, r, t))
                ce += 1
        if q >= 4:
            for r, t in combinations(odds, 2):
                check(bits >= v(r-t)+3*q, (q, r, t))
                actual = div_mod(f[r]-f[t], (r-t) << (3*q-3), 3)
                check(actual == 3*(r+t-1) % 8, (q, r, t))
                co += 1
        prev = f
    print('Direct row/pair checks through q = 11')
    print(ce, 'even units and mixed differences,', co, 'odd units')
    print('All checks passed.')


if __name__ == '__main__':
    even()
    odd()
    direct()
