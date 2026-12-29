#!/usr/bin/env python3
"""Supplementary exhaustive check of the exact formulas, against all surviving room choices."""
from itertools import combinations
from math import gcd, inf


def formula(n, k, J, d):
    s, S, m = len(J), sum(J), n - k
    if d:
        W = sum(max(sum(j >= i for j in J) - d, 0)
                for i in range(1, n + 1))
        return s + 1 if W == 0 else max(s + 1, d + (W + k - 1) // k)
    U = [inf] * m
    U[0] = 0
    best = inf
    g = gcd(k, m)
    q = m // g
    for c in range(m):
        for r, u in enumerate(U):
            if u == inf or (S + r) % g:
                continue
            L = max(s + 1 + c, (S + u + k - 1) // k)
            h = 0 if q == 1 else pow(k // g, -1, q) * ((S + r) // g) % q
            best = min(best, L + (h - L) % q)
        U = [min([U[r]] + [U[(r - j) % m] + j for j in J])
             for r in range(m)]
    return best


def actual(a, k, d):
    T = sum(a)
    for b in combinations(a, len(a) - k):
        A = max(b)
        if d == 0:
            if T % len(b) or T // len(b) < A:
                return False
        elif sum(max(x, A - d) for x in b) > T:
            return False
    return True


def compositions(s, total):
    if s == 0:
        yield ()
        return
    for x in range(total + 1):
        for tail in compositions(s - 1, total - x):
            yield (x,) + tail


def brute(n, k, J, d, top):
    s = len(J)
    for t in range(s + 1, top + 1):
        for e in compositions(s, t - s - 1):
            a = [t - sum(1 + x for j, x in zip(J, e) if j >= i)
                 for i in range(1, n + 1)]
            if actual(a, k, d):
                return t


def main():
    count = 0
    for n in range(2, 8):
        for k in range(1, n):
            for mask in range(1 << (n - 1)):
                J = [j for j in range(1, n) if mask >> (j - 1) & 1]
                for d in range(4):
                    t = formula(n, k, J, d)
                    b = brute(n, k, J, d, t)
                    assert t == b, (n, k, J, d, t, b)
                    count += 1
    print("PASS:", count, "instances; every surviving subset checked.")


if __name__ == "__main__":
    main()
