"""Exact integer checks for content, square displacement and both fillers."""
from collections import Counter
from itertools import combinations
from math import isqrt


def diagrams(s, cap):
    if not s:
        yield ()
    else:
        for a in range(1, min(s, cap)+1):
            for tail in diagrams(s-a, a):
                yield (a,)+tail


def tri(x):
    return x*(x+1)//2


def coords(rows):
    A = {a-i for i, a in enumerate(rows, 1) if a >= i}
    B = {sum(x >= i for x in rows)-i for i, a in enumerate(rows, 1) if a >= i}
    return A, B


def content(A, B):
    return sum(map(tri, A))-sum(map(tri, B))


def restore(A, B):
    rows = [i+x for i, x in enumerate(sorted(A, reverse=True), 1)]
    legs = [i+x for i, x in enumerate(sorted(B, reverse=True), 1)]
    if legs:
        rows.extend(sum(x >= j for x in legs) for j in range(len(rows)+1, legs[0]+1))
    return tuple(rows)


n = 0
for s in range(29):
    counts = Counter()
    for rows in diagrams(s, s):
        A, B = coords(rows)
        assert restore(A, B) == rows
        assert len(A) == len(B) and sum(A)+sum(B)+len(A) == s
        val = sum(j-i for i, a in enumerate(rows, 1) for j in range(1, a+1))
        assert content(A, B) == val
        counts[val] += 1
        n += 1
    assert all(counts[t] == counts[-t] for t in counts)


def switches(t, start):
    d = (isqrt(1+8*t)-1)//2
    e = t-tri(d)
    l = 3*e % 8
    b = (e-3*l)//8
    radii = [(1, 2, 1)]*l
    for j in range(abs(b).bit_length()):
        if (abs(b) >> j) & 1:
            A = (j+1)//2+1
            B = j+1-A
            u, v = 2**A-2**B, 2**A+2**B
            assert 1 <= u < v and v*v-u*u == 8*2**j
            radii.append((u, v, 1 if b > 0 else -1))
    arms, legs = {d}, {0}
    for u, v, sign in radii:
        if start <= d <= start+2*v:
            start = d+1
        c = start+v
        x, y = (v, u) if sign == 1 else (u, v)
        arms.update((c-x, c+x))
        legs.update((c-y, c+y))
        start += 2*v+1
    assert len(arms) == len(legs) == 1+2*len(radii)
    assert content(arms, legs) == t


residues = 0
for t in list(range(20000))+[10**j+12345 for j in range(5, 81)]:
    switches(t, 12)
    residues += 1

tests = 0
for width in range(1, 13):
    for start in (0, 2, 7, 100):
        for p in range(width+1):
            sums = {sum(2*j+1 for j in I)
                    for I in combinations(range(start, start+width), p)}
            center = p*(2*start+width)
            span = p*(width-p)
            assert sums == set(range(center-span, center+span+1, 2))
            tests += 1

square = 0
for f in range(1, 12):
    W = sum(i*i for i in range(1, f+1))
    for labels in combinations(range(1, f+8), f):
        rows = tuple(reversed([a-i for i, a in enumerate(labels, 1) if a > i]))
        s = sum(rows)
        Delta = sum(i*i for i in labels)-W
        assert Delta == (2*f+1)*s + 2*content(*coords(rows))
        assert Delta >= (f+1)*s and (Delta-s) % 2 == 0
        square += 1

print("PASS: literal partitions:", n, "content switches:", residues)
print("PASS: odd-size blocks:", tests, "distinct-square displacement checks:", square)
