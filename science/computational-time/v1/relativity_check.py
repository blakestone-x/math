"""Checks of Program 2. Run with Python 3, no external dependencies."""
from bisect import bisect_left
from fractions import Fraction as Q
from itertools import permutations
from math import sqrt
from random import Random
from statistics import mean


def audit_four_point_score():
    # Smear each permutation over its occupied grid cells. Exact tensor
    # Simpson quadrature integrates all bidegree (2,2) polynomials here.
    n = 4
    totals = [Q(0)] * 3
    for p in permutations(range(n)):
        a = b = c = 0
        for i, j, k, l in permutations(range(n)):
            below = j < i and p[j] < p[i]
            a += below and k < i and p[k] < p[i]
            b += below and k < i and p[l] < p[i]
            c += max(i, j) < k and max(p[i], p[j]) < p[l]
        abc = [Q(x, 24) for x in (a, b, c)]
        totals = [x+y for x, y in zip(totals, abc)]
        ap = bp = cp = discrepancy = Q(0)
        for i in range(n):
            for j in range(n):
                density = n * (p[i] == j)
                for h, wh in enumerate([1, 4, 1]):
                    for t, wt in enumerate([1, 4, 1]):
                        x, y = Q(2*i+h, 2*n), Q(2*j+t, 2*n)
                        weight = Q(wh*wt, 36*n*n)
                        def span(z, r):
                            return max(0, min(1, z*n-r))
                        F = sum(span(x, r)*span(y, p[r]) for r in range(n)) / Q(n)
                        discrepancy += weight*(density+2)*(F-x*y)**2
                        ap += weight*density*F**2
                        bp += weight*density*F*x*y
                        cp += weight*F**2
        assert discrepancy == ap-2*bp+2*cp-Q(1, 9)
        assert discrepancy >= 0
    assert [x/24 for x in totals] == [Q(1, 9)] * 3


def height(points):
    tails = []
    for _, y in sorted(points):
        j = bisect_left(tails, y)
        if j == len(tails):
            tails.append(y)
        else:
            tails[j] = y
    return len(tails)


def compare(seed=6801, repetitions=24):
    rng = Random(seed)
    print("n,planted_count,replicates,mean_clean_scaled_height,mean_planted_scaled_height,mean_clean_off_diagonal_ratio,mean_planted_off_diagonal_ratio")
    for n in (256, 1024, 4096, 16384):
        r = int(n**0.75)
        diagonal = [(j/(r+1), j/(r+1)) for j in range(1, r+1)]
        rows = []
        for _ in range(repetitions):
            clean = [(rng.random(), rng.random()) for _ in range(n)]
            planted = clean[:-r] + diagonal
            h, g = height(clean), height(planted)
            assert g >= r and abs(g-h) <= r
            def ratio(points, full):
                return height((x, y) for x, y in points if x < 0.5 < y) / full
            rows.append((h/(2*sqrt(n)), g/(2*sqrt(n)), ratio(clean, h), ratio(planted, g)))
        print(n, r, repetitions, *(f"{mean(col):.6f}" for col in zip(*rows)), sep=",")


if __name__ == "__main__":
    audit_four_point_score()
    compare()
