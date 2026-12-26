"""Cross-check the witness law by direct lexicographic dominance sweeps."""

from collections import Counter
from itertools import product
from math import prod


def digit_weights(p, q):
    weights = Counter()
    for left, center, right in product((0, 1), repeat=3):
        digit = (center - left, right - center)
        ones = left + center + right
        weights[digit] += p**ones * q**(3 - ones)
    return weights


def free_mass(weights, length):
    points = []
    for word in product(weights, repeat=length):
        x, y = zip(*word)
        points.append((x, y, prod(weights[d] for d in word)))

    # Only previous groups with strictly smaller first coordinate
    # can supply a witness. Equality in either coordinate is allowed
    # among the undominated points.
    best_y = (2,) * length
    last_x = None
    mass = 0
    for x, y, weight in sorted(points):
        if x != last_x:
            threshold = best_y
            last_x = x
        if y <= threshold:
            mass += weight
        best_y = min(best_y, y)
    return mass


def main():
    for p, q in [(1, 1), (1, 2), (3, 1)]:
        weights = digit_weights(p, q)
        x = p * q * (p + q)
        for length in range(1, 7):
            measured = free_mass(weights, length)
            predicted = ((length + 1) * x + p**3 + q**3) * x**(length - 1)
            if measured != predicted:
                raise AssertionError((p, q, length, measured, predicted))
        print(f"p={p}, q={q} agrees for every length from 1 through 6")


if __name__ == "__main__":
    main()
