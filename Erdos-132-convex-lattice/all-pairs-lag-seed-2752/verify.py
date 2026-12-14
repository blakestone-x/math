"""Exact scalar certificate and independent combinatorial controls for the two-million seed."""
from fractions import Fraction as F
from math import isqrt
from itertools import combinations

N = 2_000_000
TIERS = [
    (F(2, 3), F(85, 10000)), (F(675, 1000), F(1, 100)),
    (F(68, 100), F(11, 1000)), (F(69, 100), F(13, 1000)),
    (F(70, 100), F(14, 1000)), (F(72, 100), F(16, 1000)),
    (F(75, 100), F(19, 1000)), (F(78, 100), F(22, 1000)),
    (F(80, 100), F(24, 1000)), (F(85, 100), F(28, 1000)),
    (F(90, 100), F(32, 1000)), (F(95, 100), F(37, 1000)),
]
T, ALPHA = 450, F(12, 5)
X0, CONSTANT, ROOT8 = F(666, 1000), F(79995, 10000), F(2829, 1000)
GRID, MARGIN = 512, F(1, 2000)


def row(g, h):
    b = g - F(2, N)
    U = b*N
    R = isqrt(int(U))
    assert X0 < b and U >= R*R and ALPHA*R > 8
    assert 8 - 608/U >= CONSTANT and ROOT8**2 >= 8
    assert CONSTANT - 2/X0 > 0
    assert CONSTANT*X0**2 + (2 + 48*h)*X0 - 144*h*X0 > 0
    lower = b*(CONSTANT - 2/b - 48*h*(b-X0)/b**2)**2 / 140
    q = h/b
    c = (2 + 4*T/U)/T
    b2 = ALPHA/(ALPHA**2 - 2)
    b4 = ALPHA/(ALPHA**2 - 4)
    heavy = 4*ALPHA*b2**2*(1 + b2**2)/R + 4*ALPHA**2*b4**2/U
    linear = (2 + 4*T/U)*(ALPHA/R + 4*T/(3*U))
    for j in range(GRID):
        z = F(j, GRID)
        y = F(j+1, GRID)
        A2 = 2/U + 2*q*q + (4*y**5 + ROOT8*y**6)/R
        B2 = c*c + linear*(1-z**4)
        d = lower - MARGIN - q*(1-z**4) - heavy - c
        assert d > 0 and d*d > A2+B2 and (d*d - A2 - B2)**2 > 4*A2*B2, (g, h, j)
    print("g >= %-7s h = %-7s intervals = %d" % (g, h, GRID))


def controls():
    # Strictly increasing partial matchings in two unwrapped cyclic pieces.
    # The length-T intervals have integer endpoints; count coverage by unit cells.
    tested = 0
    for m in range(1, 8):
        for n in range(1, 8):
            for k in range(1, min(m, n)+1):
                for left in combinations(range(m), k):
                    for right in combinations(range(n), k):
                        marks = [a+b for a, b in zip(left, right)]
                        for t in (1, 2, 3, 7, 11):
                            counts = [0]*(marks[-1]+t)
                            for p in marks:
                                for z in range(p, p+t):
                                    counts[z] += 1
                            pairs = sum(max(0, t+p-q) for p, q in combinations(marks, 2))
                            energy = sum(c*c for c in counts)
                            assert energy == t*k + 2*pairs
                            assert (t*k)**2 <= (marks[-1]-marks[0]+t)*energy
                            tested += 1
    print("interval controls:", tested)

    # Rays within one open semicircle in positive order. Reflect one endpoint
    # of each disjoint edge in the horizontal line through the pin.
    folded = 0
    for rays in combinations([s for s in range(-8, 9) if s], 4):
        for i in (0, 1):
            for j in (2, 3):
                image = [-z if a in (i, j) else z for a, z in enumerate(rays)]
                assert image[i] > image[j]
                assert image != sorted(image)
                folded += 1
    # A common reflected middle endpoint can preserve order on both edges;
    # the geometric folding test is deliberately only for disjoint edges.
    assert [-4, 2, 4] == sorted([-4, -(-2), 4])
    print("disjoint folding controls:", folded)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("run without -O")
    assert len(TIERS) == 12
    for g, h in TIERS:
        row(g, h)
    print("closed intervals:", len(TIERS)*GRID, "strict margin:", MARGIN)
    controls()
