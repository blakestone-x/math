"""Diagnostics: finite cyclic and irrational-angle models; Python 3.9+, standard library."""
from fractions import Fraction as F
from collections import Counter
from itertools import product
from random import Random

checks = Counter()


def pivot():
    # All nonempty ordered subsets of Z/q, with one shell of each radius.
    # Encode cosines by the smaller of opposite reduced residues.
    for q in range(1, 9):
        sets = [set(i for i in range(q) if u >> i & 1)
                for u in range(1, 1 << q)]
        data = []
        for A in sets:
            words = []
            for p in range(q):
                words.append(sum(1 << t for t in
                                 {min((x-p) % q, (p-x) % q) for x in A}))
            data.append((A, words, {(x-y) % q for x in A for y in A}))
        size = [bin(j).count('1') for j in range(1 << (q//2+1))]
        for (A, WA, DA), (B, WB, DB) in product(data, repeat=2):
            pins = {WA[p] for p in B} | {WB[p] for p in A}
            V = max(size[u | v] for u in pins for v in pins)
            assert 2*V >= max(len(A), len(B))
            for X, DY in ((A, DB), (B, DA)):
                for t in DY:
                    assert sum((x+t) % q in X for x in X) >= 2*len(X)-2*V
            checks['ordered two-pin subset pairs'] += 1
            if 4*V < 3*min(len(A), len(B)):
                assert DA == DB
                assert all((x-y) % q in DA for x in DA for y in DA)
                assert len(DA) < 2*min(len(A), len(B))
                assert all(2*(x-y) % q in DA for x in A for y in B)
                checks['strict pivot recoveries'] += 1
            elif 4*V == 3*min(len(A), len(B)):
                checks['pivot boundary cases'] += 1


# Each angle is i*pi/H + j*theta, where theta/pi is irrational.
# Equality modulo a full turn is exact equality in Z/(2H) x Z.
def polygon(H, parity=0, free=0):
    return {(2*i+parity, free) for i in range(H)}


def list_size(A, B, H):
    def orbit(x, y):
        return min((x % (2*H), y), (-x % (2*H), -y))
    return len({orbit(i-s, j-t) for i, j in A for s, t in B})


def mixed():
    rng = Random(1321815)
    for H in range(2, 20):
        for _ in range(70):
            G = sorted(polygon(H, rng.randrange(2)))
            A = set(rng.sample(G, rng.randint(H//2+1, H)))
            B = set()
            for _ in range(rng.randint(1, 5)):
                W = sorted(polygon(H, rng.randrange(2), rng.randrange(-3, 4)))
                B.update(rng.sample(W, rng.randint(1, H)))
            signed = {(i % 2, s*j) for i, j in B for s in (1, -1)}
            U = len(signed)
            size = list_size(A, B, H)
            assert len(A)*U <= 2*size <= H*U+2
            assert len(B) <= H*U
            if U == 1:
                assert all(j == 0 for i, j in B)
            if U == 1 and len(B) > H/2:
                assert H <= 2*size <= H+2
            checks['signed-coset mixed lists'] += 1


def examples():
    for H in range(3, 45):
        A = polygon(H)
        B = polygon(H, 0, 1) | polygon(H, 0, -1)
        selfA = list_size(A, A, H)
        assert selfA == H//2+1
        assert list_size(A, B, H) == H
        assert list_size(B, B, H) == H+selfA
        for k in range(2, 45):
            n = (k+1)*H
            L = (k+1)*F(n, 4)
            good = k*(k-1)//2
            # Sum of supports, before deleting repeated lengths across labels.
            total = good*selfA+(k-1)*H+H+selfA
            assert total-L-F(n, 4) == (good+1)*(selfA-F(H, 2))
            checks['irrational offset sharpness sums'] += 1
        if H % 2:
            continue
        B = {(i, j) for i, j in A if i % 4 == 0}
        assert list_size(A, B, H) == selfA
        selfB = list_size(B, B, H)
        assert selfB == H//4+1
        for k in range(2, 45):
            n = k*H-H//2
            N = k*(k+1)//2
            L = (k+1)*F(n, 4)
            total = (N-1)*selfA+selfB
            assert total-L-F((k-1)*H, 8) == (N-1)*(selfA-F(H, 2))+selfB-F(H, 4)
            assert F(N*H, 2)-F(k*H-n, 2) == L+F((k-1)*(k*H-n), 4)
            checks['alternating half-shell sharpness sums'] += 1


def excess():
    for k in range(2, 21):
        for b in range(k):
            g = k-b
            for b1 in range(b+1):
                for U in range(2*b-b1, 2*b-b1+(4 if b > b1 else 1)):
                    assert 2*(U-b)+b1 >= U
                    H = 30
                    nB = (U - F(b1, 2))*H
                    d = 3*g
                    nG = g*H-d
                    n0 = nG+nB
                    L4 = (k+1)*n0
                    bound = g*(g+1)*H+2*nG*U-L4
                    assert bound == (k+1-2*U)*d+g*(2*U-b)*H-(k+1)*nB
                    assert bound == (k+1-2*U)*d+(g*(U-b+F(b1,2))-(b+1)*(U-F(b1,2)))*H
                    assert g*(g+1)*H+2*g*H*U-L4 == g*H*(2*U-b)+(k+1)*(d-nB)
                    if 10*(b+1) <= k and 4*U <= k:
                        assert bound >= F(k,2)*d+F(k,3)*U*H
                    checks['exceptional-shell identities'] += 1
    # k = n^x; strict below 1/15, equality for leading overlap cost there.
    for x in (F(0), F(1,30), F(1,15)):
        M, points = 1-x, 2+2*x
        first = F(2,3)*(points+2*M)-2*M
        second = points-2*M
        assert first == F(2,3)+2*x and second == 4*x
        assert first+4*x-(1+x) == 5*x-F(1,3)
        assert first+4*x <= 1+x and second+4*x < 1+x and 4*x < M
        checks['growth ledger endpoints'] += 1


if __name__ == '__main__':
    assert __debug__
    pivot()
    mixed()
    examples()
    excess()
    for key in sorted(checks):
        print(key, checks[key])
