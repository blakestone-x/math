"""Regression checks for finite ingredients. Python 3.10+, assertions enabled."""
from collections import Counter
from itertools import combinations, product
from math import lcm

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def seed(n, a, expected):
    orbits = [{x, -x % n} for x in a]
    count = Counter((u+v) % n for p, q in combinations(orbits, 2)
                    for u, v in product(p, q))
    assert set(count) == set(range(1, n))
    assert Counter(count.values()) == expected
    print(n, "missing only zero, multiplicities", dict(Counter(count.values())))


seed(97, [1, 7, 22, 33, 37, 38, 40, 47], {1: 80, 2: 16})
seed(130, [0, 65, 1, 7, 26, 37, 47, 49, 52, 61], {1: 113, 2: 16})

nodes = [0, 93222360, 94948700, 94917312, 94887045, 94857840, 94802400, 94776066, 94702080]
for i, j in combinations(nodes, 2):
    assert i % (i-j) == j % (i-j) == 0
for i in range(9):
    row = [nodes[(i-j//2) % 9] for j in range(19)]
    assert row[2*i:2*i+2] == [0, 0]
K = 10**20
assert 2*(18*(K+10**12)**19)**2 < 5*130*K**38
print("Node differences, consecutive zeros and size inequality passed")


def slopes(w, b, ell, p):
    # Check the lift of parity.md independently at small parameters.
    L = lcm(2, w, *range(1, b+1))
    D, q = 3*b*L, p-L
    assert q > 0 and p % ell == 0
    assert lcm(w, q, p) == w*q*p
    for i, j in combinations(range(1, b+1), 2):
        for e, f in product([1, -1], repeat=2):
            hits = {((e*u+f*v) % q, (i*e*u+j*f*v) % p)
                    for u in range(-D, q+D) for v in range(-D, q+D)}
            assert len(hits) == p*q
    for i in range(1, b+1):
        cnt = Counter(i*u % ell for u in range(-D, q+D))
        assert all(abs(cnt[r]*ell - (q+2*D)) <= ell for r in range(ell))
    print("All signed slopes passed at", (w,b,ell,p))


for case in [(2,2,3,9), (4,3,5,125), (6,4,5,125), (9,3,7,49)]:
    slopes(*case)


def parity(W, ell, reduced):
    p, P = 3, 27
    L = lcm(2, W, 2)
    Q, D = P-L, 6*L
    J, m = ell*Q*p, W*Q*P
    assert m == lcm(W, Q, P) and m % J == 0 and J % 2
    crt = {(x % W, x % Q, x % P): x for x in range(m)}
    Y = set()
    for a in range((ell+1)//2):
        for k in [1, 2]:
            if reduced and (a == 0 or (a == 1 and k == 2)):
                continue
            for u in range(-D, Q+D):
                y = crt[((a+(k-1)*ell) % W, u % Q, k*u % P)]
                Y.update([y, -y % m])
    X = set(range(0,m,J))
    XY = {(x+y) % m for x in X for y in Y}
    YY = {(x+y) % m for x in Y for y in Y}
    E = {(2*x-J) % (2*m) for x in X} | {2*y for y in Y}
    assert {-e % (2*m) for e in E} == E
    EE = {(a+b) % (2*m) for a in E for b in E}
    assert {2*t for t in YY} <= EE
    assert {(2*t-J) % (2*m) for t in XY} == {e for e in EE if e % 2}
    print("Parity", W, ell, reduced, "m, YY, XY, EE", m, len(YY), len(XY), len(EE))


for W, ell in [(5,5), (10,5), (7,7), (14,7)]:
    for reduced in (False, True):
        parity(W, ell, reduced)
