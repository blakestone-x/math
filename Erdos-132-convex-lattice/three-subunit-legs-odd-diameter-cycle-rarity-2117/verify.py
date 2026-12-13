"""Exact arithmetic diagnostics, not a search over feasible polygons."""
from fractions import Fraction as F
from itertools import product


def guards():
    up = F(22,7)
    # Section 3: displacement and the fixed-angle comparison.
    assert F(1,4)**2 < 3*F(".15")**2
    assert (F("6.25")*F(".15"))**2 < 3
    assert 1-F(1,20) > F(".974")**2
    for d0,d1 in [(F(1),F(7,6)),(F(7,6),F(5,4))]:
        assert 2*F(".974") > d1
        assert (2*F(".974")-d1)**2*(4*d0**2-1) > F("6.5")**2*(d1-1)/(4*d1)
    # Section 3: angle-sum and endpoint bounds.
    assert up/5 < F(".63") and up/9 < F(".35")
    assert F(3,10)-F(".8")/9 > F(1,6)
    c = F(".939")
    assert c*c > F(3,4) and 8*c**3-6*c-1 < 0
    assert 1/(2*c-1) < F("1.14") and F("1.14")**2 < F("1.3")
    assert F("1.3")*F(".63") < F(".82")
    assert 1-F("1.3")*F(".315")**2 > F(".93")**2
    assert F(".82")/F(".93") < F(".9")
    assert F(".82")*F(".315")/F(".93") < F(".4")
    assert 10-16*F(".58")**2 > 0
    assert (10-16*F(".58")**2)**2 > 4*5
    assert F("1.16")-F(".1")*F(".35") == F("1.125") > 1/F(".93")
    # Section 4: two stages of the strict angle and opposite-flank estimates.
    assert (1-(up/12)**2/6)**2*F(3,16) > F(".42")**2
    assert up/(3*F("2.42")) < F(".434")
    assert 1-F(".434")**2/2 > F(".90")
    assert 1-F(".217")**2/6 > F(".99")
    assert F(".99")*F(".90")/2 > F(".445")
    assert up/(3*F("2.445")) < F(".429")
    assert 1-F("1.3")*(F(".429")/2)**2 > F(".96")**2
    assert F(".14")/F(".96") < F(".15")
    assert F(".14")/(2*F(".96")) < F(".074")
    assert F("1.574")*F(".429") < F(".676")
    assert 1-F(".676")**2/2 > F(".77")
    assert (F("1.54")-F(".15"))*F(".99")*F(".93")/2 > F(".639")
    assert F(".639")+F(".445")-F(".075") > 1


def sc(u):
    return 2*u/(1+u*u), (1-u*u)/(1+u*u)


def identities():
    rows = 0
    for i,j,k in product(range(2,15), range(1,14), range(2,15)):
        if min(i,k)<=j:
            continue
        sx,cx = sc(F(i,60))
        sy,cy = sc(F(j,60))
        ss,cs = sc(F(k,60))
        for D in (F(103,100),F(11,10),F(7,6),F(5,4)):
            b,u = 2*D*sy,2*D*ss
            Jx = 2*b*(sx*cy+cx*sy)-b*b
            Jt = 2*u*(sx*cs+cx*ss)-u*u
            sp,cp = ss*cy+cs*sy,cs*cy-ss*sy
            assert Jt-Jx == 4*D*(ss*cy-cs*sy)*((cx-D)*sp+sx*cp)
            assert 2*b*(sx*cy+cx*sy-sy) == Jx+(D-1)*b*b/D
            rows += 1
    return rows


def counts():
    rows = 0
    for lengths in product(range(12),repeat=3):
        for subset in product((0,1),repeat=3):
            critical = [n for n,take in zip(lengths,subset) if take]
            a,M = len(critical),sum(critical)
            if not a or min(critical)==0 or M<2:
                continue
            for lower in range(4):
                # lower = 3-k_d. All three blocks critical implies
                # identical missing lengths, hence 0 or 3 below d.
                if a==3 and lower not in (0,3):
                    continue
                for N in range(M+a+1):
                    # Most favorable r=M; exact implications of (3).
                    if M < M+a-N+lower+2:
                        continue
                    rows+=1
                    assert N>=a+2+lower
                    if N <= M-a:  # only interiors
                        assert M>=2*a+2 and M>=4 and M+a>=5
                    if N <= 2*a:  # only boundaries
                        assert a>=2 and lower==0
    return rows


if __name__ == "__main__":
    guards()
    print("PASS: rational bounds")
    print("PASS: shifted-sine and flank identities:",identities())
    print("PASS: critical-block counts:",counts())
