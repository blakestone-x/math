"""Exact finite tests. Uses Python's standard library."""
from fractions import Fraction as F
from itertools import combinations_with_replacement, product
from math import prod

profiles = 0
for m in range(1, 10):
    for t in combinations_with_replacement(range(7), m):
        a = [F(v, 6) for v in t[::-1]] + [F(0)]
        if a[0] == 0:
            continue
        profiles += 1
        b = sum(a)/(3*m)
        h = [int(v//b) for v in a]
        count = [h[k-1]-h[k] for k in range(1, m+1)]
        size = sum((k+1)*v for k, v in enumerate(count))
        assert size == sum(h) and 2*m <= size <= 3*m
        assert all(0 <= b*sum(count[k:]) <= a[k] for k in range(m+1))
        c = [a[k-1]-a[k] for k in range(1, m+1)]
        first = sum((k+1)*v for k, v in enumerate(c))
        second = sum((k+1)**2*v for k, v in enumerate(c))
        assert first == sum(a)
        assert second == sum((2*k+1)*v for k, v in enumerate(a))
        angular = sum((k+1)*v for k, v in enumerate(a))
        assert angular <= second <= 2*angular
print(profiles, "nonzero profiles passed both exact moment identities and all parity budgets")

# All Boolean inputs and all proper monomials via the Walsh transform.
for parts in ((1,), (1, 2), (1, 1, 2, 4), (1, 2, 3, 5)):
    length = sum(parts)
    vals = []
    for bits in product((1, -1), repeat=length):
        blocks = []
        start = 0
        for k in parts:
            blocks.append(prod(bits[start:start+k]))
            start += k
        assert prod(blocks) == prod(bits)
        # Real part of i^{-K} exp(i pi sum(blocks)/2).
        phase = (sum(blocks)-len(parts)) % 4
        vals.append((1, 0, -1, 0)[phase])
    for i in range(length):
        for j in range(len(vals)):
            if not j & (1 << i):
                other = j | (1 << i)
                vals[j], vals[other] = vals[j]+vals[other], vals[j]-vals[other]
    assert vals == [0]*((1 << length)-1) + [1 << length]
print("Full Walsh spectra verified for 1, 3, 8 and 11 bits")

def lin(x, y, t=1):
    return [[a+t*b for a, b in zip(r, s)] for r, s in zip(x, y)]

def mul(x, y):
    return [[sum(a*b for a, b in zip(r, s)) for s in zip(*y)] for r in x]

def fun(x):
    return lin(mul(mul(x, x), x), x, -2)

s, t = [[1, 2], [2, 0]], [[-1, -2], [-2, 3]]
assert mul(s, t) != mul(t, s)
for m in (1, 2, 5, 12):
    n = 4+m
    x = [[F(0)]*n for _ in range(n)]
    for i, j in product(range(2), repeat=2):
        x[i][j] = x[n-2+i][n-2+j] = F(s[i][j]+t[i][j], 2)
        x[i][n-2+j] = x[n-2+i][j] = F(s[i][j]-t[i][j], 2)
    assert all(x[i][j] == 0 for i in range(n) for j in range(n) if 0 < abs(i-j) <= m)
    gx = fun(x)
    actual = [row[-2:] for row in gx[:2]]
    assert actual == [[F(v, 2) for v in row] for row in lin(fun(s), fun(t), -1)]
print("Band tests passed at four prescribed widths for a noncommuting pair")
