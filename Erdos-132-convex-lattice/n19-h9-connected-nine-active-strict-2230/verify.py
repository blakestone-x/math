"""Rational guard checks and a coarse ledger; no geometric realization search."""
from collections import Counter
from fractions import Fraction as F

def guards():
    lo, hi = F('3.14159'), F('3.14160')
    d, m, w = F('1.174'), F('.1962'), F('1.73205')
    assert w*w < 3 and F('2.449')**2 < 6 and F('1.414')**2 < 2
    # On [0,1] use alternating Taylor lower bounds.
    def sin(x):
        assert 0 <= x <= 1
        return x - x**3/6 + x**5/120 - x**7/5040
    def cos(x):
        assert 0 <= x <= 1
        return 1 - x**2/2 + x**4/24 - x**6/720
    tau, a = F('.387'), F('.551')
    assert cos(tau) > (1+1/d)/2 and cos(a) > 1/d
    assert min(6*tau,4*F('1.414')*tau,2*F('2.449')*tau+(d-1)/d)+2*a > hi
    assert m*m+w*m > d*d-1 and d*d-1 < F('.38')
    assert 1-F('.134')*m > F('.969') and F('.134')/w < F('.08')
    assert (d/2+m)**2+F('.6')**2 < 1
    assert (d+m/2)/w < F('1.6')-(d-1)
    q = F('1.283')
    assert 2*sin(q/2) > 1+m and 2*sin(q/2) > q*F('.932')
    assert F('.932')*2*lo-11*m > hi*d
    assert d+2*m < 2*cos(38*hi/180)
    assert 1-w/2 < sin(10*lo/180)
    assert 3*d*m+4*m*m < 1 and m/2 < sin(6*lo/180)
    assert 1+6*(1-1/d)/w < 2*cos(40*hi/180)
    assert (1-6*d*m-9*m*m)/(2*d) > -sin(19*lo/180)
    assert d+3*m < 2*cos(28*hi/180)
    assert (d+F(5,2)*m)**2 < 3*(1-m*m/4)
    assert (1+m)/2 < sin(F('.65')) and cos(F('.65')) > F('.75')
    assert 2-w < F('.27')  # tan(pi/12)=2-sqrt(3)
    assert w-1-hi/6 > F('.208') and F('.208') - F('.405')**3/6 > F(1,8)
    assert m*m < 4*F('.969')*sin(F('.63')-hi/6)**2
    assert cos(F('.63')) > F('.80') and F('2.645')**2 < 7
    assert F('.80')*(F('2.645')-1)/2+w/4 > 1
    assert F(3,4)*d/(d-1) > F('2.24')**2
    assert 2*sin(F('.2')) > F('.38')
    assert cos((hi/3+F('.4'))/2) > F('.74') and 2*F('.74')*F('.68') > 1
    print("rational margins OK")

def ledger():
    rows = Counter()
    # Tuple coordinates: r, i, j, e, o, v, epsilon, L, alpha, k.
    # Missing geometric restrictions are deliberate relaxations.
    for r in (7,8,9):
        u = 9-r
        for i in range(3):
            b = 10-i
            for j in range(6):
                for e in range(5,min(7,r-1)+1):
                    if e+b+j < 20:
                        continue
                    for o in range(3):
                        s = j-o
                        if not 0 <= s <= r-2:
                            continue
                        for v in range(u+1):
                            for eps in range(u-v+1):
                                for L in range(3+2*v):
                                    for alpha in range(10):
                                        if 9-alpha > b-o:
                                            continue
                                        for k in range(1,min(b,2*i+eps-1-alpha)+1):
                                            if 2*s > 2*k+2*(b-9+alpha)+L:
                                                continue
                                            assert e+o >= r
                                            if e+o == r:
                                                assert eps+v == u and L == 2+2*v
                                                assert 2*s == 2*k+2*(b-9+alpha)+L
                                            if o == 2 and e > r-3:
                                                # No selections at 2,3,r-2,r-1.
                                                limit = v if r <= 8 else 2*v
                                                if s > r-6 or L > limit:
                                                    rows["ordinary test"] += 1
                                                    continue
                                                assert (r,e,s) == (8,7,2)
                                                rows["eight centers"] += 1
                                            else:
                                                assert (r,e,o) in ((7,6,1),(8,7,1))
                                                rows[f"all slots r={r}"] += 1
    print("coarse tuples",sum(rows.values()),sorted(rows.items()))

if __name__ == "__main__":
    guards()
    ledger()
