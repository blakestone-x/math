"""Exact geometric test in two horizontal dimensions. No flux claims."""
from itertools import combinations, product
from math import isqrt


def circle(m):
    k = isqrt(m)
    return [(x, y) for x, y in product(range(-k, k + 1), repeat=2)
            if x*x + y*y == m]


def main():
    radii_squared = [32, 433, 2458, 2465]
    for m, n in combinations(radii_squared, 2):
        A, B = circle(m), circle(n)
        sums = {(x+u, y+v) for (x, y), (u, v) in product(A, B)}
        if len(sums) != len(A)*len(B):
            raise AssertionError((m, n))
        print(m, n, len(A), len(B), len(sums))


if __name__ == '__main__':
    main()
