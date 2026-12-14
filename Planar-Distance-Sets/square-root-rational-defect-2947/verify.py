#!/usr/bin/env python3
"""Small exact diagnostics only, no external packages or data."""
from itertools import combinations, product
from math import isqrt


def eligible(n, r):
    return n >= 10 and n > max(4*r*r - 2*r + 8, 18*r + 4)


def budgets():
    count = 0
    for r in range(1001):
        n = max(10, 4*r*r - 2*r + 9, 18*r + 5)
        assert eligible(n, r)
        assert eligible(max(59, 4*r*(r+1)), r)
        assert n-r*(r+1)-2 > 3*r*r-3*r+6 > 4*r
        # Largest permitted s is worst for the deficiency bounds.
        s = n//2-r
        e_upper = 2*s-n+2+r*(r+1)
        assert s > 2*e_upper
        for h in range(r+1):
            t = r-h
            common = t*(t+1)+int(t > 0)
            J_upper = 2*s-n+1+6*h+common
            assert s > 2*J_upper
            count += 1
    # Check (14) would contradict s>2(e+3h), except (u,a)=(2,1).
    for u in range(3):
        for a in range(5-2*u, 1000):
            if (u, a) != (2, 1):
                assert a+2*u-3 >= 1+u
                assert 3*(a+2*u-3) >= a*(1+u)
    print('budget pairs (r,h):', count, 'r=0..1000')


def binary_spaces(n):
    # Every subspace of F_2^n via its unique reduced row-echelon basis.
    for dim in range(n+1):
        for pivots in combinations(range(n), dim):
            entries = [(i,j) for i,p in enumerate(pivots)
                       for j in range(p+1, n) if j not in pivots]
            for bits in product(range(2), repeat=len(entries)):
                rows = [1 << p for p in pivots]
                for (i,j), bit in zip(entries, bits):
                    rows[i] |= bit << j
                space = [0]
                for row in rows:
                    space += [x ^ row for x in space]
                yield space


def marked_blocks():
    # Three two-dimensional blocks. Enumerate heavy peeling choices,
    # minimal feasible mark sets, and the row-count test for all masks.
    blocks, allmask = range(8), 7
    size = [bin(x).count('1') for x in blocks]
    spaces = choices = masks = 0
    for space in binary_spaces(6):
        spaces += 1
        support = [sum(1 << j for j in range(3) if x >> (2*j) & 3)
                   for x in space]
        d = [sum(t & ~k == 0 for t in support).bit_length()-1
             for k in blocks]
        excess = max(d[k]-size[k] for k in blocks)
        for J in blocks:
            if d[J]-size[J] != excess:
                continue
            remain = [k for k in blocks if not k & J]
            d0 = [d[J | k]-d[J] for k in blocks]
            assert all(d0[k] <= size[k] for k in remain)
            feasible = [b for b in remain
                        if all(d0[k] <= size[k & b] for k in remain)]
            assert feasible
            for B in feasible:
                if any(b != B and b & ~B == 0 for b in feasible):
                    continue
                choices += 1
                assert size[B]+size[J] == d[allmask]-excess
                for i in (1, 2, 4):
                    for I in remain:
                        if i & I or 2*size[I]-2*d0[I | i] > 3:
                            continue
                        assert size[I & ~B] <= 1 + int(bool(i & B))
                        masks += 1
    assert spaces == 2825
    print('binary spaces:', spaces, 'minimal-pair choices:', choices,
          'row checks:', masks)


def triples(degrees, edges=()):
    # Complete all edges at the first not yet saturated vertex.
    if not any(degrees):
        yield edges
        return
    i = next(j for j, d in enumerate(degrees) if d)
    right = [j for j in range(i+1, len(degrees)) if degrees[j]]
    for adds in combinations(combinations(right, 2), degrees[i]):
        new = list(degrees)
        new[i] = 0
        rows = []
        for j, k in adds:
            rows.append((1 << i) | (1 << j) | (1 << k))
            new[j] -= 1
            new[k] -= 1
        if min(new) >= 0:
            yield from triples(new, edges+tuple(rows))


def triple_tests():
    for n in range(4, 8):
        count, least = 0, n
        for rows in triples([3]*n):
            count += 1
            assert len(set(rows)) == len(rows) == n
            pivots = {}
            for x in rows:
                while x:
                    p = x.bit_length()
                    if p not in pivots:
                        pivots[p] = x
                        break
                    x ^= pivots[p]
            least = min(least, len(pivots))
        assert count and 2*least >= n
        print('simple cubic triple systems on', n, 'vertices:', count,
              'minimum binary rank:', least)


def polygons():
    N = 20001
    phi = list(range(N+1))
    for p in range(2, N+1):
        if phi[p] == p:
            for k in range(p, N+1, p):
                phi[k] -= phi[k]//p
    prime = square = 0
    for k in range(9, N+1, 2):
        for offset in (-1, 0, 1):
            n = k+offset
            d = k//2 + int(offset == 1)
            r = d - phi[k]//2
            assert 2*d <= n
            if not eligible(n, r):
                continue
            if phi[k] == k-1:
                prime += 1
                assert r == int(offset == 1)
            else:
                square += 1
                p = isqrt(k)
                assert p*p == k and phi[p] == p-1
                assert offset <= 0 and 2*r+1 == p
    print('eligible odd orders through', N, 'with variants:',
          prime, 'prime;', square, 'prime-square')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('assertions required')
    budgets()
    marked_blocks()
    triple_tests()
    polygons()
