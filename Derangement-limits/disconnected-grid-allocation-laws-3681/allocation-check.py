from fractions import Fraction as F
from itertools import permutations, product, combinations_with_replacement
from math import comb, factorial

def cuts(n, k):
    return combinations_with_replacement(range(n + 1), k - 1)

def gridded(n, mat):
    from bisect import bisect_right
    ans = 0
    for p in permutations(range(n)):
        for cx in cuts(n, len(mat[0])):
            for cy in cuts(n, len(mat)):
                last = {}
                for j, v in enumerate(p):
                    c, r = bisect_right(cx, j), bisect_right(cy, v)
                    s = mat[r][c]
                    if not s or ((r, c) in last and (v - last[r, c]) * s < 0):
                        break
                    last[r, c] = v
                else:
                    ans += 1
    return ans

square = ((1,1),(1,1))
middle = ((1,0,1),(0,-1,0),(1,0,1))
skinny = ((1,1),)
two = ((1,1,0),(0,0,-1))
a = [gridded(n,square) for n in range(6)]
b = [gridded(n,skinny) for n in range(6)]
assert a == [1,4,14,48,166,584]
assert b == [2**n for n in range(6)]
for n in range(6):
    assert gridded(n,middle) == sum(a[:n+1])
    assert gridded(n,two) == sum(b[:n+1])
    
yes = 0
for a in product(range(4), repeat=4):
    x = sorted(range(4), key=lambda j: (a[j]//2,j))
    y = sorted(range(4), key=lambda j: (a[j]%2,j))
    yes += [y.index(j)+1 for j in x] == [2,4,1,3]
assert yes == 10
t0 = F(yes, 4**4)

def poch(x, r):
    result = F(1)
    for i in range(r):
        result *= x+i
    return result

def moments(alpha):
    return alpha**4 / poch(4*alpha,4), 4*poch(alpha,4) / poch(4*alpha,4)
h = moments(F(1,2))
u = moments(F(1))
assert h == (F(1,1920),F(7,32))
assert u == (F(1,840),F(4,35))
d = lambda z: 24*z[0] + t0*z[1]
assert d(h) == F(431,20480) and d(u) == F(37,1120)
assert d(u)-d(h) == F(1719,143360)
assert F(3,2)**4 == F(81,16)
print("PASS: exact interleaved convolutions through n=5, 256 pattern assignments, rational moments")
