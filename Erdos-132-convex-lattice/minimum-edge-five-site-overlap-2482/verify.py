"""Auxiliary exact checks for the shortest-edge direct-overlap bound."""
from fractions import Fraction as F
from itertools import combinations, permutations
from collections import Counter


def packing_upper(t):
    return 1 + F(11, 7)*t + F(1100, 7*173)*t*t


assert F(173, 100)**2 < 3
assert packing_upper(F(73, 20)) == F(228117, 12110) < 19
assert packing_upper(3) == F(16820, 1211) < 14
assert F(11, 5)**2 < 5
assert F(73, 20)**2*F(4, 5) > 9
print("Packing upper bounds:", packing_upper(F(73, 20)), packing_upper(3))


def cauchy(n, m, h):
    return m*((F((n-2)**2, h)-2)*m-(n-4))


rational = [cauchy(20, 40, 130), cauchy(19, 40, 118), cauchy(19, 56, 126)]
assert rational == [F(1920, 13), F(14000, 118), F(10192, 126)]
assert min(rational) > 60
print("Cauchy minima:", *(str(q) for q in rational))

for k in range(1, 8):
    slots = [int(i == 1) + int(j == 1)
             for i in range(1, 10) for j in range(1, 10)
             if not (min(i, j) <= k and max(i, j) >= 8)
             if not (min(i, j) == 1 and k < max(i, j) <= 7)
             for side in (-1, 1)]
    assert len(slots) == 134 - 4*k
    assert slots.count(2) == 2 and slots.count(1) == 4*(k-1)
    if k not in (2, 3):
        continue
    step = {2: 4, 3: 2}[k]
    us = [5 + step*w for w in slots]
    penalty = sum(u*(u+1) for u in us)
    assert penalty == {2: 4324, 3: 3988}[k]
    margins = []
    for m in range(40, 56, 2):
        x = 4*m - 114
        lower = 11*17*m + 4*step*x - penalty
        margins.append(lower - m*(2*m+15))
    assert (margins[0], margins[-1]) == {2: (92, 764), 3: (60, 284)}[k]
    assert min(margins) >= 60
    print("k =", k, "M=40,42,...,54 margins:", *margins)

# Coordinates a+b*w with w=exp(i*pi/3) and w*w=w-1.
def sub(p, q):
    return p[0]-q[0], p[1]-q[1]


def add(p, q):
    return p[0]+q[0], p[1]+q[1]


def mul(p, q):
    a, b = p
    c, d = q
    return a*c-b*d, a*d+b*c+b*d


def conj(p):
    return p[0]+p[1], -p[1]


def sq(p, q):
    x, y = sub(p, q)
    return x*x+x*y+y*y


def signature(base, z):
    p, q = base
    a, b = sub(q, p)
    c, d = sub(z, p)
    return sq(p, z), sq(q, z), a*d-b*c >= 0


S = {(i, j) for i in range(-2, 3) for j in range(-2, 3)
     if abs(i+j) <= 2 and (i, j) != (-2, 0)} | {(3, -1)}
assert len(S) == 19
labels = Counter(sq(p, q) for p, q in combinations(S, 2))
assert sorted(labels) == [1, 3, 4, 7, 9, 12, 13, 16, 19]
assert labels[1] == 41
bases = [(p, q) for p, q in permutations(S, 2) if sq(p, q) == 1]
M = len(bases)
freq = Counter()
A = {}
for b in bases:
    A[b] = {signature(b, z) for z in S if z not in b}
    assert len(A[b]) == 17
    freq.update(A[b])
assert sum(freq.values()) == 17*M
degrees = Counter(p for p, q in bases)
X = sum(d*(d-1) for d in degrees.values())
assert sum(((a == 1)+(b == 1))*v for (a, b, side), v in freq.items()) == 2*X
E = sum(t*t for t in freq.values())
excess, counts = 0, Counter()
for b, c in permutations(bases, 2):
    p, q = b
    u, v = c
    rot = mul(sub(v, u), conj(sub(q, p)))
    image = {add(u, mul(rot, sub(z, p))) for z in S}
    R = len(S & image)
    assert R == 2 + len(A[b] & A[c])
    excess += R-4
    counts[R] += 1
assert sum(counts.values()) == M*(M-1) and max(counts) >= 5
assert excess == E - M*(2*M+15) >= 60
print("Toy unordered length counts (squared labels):", sorted(labels.items()))
print("Toy ordered distinct-base multiplicities (R,count):", sorted(counts.items()))
print("Toy M, E, signed excess:", M, E, excess)
