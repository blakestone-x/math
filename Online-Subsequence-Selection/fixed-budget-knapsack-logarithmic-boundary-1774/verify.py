"""Exact diagnostics, not a substitute for the analytic proof. Python 3.9+."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb, factorial
from functools import lru_cache

if not __debug__:
    raise SystemExit("enable assertions")


def dual_tests():
    # No positive density is needed for the samplewise claims.
    offers = [(1, 1), (1, 2), (1, 4), (1, 7), (2, 1), (2, 4), (3, 5), (3, 6)]
    cases = ties = units = 0
    for k in range(6):
        for a in combinations_with_replacement(offers, k):
            order = sorted(a, key=lambda p: F(p[1], p[0]))
            pts = {F(r, w) for r, w in a}
            for cap in (1, 2, 4, 7):
                money = cap
                frac = F(0)
                for r, w in order:
                    take = min(money, w)
                    frac += F(take*r, w)
                    money -= take
                integer = max(sum(r for r, w in b) for b in
                              (tuple(a[i] for i in range(k) if mask >> i & 1)
                               for mask in range(1 << k))
                              if sum(w for r, w in b) <= cap)
                assert 0 <= frac-integer <= 3
                if all(r == 1 for r, w in a):
                    assert integer == frac // 1
                    units += 1

                def dual(p):
                    return cap*p+sum(max(0, r-w*p) for r, w in a)
                assert frac == min(map(dual, pts | {0}))
                for p in (F(1), F(1, 2), F(2, 3)):
                    # Integrate slopes in price, rather than the scaled
                    # variable of (16); all breakpoints known exactly.
                    grid = sorted(pts | {0, p})
                    loss = F(0)
                    for l, h in zip(grid, grid[1:]):
                        s = cap - sum(w for r, w in a if 2*r > w*(l+h))
                        loss += (h-l)*max(0, s if h <= p else -s)
                    assert loss == dual(p)-frac
                    cases += 1
                    ties += int(len(pts) < k or p in pts)
    print("sample dual + slope integral:", cases, "tie cases:", ties,
          "unit floor tests:", units)


def drift_tests():
    # Offers have independent R and T; T has law t^d on [0,1].
    # Conditional on acceptance, U=T/y has moments d/(d+j).
    # Null arrivals and a heterogeneous reward law are included.
    count = 0
    for i in range(1, 12):
        for j in range(1, 12):
            d = F(i, j)
            g = d/(d+1)
            for m in (2, 3, 5, 11):
                y = F(1, m**j)
                prob = F(1, m**i)
                for law in (((F(1), 1),), ((F(2, 3), 1),),
                            ((F(1, 3), 1), (F(2, 3), 4)),
                            ((F(1, 5), 2), (F(3, 7), 5))):
                    L = sum(p*r for p, r in law)
                    J = sum(p*r*r for p, r in law)
                    h = L*prob
                    u = h*g*y
                    # ξ=1-Y/u, so u'/u=1+ξ/(k-1).
                    e = 1
                    e2 = 1
                    for p, r in law:
                        s = r*y/u
                        e -= p*prob*s*g
                        e2 += p*prob*(-2*s*g+s*s*d/(d+2))
                    # Direct expansion of h(u')/h(u)=(u'/u)^g.
                    drift = -h*g*(g-1)*e2/2
                    var = J*y*y*prob*d/(d+2)-u*u
                    a = var/(2*y*y*d*h)
                    assert e == 0 and drift == a
                    assert a == J/(2*L*(d+2))-h*d/(2*(d+1)**2)
                    # log(z')-log(z) to first order has coefficient
                    # -1+g ξ, and any varying a contributes a multiple
                    # of E ξ. The fixed-budget scale is k^(1-g).
                    assert 1-g*e == 1 and 1-g == 1/(d+1)
                    if all(r == 1 for p, r in law):
                        assert (1-g)/(2*(d+2)) == 1/(2*(d+1)*(d+2))
                        assert F(1, 2)+1/(2*(d+2)) == (d+3)/(2*(d+2))
                    count += 1
    print("power-law local drift profiles:", count)


@lru_cache(None)
def poly(d, j):
    # Coefficients of (sum_{i<d} t^i/i!)^j.
    if j == 0:
        return (F(1),)
    a = poly(d, j-1)
    b = [F(0)]*(len(a)+d-1)
    for i in range(d):
        for h, x in enumerate(a):
            b[i+h] += x/factorial(i)
    return tuple(b)


@lru_cache(None)
def inverse_moment(d, k, h):
    # H=1+sum_{i<k} X_i, X_i iid with density d*x^(d-1).
    # E H^(-d(k+h)) via gamma integral, using the transform
    # d! t^-d (1-exp(-t)*sum_{i<d} t^i/i!). Integrate monomials.
    s = F(0)
    for j in range(k):
        m = d*(1+h)
        inner = sum(c*factorial(m+r-1)/(j+1)**(m+r)
                    for r, c in enumerate(poly(d, j)))
        s += (-1)**j*comb(k-1, j)*inner
    return s*factorial(d)**(k-1)/factorial(d*(k+h)-1)


def tails(n, d):
    # Capacity 1, iid cdf x^d. Condition on the kth smallest mark:
    # its dth power is Beta(k,n-k+1) and the earlier k-1 marks
    # divided by that mark are iid in random order, independent of it.
    # Thus P(N >= k) = E[BetaCDF(H^-d)].
    last = 1
    for k in range(1, n+1):
        p = k*comb(n, k)*sum((-1)**h*comb(n-k, h)*inverse_moment(d, k, h)/(k+h)
                             for h in range(n-k+1))
        assert 0 <= p <= last
        if k == n:  # independent simplex integral
            assert p == F(factorial(d)**n, factorial(n*d))
        last = p
        yield p


def finite_prophet():
    # Uniform order statistics at capacity one also have the pure
    # birth representation of the Gnedin/CFW spacings identity.
    pmf = [F(1)]
    count = 0
    for n in range(1, 33):
        nxt = [F(0)]*(n+1)
        for k, p in enumerate(pmf):
            nxt[k+1] += p/(k+1)
            nxt[k] += k*p/(k+1)
        pmf = nxt
        a = list(tails(n, 1))
        assert a == [sum(pmf[k:]) for k in range(1, n+1)]
        count += n
    print("uniform exact tails vs pure birth:", count)
    # Cover rational and irrational fluid benchmarks.
    for d, n in ((1, 32), (2, 12), (2, 54), (3, 32)):
        p = sum(tails(n, d))
        # Exact integer enclosure of 10^7 H by binary search.
        unit = 10**7
        lo, hi = 0, (n+1)*unit
        while hi-lo > 1:
            j = (lo+hi)//2
            if j**(d+1)*d**d <= n*unit**(d+1)*(d+1)**d:
                lo = j
            else:
                hi = j
        deficit = lo - ((unit*p.numerator)//p.denominator)
        assert p**(d+1)*d**d <= n*(d+1)**d
        print("d=%d n=%d 10^7*(fluid - prophet) in [%d,%d]; limiting gap %s"
              % (d, n, deficit-1, deficit+1, F(d+3, 2*(d+2))))


if __name__ == "__main__":
    dual_tests()
    drift_tests()
    finite_prophet()
    print("PASS")

