"""Rational certificate for the exact phase extrema.

Requires the 25-profile theorem in degree_envelope.py. The arctanh series
bounds logarithms. All inequalities use fractions and integers only.
"""
from fractions import Fraction as Q
from functools import cache
from math import isqrt

from degree_envelope import M, L, PROFILES, profile, integer_point


LOW = Q(64337, 8448)-12
TEST = Q(-21267, 5000)  # -4.2534
UPPER = Q(-4253, 1000)
SCALE = 10**24
A = 48+Q(16*isqrt(6*SCALE**2), SCALE)
B = A+Q(16, SCALE)
assert (A-48)**2 < 1536 < (B-48)**2 and 87 < A < B < 88


def ln_interval(x, terms=20):
    """Bound ln(x) by summing 2 atanh((x-1)/(x+1))."""
    z = (x-1)/(x+1)
    assert abs(z) <= Q(1, 3)
    t = 2*sum(z**(2*i+1)/(2*i+1) for i in range(terms))
    err = 2*abs(z)**(2*terms+1)/((2*terms+1)*(1-z*z))
    return t-err, t+err


LN2_LO, LN2_HI = ln_interval(Q(2))


@cache
def log_interval(x):
    lo, hi = ln_interval(Q(x, 64))
    values = [6+a/b for a in (lo, hi) for b in (LN2_LO, LN2_HI)]
    return min(values), max(values)


def programs():
    for b, aa in PROFILES.items():
        for a in aa:
            ds = profile(a, b)
            penalty = sum((d-2)*(d-3)*(L//(6*d)) for d in ds)
            remain = 0
            merges = []
            for d in ds[:-1]:
                merges.append((remain, remain+d-1))
                remain += d-1
            yield ds, penalty, merges


def cells():
    plans = list(programs())
    assert len(plans) == 25
    left = integer_point(M, plans)
    for s in range(M, 2*M):
        right = integer_point(s+1, plans)
        polys = {}
        for j, (ds, penalty, _) in enumerate(plans):
            a, b, c = Q(penalty, L), Q(right[j]-left[j]-penalty, L), Q(left[j], L)
            assert 0 < a < 3 and b > 0
            polys[ds.count(4), ds[-1]] = (a,b,c)
        yield s, polys
        left = right


def bounds(s, poly, C, l, u):
    """Enclose G and G' for the given polynomial and interval l <= x <= u.

    G(x) = x^2(P_plan(x)-C) + 2U(x) is the smooth part of the cost.
    """
    assert s <= l <= u <= s+1
    a,b,c = poly
    rl, ru = l-s, u-s
    gl = 4-2*log_interval(u)[1]-C
    gu = 4-2*log_interval(l)[0]-C
    assert gl <= gu < 0

    def squares(r):
        return (2*M-s-1)+(1+r)**2+4*(s-M)

    lo = u*u*gl-4*M*u+a*rl**2+b*rl+c-2*squares(ru)
    hi = l*l*gu-4*M*l+a*ru**2+b*ru+c-2*squares(rl)
    dlo = 2*u*gl-2*u/LN2_LO-4*M+2*a*rl+b-4*(1+ru)
    dhi = 2*l*gu-2*l/LN2_HI-4*M+2*a*ru+b-4*(1+rl)
    assert lo <= hi and dlo <= dhi
    return lo, hi, dlo, dhi


def peak(polys):
    # x*=48+16 sqrt(6), r*=x*-87, r*^2+78 r*-15=0.
    a,b,c = polys[6,13]
    tied = set()
    for d, (f,g,h) in polys.items():
        slope = g-b-78*(f-a)
        const = h-c+15*(f-a)
        if slope == const == 0:
            tied.add(d)
        else:
            assert min(slope*(x-87)+const for x in (A,B)) > 0
    assert tied == {(6,13), (12,13)}
    lo = bounds(87, polys[6,13], TEST, A, B)[0]
    hi = bounds(87, polys[6,13], UPPER, A, B)[1]
    # 0 <= U <= 1/3 shows TEST < P(x*) < UPPER.
    assert lo > Q(2,3) and hi < 0
    # At C=P(x*), the derivative decreases as C increases.
    left = bounds(87, polys[12,13], UPPER, A, B)[2]
    right = bounds(87, polys[6,13], TEST, A, B)[3]
    assert left > 4 and right < -4
    print("Peak ties among the 25 realizable profiles", sorted(tied))
    print("Left G' > 4 and right G' < -4")

    h = 30
    u0 = sum((A*2**j-round(A*2**j))**2 / 4**j for j in range(h))
    ul = u0-2*(B-A)
    uh = u0+2*(B-A)+Q(1,3*4**h)
    g, v, _, _ = bounds(87, polys[6,13], TEST, A, B)
    assert g > 2*uh
    pl, ph = TEST+(g-2*uh)/B**2, TEST+(v-2*ul)/A**2
    assert Q(-425329358709949,10**14) < pl <= ph < Q(-425329358709948,10**14)
    print("-4.25329358709949 < P(48+16 sqrt(6)) < -4.25329358709948")


def main():
    assert __debug__
    assert Q(-22, 5) < LOW < TEST < UPPER
    for s, polys in cells():
        mid = s+Q(1,2)
        # Lower certificate at both endpoints and midpoint for each plan.
        for poly in polys.values():
            a,b,c = poly
            for x in (s,s+1):
                if x == 64:  # log2(64)=6 exactly
                    r = x-s
                    squares = 2*M-s-1+(1+r)**2+4*(s-M)
                    assert x*x*(4-12-LOW)-4*M*x+a*r*r+b*r+c-2*squares >= 0
                else:
                    assert bounds(s, poly, LOW, x, x)[0] > 0
            assert bounds(s, poly, LOW, mid, mid)[0] > 2

        # Upper certificate using one tangent on each nonpeak cell.
        if s == 87:
            peak(polys)
        else:
            check = []
            for poly in polys.values():
                _, hi, dlo, dhi = bounds(s, poly, TEST, mid, mid)
                check.append(hi+max(abs(dlo), abs(dhi))/2)
            assert min(check) < 0
    print("Lower certificate passed for 45 cells, 25 profiles.")
    print("Upper certificate passed for 44 ordinary cells and one peak cell.")
    print("P(64) =", LOW)


if __name__ == "__main__":
    main()
