"""Polynomial moments and local gradient checks for the analytic lower construction.

Use python3 -B lower_check.py. The moment checks are rational. Floating-point
checks use coordinates divided by rho so that the local variables stay
resolvable. No final PDE is being solved by this script.
"""
from fractions import Fraction as Q
from math import exp, log, pi, sqrt

if not __debug__:
    raise RuntimeError('Enable Python assertions.')


def spherical_moment(j, d):
    """Exact E[T^(2j)]."""
    s = Q(1)
    for i in range(j):
        s *= Q(1 + 2*i, d + 2*i)
    return s


def resonance(d, n):
    # T^2 is beta(1/2,(d-1)/2). Integrate the binomial basis against it.
    prob = Q(1)
    for i in range(n):
        prob *= Q(d - 1 + 2*i, d + 2*i)
    a, total, first = Q(0), Q(0), Q(0)
    for j in range(n+1):
        cond = Q(1 + 2*j, d + 2*n)
        total += prob
        first += prob*cond
        if j*d > n:
            a += prob*(d*cond - 1)/2
        if j != n:
            prob *= Q((n-j)*(2*j+1), (j+1)*(d-1+2*(n-j-1)))
    assert total == 1 and first == Q(1, d)
    return a


def independent(d, n):
    # Expand the polynomial in powers of T^2 instead.
    from math import comb
    a = Q(0)
    for j in range(n//d+1, n+1):
        for i in range(n-j+1):
            coeff = comb(n, j)*comb(n-j, i)*(-1)**i
            a += coeff*(d*spherical_moment(i+j+1, d)-spherical_moment(i+j, d))/2
    return a


def rate_checks():
    for d in [2, 3, 4, 8, 19]:
        m2, m4 = spherical_moment(1, d), spherical_moment(2, d)
        assert (d*d*m4 - 2*d*m2 + 1)/(d-1)**2 == Q(2, (d-1)*(d+2))
        assert resonance(d, 1) == Q(d-1, d*(d+2))
        for n in [1, 2, 3, 5, 11, 16]:
            assert independent(d, n) == resonance(d, n)
    print('Exact checks passed for five dimensions and six binomial degrees.')
    for d, limit in [(2, pi), (3, sqrt(3))]:
        for n in [1, 8, 64, 512, 2048]:
            cost = 1 / (d * resonance(d, n))
            print(f'd={d} degree parameter={n:4}  1/(d*A)={float(cost):.8f}')
            assert cost > limit
        assert abs(cost-limit) < 0.002


def cylinder(d, eps):
    # Equation (1), F(t)=t^2, no harmonics of degree 4 and above.
    lam = .8*eps
    q = (1+lam/d)/(2*d)
    a = (d-1)/(d*(d+2))
    lr = q/(lam*a) + .5
    rho = exp(-lr)
    assert abs(-q+lam*a*lr - lam*a/2) < 1.e-14
    count = 0
    worst = -float('inf')
    for i in range(21):
        for j in range(21):
            y = .015*sqrt(eps)*i/20
            z = -.4-.2*j/20
            r2 = y*y+z*z
            L = lr-.5*log(r2)
            p = (z*z-y*y/(d-1))/r2
            uy = -2*q*y+lam*a*(-2*L*y/(d-1)-p*y)
            uz = -2*q*z+lam*a*(2*L*z-p*z)
            dist_d = ((1-z)**2+y*y)**(d/2)
            img_d = (1-2*rho*rho*z+rho**4*r2)**(d/2)
            gy = -y/dist_d + rho**(d+2)*y/img_d
            gz = (1-z)/dist_d + rho**d*(-1+rho*rho*z)/img_d
            assert uz < 0 and gz > 0
            dot = (gy*uy+gz*uz)/eps
            assert dot < 0
            worst = max(worst, dot)
            count += 1
    print(f'd={d} eps={eps:.2f}  log(1/rho)={lr:.4f}  max scaled dot={worst:.7f}')
    return count


if __name__ == '__main__':
    rate_checks()
    samples = sum(cylinder(d, eps) for d in [2, 3, 8] for eps in [.10, .05, .02])
    print(f'Negative free-gradient sign at all {samples} local samples.')
