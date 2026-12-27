"""Finite exact tests of the directional counting proof in full-rank-pins.md."""

from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import permutations, product
from math import prod

# Basis (1, t, i, i*t^3) with t=2^(1/7). Inner products give coefficients
# of 1, t, t^2, t^3, t^6. These are independent by Eisenstein at 2.
def dot(a, b):
    x, y, u, v = a
    X, Y, U, V = b
    return (x*X+u*U, x*Y+y*X, y*Y, u*V+v*U, v*V)


def determinant(rows):
    if not rows:
        return 1
    return sum((-1)**j*a*determinant([r[:j]+r[j+1:] for r in rows[1:]])
               for j, a in enumerate(rows[0]))


def minor(a):
    columns = [dot(a, [int(i == j) for i in range(4)]) for j in range(4)]
    return determinant([col[1:] for col in columns])


def run(widths):
    assert minor((1, 1, 1, 1)) != 0
    points = tuple(product(*(range(-r, r+1) for r in widths)))
    R = tuple(4*r for r in widths)
    H = min(R).bit_length()-1
    J = max(R).bit_length()-1
    budget = 16*24**4*(J+1)*len(points)//min(R)
    counts = Counter()
    for x in points:
        shells = defaultdict(list)
        for y in points:
            if x != y:
                d = tuple(a-b for a, b in zip(x, y))
                shells[dot(d, d)].append(y)
        seen = set()
        exceptional = Counter()
        for shell in shells.values():
            for y, z in permutations(shell, 2):
                u = tuple(a-b for a, b in zip(y, z))
                v = tuple(a+b-2*c for a, b, c in zip(y, z, x))
                assert not any(dot(u, v))
                if not any(v):
                    counts['opposite'] += 1
                    exceptional[y] += 1
                elif not any(u[:2]) or not any(u[2:]):
                    counts['axes'] += 1
                    exceptional[y] += 1
                else:
                    assert minor(u) == minor(v) == 0
                    seen.add((u, v))
                    counts['other'] += 1
        assert all(h <= 3 for h in exceptional.values()) and len(seen) <= budget
        n = len(points)-1
        assert len(shells)*4 >= n-len(seen)
        assert len(shells)*(4*n+len(seen)) >= n*n
    # Nonexceptional axes can be indexed by the two one-dimensional
    # rational directions here. Test all such pairs in a planar subbox.
    def primitive(a, b):
        from math import gcd
        t = (1 if a > 0 else -1)*gcd(a, b)
        return a//t, b//t
    dirs = Counter(primitive(a, b) for a in range(-R[0], R[0]+1)
                   for b in range(-R[2], R[2]+1) if a*b)
    M0 = prod(R)
    for (a, b), count in dirs.items():
        perp = primitive(-b, a)
        if perp not in dirs:
            continue
        limit = max(min(R[0]//abs(a), R[2]//abs(b)),
                    min(R[0]//abs(b), R[2]//abs(a)))
        j = limit.bit_length()-1
        Mj = prod(max(1, F(r, 2**j)) for r in R)
        assert count*dirs[perp] <= 4**4*M0/Mj/2**min(j, H)
    print(widths, len(points), dict(sorted(counts.items())))


if __name__ == '__main__':
    assert __debug__
    for box in [(1, 1, 1, 1), (2, 1, 2, 1), (1, 2, 1, 2)]:
        run(box)
