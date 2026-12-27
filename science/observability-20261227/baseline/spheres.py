#!/usr/bin/env python3
"""Generate and check rigid clusters of equal sticky balls in three dimensions.

The integer coordinates give coefficients in a basis of unit vectors a, b, c
whose pairwise angles are 60 degrees. Distances are in ball diameters.
Run without arguments for built-in checks, or try

    python3 spheres.py 10000 2200 --csv example.csv

The check certifies the construction by rigid blocks and taut chains. It does
not solve the global optimization problem or test load-bearing performance.
Only the Python standard library is needed (Python 3.10 or later).
"""
import argparse
import csv
from collections import Counter
from dataclasses import dataclass, field
from itertools import combinations, product
from math import isqrt

Point = tuple[int, int, int]
Block = tuple[Point, ...]


def check(ok: bool, message: str) -> None:
    if not ok:
        raise ValueError(message)


def squared(p: Point, q: Point = (0, 0, 0)) -> int:
    x, y, z = p[0] - q[0], p[1] - q[1], p[2] - q[2]
    return (x*x + y*y + z*z + (x+y+z)**2) // 2


# The sum of the four squares in squared() is even. For unit length it
# must equal 2, so this small enumeration includes every contact direction.
STEPS = tuple(p for p in product(range(-1, 2), repeat=3) if squared(p) == 1)
check(len(STEPS) == 12, "Wrong unit shell")


@dataclass
class Witness:
    length: int
    layers: int
    blocks: list[Block] = field(default_factory=list)
    rows: list[Block] = field(default_factory=list)
    caps: int = 0

    def beam(self, axis: int, length: int, base: int = 0) -> None:
        # Rotate the roles of a,b,c. The beam starts at (0,0,base).
        def point(u, v, w):
            xyz = (u, v, w)
            x, y, z = xyz[-axis:] + xyz[:-axis]
            return x, y, z + base

        for i in range(length):
            face = (point(i+1, 0, 0), point(i, 1, 0), point(i, 0, 1))
            self.blocks.append((point(i, 0, 0),) + face)
            if i + 1 < length:
                self.blocks.append(face + (point(i+1, 1, 0),
                                           point(i+1, 0, 1), point(i, 1, 1)))

    def sheet(self, z: int) -> None:
        for axis in (0, 1):
            self.beam(axis, self.length, z)

    def fill(self, z: int, total: int) -> None:
        # Both ends already lie in the frame. The row adds total-3 sites.
        self.rows.append(tuple((x, total-x, z) for x in range(1, total)))

    def cap(self, i: int) -> None:
        self.blocks.append(((i, 1, 0), (i+1, 0, 0), (i+1, 1, 0),
                            (i+1, 1, -1)))
        self.caps += 1


def full_sheet(length: int) -> Witness:
    check(length >= 5, "Use a beam length of at least 5")
    w = Witness(length, 1)
    w.sheet(0)
    for total in range(4, length + 1, 2):
        w.fill(0, total)
    return w


def generate(n: int, diameter: int) -> Witness:
    check(n > 0 and diameter > 0, "Use positive n and diameter")
    length = min(diameter // 10, isqrt(n))
    check(length >= 5, "The chosen scale is too small for this construction")
    layers = (6*n + length**2 - 1) // length**2
    check(layers <= length, "The requested cap needs more layers than allowed")
    w = Witness(length, layers)
    w.beam(2, 2*layers + 1)
    for z in range(0, 2*layers, 2):
        w.sheet(z)
    frame = {p for block in w.blocks for p in block}
    check(len(frame) == layers*(8*length - 8) + 4, "Frame size mismatch")
    remaining = n - len(frame)
    check(remaining >= 0, "The frame exceeds n. Increase n or the diameter")
    check(remaining <= layers*(length//2 - 1)**2, "Insufficient row capacity")
    for z in range(0, 2*layers, 2):
        for total in range(4, length + 1, 2):
            if total - 3 > remaining:
                # First row that does not fit. Its cost is at most length-3.
                check(remaining <= length - 4, "Too many caps")
                for i in range(2, remaining + 2):
                    w.cap(i)
                return w
            w.fill(z, total)
            remaining -= total - 3
    check(remaining == 0, "Unfilled sites")
    return w


def verify(w: Witness, n: int, diameter: int) -> tuple[set[Point], dict]:
    """Independently replay the certificate, then count ALL contacts."""
    locked = set()
    for block in w.blocks:
        size = len(block)
        check(len(set(block)) == size and size in (4, 6), "Bad block")
        # A regular tetrahedron has six unit edges. A regular octahedron
        # has twelve plus three disjoint diagonals of squared length two.
        diagonals = []
        for p, q in combinations(block, 2):
            d2 = squared(p, q)
            check(d2 in (1, 2), "Unexpected block distance")
            if d2 == 2:
                diagonals.extend((p, q))
        check((size == 4 and not diagonals) or
              (size == 6 and len(diagonals) == 6 and set(diagonals) == set(block)),
              "Block is not a regular tetrahedron or octahedron")
        if locked:
            check(any(squared(p, q) == squared(q, r) == squared(r, p) == 1
                      for p, q, r in combinations(locked.intersection(block), 3)),
                  "No shared triangular face")
        locked.update(block)

    for row in w.rows:
        check(len(row) >= 3 and row[0] in locked and row[-1] in locked,
              "Missing chain anchor")
        check(all(p not in locked for p in row[1:-1]), "Reused interior point")
        check(all(squared(p, q) == 1 for p, q in zip(row, row[1:])),
              "Broken chain")
        check(squared(row[0], row[-1]) == (len(row) - 1)**2,
              "Chain is not taut")
        locked.update(row)
    check(len(locked) == n, "Unexpected number of balls")
    check(all(type(v) is int for p in locked for v in p), "Nonlattice point")
    # Distinct integer sites are at least a unit apart by the norm formula.
    # The sum of coordinate spans bounds Euclidean diameter by triangle inequality.
    bound = sum(max(p[j] for p in locked) - min(p[j] for p in locked)
                for j in range(3))
    check(bound <= diameter, "Diameter cap was exceeded")
    counts = Counter(sum((x+i, y+j, z+k) in locked for i, j, k in STEPS)
                     for x, y, z in locked)
    degree_sum = sum(deg * freq for deg, freq in counts.items())
    check(degree_sum % 2 == 0 and min(counts) >= 2, "Invalid contact counts")
    contacts = degree_sum // 2
    check(contacts >= n and 4*contacts <= (3*(contacts-n)+1)**2,
          "Conflict with lower-bound inequality")
    numbers = dict(n=n, contacts=contacts, excess=contacts-n,
                   diameter_bound=bound, cap=diameter, L=w.length, H=w.layers,
                   blocks=len(w.blocks), rows=len(w.rows), caps=w.caps,
                   degree_two=counts[2])
    return locked, numbers


def demo() -> None:
    for length in (5, 6, 9, 10, 20, 100):
        q = length // 2
        n = 8*length - 8 + (q-1)**2
        points, data = verify(full_sheet(length), n, 2*length + 1)
        check(data["excess"] == 18*length + 5*q - 29, "Sheet count mismatch")
        if length <= 10:
            brute = Counter(squared(p, q) for p, q in combinations(points, 2))
            check(min(brute) == 1 and brute[1] == data["contacts"],
                  "All-pairs cross-check failed")
        if length == 100:
            print("Single layer", data)
    for n, diameter in ((10_000, 2200), (100_000, 4700), (100_000, 1500)):
        _, data = verify(generate(n, diameter), n, diameter)
        print("Stack", data)
    print("All checks passed.")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("n", type=int, nargs="?")
    parser.add_argument("diameter", type=int, nargs="?")
    parser.add_argument("--csv", help="Write integer basis coordinates to a new file")
    args = parser.parse_args()
    if args.n is None and args.diameter is None and args.csv is None:
        demo()
        return
    if args.n is None or args.diameter is None:
        parser.error("Supply both n and diameter, or neither for the demo")
    try:
        witness = generate(args.n, args.diameter)
        points, data = verify(witness, args.n, args.diameter)
        print(data)
        if args.csv:
            with open(args.csv, "x", encoding="utf-8", newline="") as handle:
                writer = csv.writer(handle)
                writer.writerow(("a", "b", "c"))
                writer.writerows(sorted(points))
    except (ValueError, OSError) as exc:
        parser.error(str(exc))


if __name__ == "__main__":
    main()
