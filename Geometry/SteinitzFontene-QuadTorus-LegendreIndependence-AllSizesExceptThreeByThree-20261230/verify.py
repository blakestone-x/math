#!/usr/bin/env python3
"""Exact rational and modular certificate for the (3,4) base.

This verifies planarity and a nonvanishing selected Jacobian minor at delta=1/10.
The proof in the manuscript uses rational dependence and the embedded delta=0
limit to choose a sufficiently small parameter. The geometric limit, band
insertion, and implicit-function perturbations are proved in prose, not here.
"""
from fractions import Fraction as F
from itertools import permutations
from math import prod, isqrt

p = 1009
assert all(p % d for d in range(2, isqrt(p) + 1))
delta = F(1, 10)
epsilon = delta ** 2
vertices = []
for u, v in [(1, 0), (-1, 1), (-1, -1)]:
    t = delta * F(v, u)
    lam0 = epsilon / u
    lam = 6 / (3 + t)
    w = 4 / ((3 + t) / (3 - lam0) + (1 - t) / (1 - lam0))
    zr = (-3 - t) * (1 - w / (3 - lam0))
    vertices.extend([
        [3*u, 3*v, t],
        [lam*u, lam*v, -1 + (1+t)*lam],
        [u, v, t],
        [epsilon + w*u, epsilon*F(v,u) + w*v + delta*zr, t+zr],
    ])


def det(matrix):
    n = len(matrix)
    return sum((-1)**sum(a[i] > a[j] for i in range(n) for j in range(i+1, n))
               * prod(matrix[i][a[i]] for i in range(n))
               for a in permutations(range(n)))


def mod(x):
    x = F(x)
    return x.numerator * pow(x.denominator, -1, p) % p


jacobian = []
for i in range(3):
    for j in range(4):
        ids = [4*i+j, 4*((i+1) % 3)+j,
               4*((i+1) % 3)+(j+1) % 4, 4*i+(j+1) % 4]
        matrix = [vertices[k] + [1] for k in ids]
        assert det(matrix) == 0
        row = [0]*36
        for a, k in enumerate(ids):
            for b in range(3):
                minor = [[matrix[h][l] for l in range(4) if l != b]
                         for h in range(4) if h != a]
                row[3*k+b] = mod((-1)**(a+b)*det(minor))
        jacobian.append(row)
assert len(jacobian) == 12
cols = [0, 1, 2, 3, 4, 5, 6, 7, 12, 13, 15, 18]
minor = [[row[c] for c in cols] for row in jacobian]
print('All 12 face determinants are exactly zero.')
print('Selected minor modulo 1009:')
for row in minor:
    print(' '.join(map(str, row)))
D = 1
pivots, partners = [], []
for j in range(12):
    i = next(i for i in range(j, 12) if minor[i][j])
    partners.append(i)
    if i != j:
        D = -D
        minor[i], minor[j] = minor[j], minor[i]
    pivot = minor[j][j]
    pivots.append(pivot)
    D = D*pivot % p
    for i in range(j+1, 12):
        factor = minor[i][j] * pow(pivot, -1, p) % p
        minor[i] = [(a-factor*b) % p for a,b in zip(minor[i],minor[j])]
assert partners == [0,3,8,3,9,11,8,10,9,10,11,11]
assert pivots == [315,498,70,660,159,828,615,163,36,184,425,254]
assert D == 641
print('Swap partners:', partners)
print('Pivots:', pivots)
print('Selected minor determinant:', D, 'mod', p)
print('PASS: exact rational planarity, rank 12 certificate.')
