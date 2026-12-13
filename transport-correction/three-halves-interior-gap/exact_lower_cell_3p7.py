#!/usr/bin/env python3
"""Directed-decimal continuum certificate for lambda>3.82 on one t cell.

All finite-element matrices are first assembled as exact Fractions by the
Hermite-complementarity prototype.  Only the block LDL decision is converted
to outward-rounded Decimal intervals.  A PASS requires every interval pivot
and every interval determinant to have a strictly positive lower endpoint.
"""

from decimal import Decimal, localcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction as F
import argparse

from prototype_hermite_complementarity import assemble_blocks


PREC = 120


def check_pi_lower():
    """Directed Machin/alternating-series proof that pi>3.14159."""
    x, y = F(1, 5), F(1, 239)
    atan5_lo = x-x**3/3+x**5/5-x**7/7
    atan239_hi = y-y**3/3+y**5/5
    pi_lo = 4*(4*atan5_lo-atan239_hi)
    assert pi_lo > F(314159, 100000)


def rd(fn):
    with localcontext() as c:
        c.prec = PREC
        c.rounding = ROUND_FLOOR
        return +fn(c)


def ru(fn):
    with localcontext() as c:
        c.prec = PREC
        c.rounding = ROUND_CEILING
        return +fn(c)


class I:
    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi=None):
        self.lo = lo
        self.hi = lo if hi is None else hi
        assert self.lo <= self.hi

    @staticmethod
    def fraction(q):
        n, d = Decimal(q.numerator), Decimal(q.denominator)
        return I(rd(lambda c: n/d), ru(lambda c: n/d))

    def __add__(self, other):
        other = as_i(other)
        return I(rd(lambda c: self.lo+other.lo),
                 ru(lambda c: self.hi+other.hi))

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-as_i(other))

    def __rsub__(self, other):
        return as_i(other) - self

    def __mul__(self, other):
        other = as_i(other)
        lows = [rd(lambda c, a=a, b=b: a*b)
                for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        highs = [ru(lambda c, a=a, b=b: a*b)
                 for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        return I(min(lows), max(highs))

    __rmul__ = __mul__

    def reciprocal_positive(self):
        assert self.lo > 0
        one = Decimal(1)
        return I(rd(lambda c: one/self.hi), ru(lambda c: one/self.lo))

    def __truediv__(self, other):
        other = as_i(other)
        return self * other.reciprocal_positive()

    def width(self):
        return self.hi-self.lo


def as_i(x):
    if isinstance(x, I): return x
    if isinstance(x, F): return I.fraction(x)
    if isinstance(x, int): return I(Decimal(x))
    raise TypeError(type(x))


def to_interval_matrix(A):
    return [[I.fraction(x) for x in row] for row in A]


def schur_update(D, B, S):
    """Symmetric 2x2 Schur update D-B^T S^{-1}B."""
    a, b, d = S[0][0], S[0][1], S[1][1]
    det = a*d-b*b
    assert a.lo > 0 and det.lo > 0
    ia, ib, idd = d/det, (-b)/det, a/det
    b00, b01 = B[0]
    b10, b11 = B[1]
    p00 = ia*b00*b00 + 2*ib*b00*b10 + idd*b10*b10
    p01 = ia*b00*b01 + ib*(b00*b11+b10*b01) + idd*b10*b11
    p11 = ia*b01*b01 + 2*ib*b01*b11 + idd*b11*b11
    out = [[D[0][0]-p00, D[0][1]-p01],
           [D[0][1]-p01, D[1][1]-p11]]
    return out, det


def decide_blocks(nodes, diag_q, off_q):
    diag = [to_interval_matrix(A) for A in diag_q]
    off = {i:to_interval_matrix(B) for i,B in off_q.items()}
    S = diag[0]
    min_a = S[0][0].lo
    det0 = S[0][0]*S[1][1]-S[0][1]*S[0][1]
    assert min_a > 0 and det0.lo > 0
    min_det = det0.lo
    max_width = max(x.width() for row in S for x in row)
    for i in range(len(diag)-1):
        S, previous_det = schur_update(diag[i+1], off[i], S)
        det = S[0][0]*S[1][1]-S[0][1]*S[0][1]
        assert S[0][0].lo > 0 and det.lo > 0, (i, S[0][0].lo, det.lo)
        min_a = min(min_a, S[0][0].lo)
        min_det = min(min_det, det.lo)
        max_width = max(max_width, *(x.width() for row in S for x in row))
    return len(nodes)-1, min_a, min_det, max_width


def certify(n, ta, tb, target):
    return decide_blocks(*assemble_blocks(n, ta, tb, target))


def certify_tangent_endpoint(n, t, tau, target):
    return decide_blocks(*assemble_blocks(
        n, t, t, target, tangent_tau=tau))


def parse_fraction(text):
    return F(text)


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--n", type=int, default=12000)
    ap.add_argument("--t-left", type=parse_fraction,
                    default=F(15090610,500000))
    ap.add_argument("--t-right", type=parse_fraction,
                    default=F(15090612,500000))
    ap.add_argument("--target", type=parse_fraction, default=F(191,50))
    ap.add_argument("--precision", type=int, default=160)
    args = ap.parse_args()
    PREC = args.precision
    check_pi_lower()
    assert args.t_left <= F(15090611,500000) <= args.t_right
    cells, min_a, min_det, width = certify(
        args.n, args.t_left, args.t_right, args.target)
    print("PASS: directed interval block LDL")
    print("continuum statement: lambda(sqrt(t)) >", args.target,
          "for", args.t_left, "<= t <=", args.t_right)
    print("spatial cells", cells, "decimal precision", PREC)
    print("minimum pivot-a lower endpoint", min_a)
    print("minimum determinant lower endpoint", min_det)
    print("maximum propagated interval width", width)
