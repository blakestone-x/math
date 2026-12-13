#!/usr/bin/env python3
"""Independent directed audit of the 13-cell unit compact-gap bridge."""

from decimal import Decimal, localcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction as F
import argparse
import hashlib
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
CORE = HERE
CORE_HASH = "68da8a3981ff349bee08f4ab489ba53ab1055db5e347bbaad32910f27b8a56d0"
PREC = 100
TARGET = F(1)
POINTS = (F(37973, 10000), F(8), F(15), F(30), F(55), F(90), F(140),
          F(190), F(230), F(260), F(280), F(300), F(320), F(344))
MESHES = (2000, 2000, 2000, 2000, 2000, 2000, 2000, 2000, 2000,
          3000, 3000, 4000, 5000)
CELLS = tuple((a, b, (a+b)/2, n)
              for a, b, n in zip(POINTS[:-1], POINTS[1:], MESHES))


def down(fn):
    with localcontext() as c:
        c.prec, c.rounding = PREC, ROUND_FLOOR
        return +fn()


def up(fn):
    with localcontext() as c:
        c.prec, c.rounding = PREC, ROUND_CEILING
        return +fn()


class Interval:
    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi=None):
        self.lo, self.hi = lo, lo if hi is None else hi
        assert self.lo <= self.hi

    @classmethod
    def rational(cls, x):
        n, d = Decimal(x.numerator), Decimal(x.denominator)
        return cls(down(lambda: n/d), up(lambda: n/d))

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __add__(self, other):
        other = as_interval(other)
        return Interval(down(lambda: self.lo+other.lo),
                        up(lambda: self.hi+other.hi))

    __radd__ = __add__

    def __sub__(self, other):
        return self + (-as_interval(other))

    def __rsub__(self, other):
        return as_interval(other)-self

    def __mul__(self, other):
        other = as_interval(other)
        lows = [down(lambda a=a, b=b: a*b)
                for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        highs = [up(lambda a=a, b=b: a*b)
                 for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        return Interval(min(lows), max(highs))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = as_interval(other)
        assert other.lo > 0
        one = Decimal(1)
        return self * Interval(down(lambda: one/other.hi),
                               up(lambda: one/other.lo))


def as_interval(x):
    if isinstance(x, Interval):
        return x
    if isinstance(x, F):
        return Interval.rational(x)
    if isinstance(x, int):
        return Interval(Decimal(x))
    raise TypeError(type(x))


def matrix(A):
    return [[Interval.rational(A[i][j]) for j in range(2)] for i in range(2)]


def determinant(A):
    return A[0][0]*A[1][1]-A[0][1]*A[1][0]


def schur(D, B, S):
    delta = determinant(S)
    assert S[0][0].lo > 0 and delta.lo > 0
    inv = [[S[1][1]/delta, (-S[0][1])/delta],
           [(-S[1][0])/delta, S[0][0]/delta]]
    invB = [[sum(inv[i][r]*B[r][j] for r in range(2)) for j in range(2)]
            for i in range(2)]
    product = [[sum(B[r][i]*invB[r][j] for r in range(2)) for j in range(2)]
               for i in range(2)]
    return [[D[i][j]-product[i][j] for j in range(2)] for i in range(2)]


def endpoint(core, n, t, tau):
    nodes, diagonal, off = core.assemble_blocks(
        n, t, t, TARGET, tangent_tau=tau)
    # The number of added special cells depends on whether 1/3 and 2/3 are
    # already uniform-grid nodes (they are when n=3000).  Validate the actual
    # mesh rather than assuming a fixed n+6 count.
    assert len(nodes)-1 >= n
    assert nodes[0] == 0 and nodes[-1] == 1
    assert F(1, 3) in nodes and F(1, 2) in nodes and F(2, 3) in nodes
    assert set(off) == set(range(len(diagonal)-1))
    state = matrix(diagonal[0])
    min_pivot, min_det = state[0][0].lo, determinant(state).lo
    assert min_pivot > 0 and min_det > 0
    for index in range(len(diagonal)-1):
        state = schur(matrix(diagonal[index+1]), matrix(off[index]), state)
        det = determinant(state)
        assert state[0][0].lo > 0 and det.lo > 0, (n, t, tau, index)
        min_pivot = min(min_pivot, state[0][0].lo)
        min_det = min(min_det, det.lo)
    return min_pivot, min_det


def sign_audit(core, n, left, right, tau):
    ra, rb = F(17310783, 10**8), F(17310785, 10**8)
    sb = F(1874016010, 10**10)
    ba, bb = F(155969842, 10**8), F(155969843, 10**8)
    nodes = core.make_nodes(n, rb, sb)
    counts = {"negative": 0, "positive": 0, "crossing": 0}
    for j, (a, b) in enumerate(zip(nodes[:-1], nodes[1:])):
        if j in (0, len(nodes)-2):
            continue
        xl = a if b <= F(1, 2) else 1-b
        xr = b if b <= F(1, 2) else 1-a
        if xr <= ra:
            phase = "outer"
        elif xr <= rb:
            phase = "outer_to_free"
        elif xr <= sb:
            phase = "free_or_central"
        else:
            phase = "central"
        potential = core.potential_upper(xl, phase, ra, rb, ba, bb)
        inside = a >= F(1, 3) and b <= F(2, 3)
        weight = potential + (TARGET if inside else 0)
        c0 = (2*tau-8*weight)*left-tau*tau
        c1 = (2*tau-8*weight)*right-tau*tau
        if c0 < 0 and c1 < 0:
            counts["negative"] += 1
        elif c0 >= 0 and c1 >= 0:
            counts["positive"] += 1
        else:
            counts["crossing"] += 1
    assert sum(counts.values()) == len(nodes)-3

    # Exact tangent direction and wall branch.  Positive endpoint tangent
    # masses make the optional negative-mass wall correction identically zero.
    h = nodes[1]-nodes[0]
    for t in (left, right):
        mass = 2*tau*t-tau*tau
        assert t*t-mass == (t-tau)**2
        assert mass > 0
        assert 1-F(4, 3)*t*h*h > 0
    return counts


def synthesis():
    A = F(37973, 10000)
    assert POINTS[0] == A and A/POINTS[0] == 1
    assert len(CELLS) == 13
    assert all(a < b for a, b in zip(POINTS[:-1], POINTS[1:]))

    # Coefficients of 8t(R-J) in the frozen form.
    t = F(13)
    assert (F(1), 2*t, t*t, -8*t, -8*t) == (
        F(1), F(26), F(169), F(-104), F(-104))

    high_margin = F(344)-F(324)-F(6850, 344)
    assert high_margin == F(15, 172) > 0
    assert 1+F(6850, 344**2) > 0

    tau, sigma = F(324), F(274)
    c, d = F(16, 3), F(160, 3)
    M = [[tau*F(11, 400)-1, -c, -d],
         [-c, 3*tau-sigma-c*c-576, -c*d],
         [-d, -c*d, 16*sigma-d*d]]
    p1 = M[0][0]
    p2 = M[0][0]*M[1][1]-M[0][1]**2
    p3 = (M[0][0]*(M[1][1]*M[2][2]-M[1][2]**2)
          -M[0][1]*(M[1][0]*M[2][2]-M[1][2]*M[2][0])
          +M[0][2]*(M[1][0]*M[2][1]-M[1][1]*M[2][0]))
    assert (p1, p2, p3) == (F(791, 100), F(35579, 50), F(689968, 25))
    return high_margin, (p1, p2, p3)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--cell", type=int, choices=range(len(CELLS)))
    args = parser.parse_args()
    source = CORE/"prototype_hermite_complementarity.py"
    assert hashlib.sha256(source.read_bytes()).hexdigest() == CORE_HASH
    sys.path.insert(0, str(CORE))
    import prototype_hermite_complementarity as core

    margin, minors = synthesis()
    indices = [args.cell] if args.cell is not None else range(len(CELLS))
    for index in indices:
        left, right, tau, n = CELLS[index]
        counts = sign_audit(core, n, left, right, tau)
        lhs = endpoint(core, n, left, tau)
        rhs = endpoint(core, n, right, tau)
        print("PASS cell", index, left, right, "tau", tau, "n", n, counts)
        print(" left min pivot/determinant", *lhs)
        print(" right min pivot/determinant", *rhs)
    print("PASS exact high margin", margin)
    print("PASS optimized multiplier principal minors", *minors)
    print("PASS normalization and 13-cell closed cover")
    print("PASS conditional all-real unit compact gap")


if __name__ == "__main__":
    main()
