"""Exact rational guards and the aligned-nonagon family of the theorem.

The proof of the cycle bounds is analytic, not an extrapolation from
these checks. No external packages or floating-point comparisons.
"""
from fractions import Fraction as F


def guards():
    c = F(".9")
    assert 8*c**3 - 4*c**2 - 4*c + 1 < 0
    assert c*c > F(3, 4)
    assert 24*F(3, 4) - 8 - 4 > 0
    assert 4*c**3 - 3*c > F(".2")
    assert F(".44")**2 > 1-c*c
    assert F("1.54")**2 < F("2.4")
    assert 4*F(".44") < F(".54")*(1+F(".54")+2*c)


def nonagons():
    # In this diagnostic only, rescale to L=1: R=1/sqrt(3); d=B/L;
    # r and q are correspondingly rescaled, so c is unchanged.
    # All intervals are open. The cubic is strictly increasing here.
    cl, ch = F(".93969"), F(".93970")
    f = lambda c: 8*c**3 - 6*c - 1
    assert f(cl) < 0 < f(ch) and cl**2 > F(3, 4)
    Al, Ah = F(".57735"), F(".57736")
    assert Al**2 < F(1, 3) < Ah**2
    rl, rh = F(".4377"), F(".4379")
    # Outer-rank-4 squared distance is A^2 + x^2 + 2Axc.
    lo = lambda x: F(1, 3) + x*x + 2*Al*x*cl
    hi = lambda x: F(1, 3) + x*x + 2*Ah*x*ch
    assert hi(rl) < 1 < lo(rh)
    dl, dh = F(".8817"), F(".8821")
    assert dl**2 < F(1, 3) + rl*rl + Al*rl
    assert dh**2 > F(1, 3) + rh*rh + Ah*rh
    ql, qh = F(".3165"), F(".3175")
    assert hi(ql) < dl**2 < dh**2 < lo(qh)
    assert lo(Al) > 1 > dh > dl > 2*rh
    assert dl**2 > F(2, 3)
    assert 2*(2*cl**2-1)**2 - 1 > 0
    assert 0 < rl-qh < rh-ql < Al-rh
    assert (rh-ql)**2 < 4*ql**2*(1-ch**2)
    count = 0
    for mask in range(1, 511):
        # radii 0,1,2 denote R,r,q respectively.
        sites = [(a,k) for a in range(3) for k in range(9)
                 if a < 2 or mask >> k & 1]
        t = mask.bit_count()
        totals = [0, 0, 0, 0]
        for idx, (a,k) in enumerate(sites):
            for b,l in sites[idx+1:]:
                off = min((k-l) % 9, (l-k) % 9)
                totals[0] += (a,b,off) == (0,0,4)
                totals[1] += (a,b,off) in {(0,0,3), (0,1,4)}
                totals[2] += (a,b,off) in {(0,1,3), (0,2,4)}
                totals[3] += (a,b,off) == (1,2,0)
        assert totals == [9, 27, 18+2*t, t]
        assert min(totals[1:3]) > len(sites)
        count += 1
    return count


if __name__ == "__main__":
    guards()
    print("PASS: rational guards; nonagon subsets:", nonagons())
    orders = 0
    for n in range(15, 100001):
        h = 2*(n//5)+1   # nearest odd to 2n/5, ties upward
        t = n-2*h
        assert h >= 7 and 0 < t < h
        assert 5*min(3*h, 2*h+2*t) >= 6*n-15
        assert 2*t < n < min(3*h, 2*h+2*t)
        orders += 1
    print("PASS: integer orders:", orders)
    from math import gcd
    cases = 0
    for h in range(7, 502, 2):
        m = h//2
        assert gcd(m,h) == 1
        for t in range(1, h):
            n = 2*h+t
            assert 2*t < n < min(3*h, 2*h+2*t)
            cases += 1
    print("PASS: odd polygon/count parameters:", cases)
