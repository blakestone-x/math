"""Diagnostics for the change of variables, boundary response and constants.

Run with Python 3.10+ and mpmath. The algebraic checks use Fractions.
Bessel evaluations are high precision consistency tests, not interval bounds.
These checks cannot certify an asymptotic or prove novelty.
"""
from fractions import Fraction as F
from math import comb
import mpmath as mp


def delta(poly, m, x):
    a = m - 1
    M = sum(f*x**k for k, f in enumerate(poly))
    W = sum((a*k-1)*f*x**k for k, f in enumerate(poly))
    D = sum((a*k-1)*f*(1-(1+k*(1-x))*x**k)
            for k, f in enumerate(poly) if k)
    assert 0 <= D <= poly[0] and W**2 <= 2*poly[0]*D
    return M, W, D


def discrete():
    # x=y^a gives rational e^(u/a)=1/y. Test (4) after multiplying by u².
    count = 0
    for m in range(2, 7):
        a = m - 1
        for h in (2, 4, 7):
            # Critical law supported on 0 and h.
            c = F(1, (a*h-1)+F(1, m**h))
            f = [(a*h-1)*c] + [F(0)]*(h-1) + [c]
            p = f[0]
            g = sum(f)
            out = [F(0)]*(m*h)
            for i in range(m+1):
                w = comb(m, i)*p**(m-i)*c**i
                out[max(0, h*i-1)] += w/(m if i else 1)
            assert sum(out) == (g**m+a*p**m)/m
            assert sum(out) == a*sum(i*y for i, y in enumerate(out))
            last = None
            for j in range(1, 17):
                y = 1-F(j, 200)
                x = y**a
                M, W, D = delta(f, m, x)
                M1, W1, D1 = delta(out, m, x)
                assert D1 == M**a/x*(D-(1-x)*W**2/M)
                assert (2*x-1)*g**a*D <= D1 <= g**a*D/x
                H = M/y - g
                B = 1/y - 1/(m*y**m) - F(a, m)
                Q = sum(comb(m, l)*g**(m-l)*H**l/m for l in range(2, m+1))
                assert M1/y - sum(out) == g**a*H + Q + p**m*B
                # Q above is u² times Q_j(u) in (4).
                scaled = mp.mpf(Q.numerator)/Q.denominator / (
                    a*mp.log(mp.mpf(y.numerator)/y.denominator))**2
                assert last is None or scaled >= last
                last = scaled
                count += 1
    return count


def continuum():
    # Evaluate the ODE, then recover the time-zero response from two
    # Bessel functions.  Compare to the independent initial-law formula.
    count = 0
    worst = mp.mpf(0)
    for b in map(mp.mpf, ('0.25','0.5','0.99','1','1.01','1.5','1.9','2')):
        nu = (1+b)/2
        a = 3
        C = (mp.sqrt(mp.pi)*b*(b+1) /
             (2**(b+1)*a*mp.gamma(nu)*mp.gamma(2-b/2)))
        def D(t, s):
            x = s*t/2
            return s*mp.besselk(nu-1,x)/mp.besselk(nu,x)
        for s in map(mp.mpf, ('0.4','2.25')):
            t = mp.mpf('0.8')
            res = mp.diff(lambda r: D(r,s), t)-b*D(t,s)/t-(D(t,s)**2-s*s)/2
            assert abs(res) < mp.mpf('1e-70')
            if b == 2:
                target = -a*(s-1)/6
            elif b == 1:
                target = -a*mp.log(s)/2
            else:
                target = a*(2-b)*mp.gamma(1-b)*(s**(b-1)-1)/(b*(b+1))
            t = mp.mpf('1e-35')
            err = abs((D(t,s)/(s*s)-D(t,1))/(C*t**b)-target)
            worst = max(worst,err)
            assert err < mp.mpf('1e-27')
            count += 1
    return count, mp.nstr(worst, 5)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    mp.mp.dps = 105
    print('Exact discrete identities checked on', discrete(), 'cases')
    print('ODE and boundary cases, largest numerical discrepancy', continuum())
