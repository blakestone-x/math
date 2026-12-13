"""Check algebra with rational numbers. With --numerical, also test the
one-sided kernel using mpmath quadrature. Neither is a proof of the rate.
"""
import argparse
from fractions import Fraction as Q
from itertools import product
from math import prod

def poch(x, n):
    return prod(x + i for i in range(n))

def check_beta():
    # xi = -i n, relative to the multiplier at zero.  Evaluate the
    # translation differences with 1-u^n=(1-u)(1+...+u^(n-1)).
    checks = 0
    for b in (Q(1, 32), Q(1, 64), Q(1, 127)):
        a = 2*b
        for n in range(17):
            ratio = poch(3+b, n)/poch(3-b, n) if n else Q(1)
            direct = 1 + sum(a * Q(poch(3+b, j), poch(3-b, j+1)) for j in range(n))
            inv = Q(poch(3-b, n), poch(3+b, n))
            assert ratio == direct and direct*inv == 1
            checks += 1
    print("Beta shift, normalized positive and inverse moments:", checks)

def check_split():
    # X=e^(b(x-S)), Y=e^(b(y-S)), arbitrary nonzero values.
    # Test original shifts after the forward multiplier and residual
    # cancellation even for an arbitrary multiplier evaluation L.
    checks = 0
    for X,Y,K,H,L in product(map(Q, (1,2,3)), map(Q, (1,2,5)),
                            map(Q, (-3,1)), map(Q, (-2,4)), map(Q, (-1,0,7))):
        m = 1/(Y**2+Y**-2)
        W = 0
        for s in (-1,1):
            # Multiplication by X**s on the input gives Y**s times
            # (X/Y)**s locally. On K the sign in the kernel reverses.
            assert X**s == Y**s*(X/Y)**s
            W += X**s*m*Y**s*((X/Y)**(-s)*K+L+((X/Y)**(-s)*H-L))
        assert W == K + H
        checks += 1
    print("Both tilt signs, nonconstant weights and residuals:", checks)

def check_variation():
    checks = 0
    for p,v,h,G in product((Q(0),Q(1,3),Q(1)), (Q(0), Q(3,7), Q(12)),
                           (Q(1,20), Q(1)), (Q(-4),Q(0),Q(1,40))):
        a = v+h
        A = (a+1)/a**2
        tau = Q(1,64)
        assert p**2-1/a**2-A*(p**2*v-1) == p**2-1+A*((1-p**2)*v+h)
        assert 1/(a-tau*G) == 1/a+tau*G/a**2+(tau*G)**2/(a**2*(a-tau*G))
        assert p**2*v+1/a == (p*a-1)**2/a + 2*p-p**2*h
        checks += 1
    print("First variation, reciprocal remainder and floor identity:", checks)

def check_exponents():
    # Central localization on I=[T/4,3T/4] in units of beta*T.
    # The transfer L_t g_t + R_t is bounded by exp(-beta*T/4).
    assert -Q(1,4) + Q(1,8) + Q(3,2)*Q(1,16) == -Q(1,32)
    # Real-variable argument, kernel endpoint and cut margins.
    for theta in (Q(5,32), Q(1,4), Q(1,16)):
        assert -theta/2 + Q(3,2)*theta/4 == -theta/8
    assert Q(1,5)-Q(5,32) == Q(27,32)-Q(4,5) == Q(7,160)
    assert Q(1,2)-Q(2,5) == Q(1,10)
    # Reference splice observations x,x-h on [T/3,2T/3+h].
    for h in (-Q(1,24),Q(0),Q(1,24)):
        for x in (Q(1,3),Q(2,3)+h):
            assert all(Q(7,24)<=u<=Q(17,24) for u in (x,x-h))
    # Reverse comparison h in [-T/30,T/30].
    assert all(abs(h)/(1+h) <= Q(1,24) for h in (-Q(1,30),Q(1,30)))
    print("Exponent arithmetic and splice intervals: PASS")

def check_pair():
    # X=e^(beta*(x-S)/2), Y=e^(beta*(y-S)/2).  Each data
    # entry stands for a kernel or residual contribution at y.
    checks = 0
    for X in map(Q,(1,2,3,8)):
        for values in product(map(Q,(-3,-1,1,5)), repeat=3):
            Y = (Q(1,3), Q(1), Q(7))
            data = [(y, v, 1/(y**2+y**-2)) for y,v in zip(Y,values)]
            W = sum(v for y,v,m in data)
            G = sum(v*m for y,v,m in data)
            F = {s: sum(y**s*m*(X/y)*v for y,v,m in data) for s in (-1,1)}
            H = {s: sum(y**s*m*(y/X)*v for y,v,m in data) for s in (-1,1)}
            assert F[1] == X*G and H[-1] == G/X
            assert W == X*H[1]+F[-1]/X
            assert W*G == F[1]*H[1]+F[-1]*H[-1]
            checks += 1
    print("Exact four identities (D) for signed data:",checks)

def check_numerical():
    """Independent integral diagnostics. Use u=exp(s), keep the 1 part
    of the positive tail analytically and drop the negligible remainder.
    The result of floating-point quadrature is not a certified enclosure.
    """
    import mpmath as mp
    mp.mp.dps = 55
    grid = [-100,-40,-14,-6,-2,0,1,2,4,8,20,40]
    count = 0
    for denominator in [32,64,127]:
        beta = mp.mpf(1)/denominator
        b = 3-beta/2
        def integral(log_remaining):
            def f(s):
                return -mp.expm1(log_remaining(mp.exp(s)))*mp.exp(-beta*s)
            return mp.quad(f, grid)+mp.exp(-beta*grid[-1])/beta
        normalization = integral(lambda u: -2*u)
        C = 1/normalization
        assert abs(C - beta*2**(-beta)/mp.gamma(1-beta)) < mp.mpf('1e-30')
        count += 1
        for x in [-4,-1,2,6]:
            ratio = C*integral(lambda u: -2*u*mp.exp(-x))
            assert abs(ratio-mp.exp(-beta*x)) < mp.mpf('1e-30')
            count += 1
        for xi in [-3,0,1,7]:
            s0 = b+mp.j*xi
            a = C*integral(lambda u: -s0*mp.log1p(u))
            expected = 2**(-beta)*mp.gamma(s0+beta)/mp.gamma(s0)
            assert abs(a-expected) < mp.mpf('1e-30')
            count += 1
    print("Numerical mpmath diagnostics (normalization, K, complex multiplier):",
          count, "absolute discrepancies below 1e-30")

if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--numerical',action='store_true')
    args = parser.parse_args()
    check_beta()
    check_pair()
    check_split()
    check_variation()
    check_exponents()
    if args.numerical:
        check_numerical()
