"""Rational finite diagnostics for sharp horizon sampling.

These check algebra, special grids, and finite ramp placements.
No finite test certifies an asymptotic implication or an analytic inversion.
"""
from fractions import Fraction as F
from math import factorial


def multiply(x, y, deg):
    return [sum(x[j]*y[k-j] for j in range(k+1)) for k in range(deg+1)]


def reciprocal(x, deg):
    r = [1/x[0]]
    for k in range(1, deg+1):
        r.append(-sum(x[j]*r[k-j] for j in range(1, k+1))/x[0])
    return r


def modes():
    # Formal z=xi^2. Build K from the moments of (sqrt(c) Z - |x|)_+
    # by integrating first in x, independently of the multiplier R.
    tests = 0
    deg = 30
    for d in map(F, ("1/13", "1/2", "1", "3/2", "2", "7/3", "20")):
        c = (d+1)/(d+2)
        K, phi, invR = [], [], []
        odd_product = 1
        for k in range(deg+1):
            odd_product *= 2*k+1
            moment = c**(k+1)*odd_product / ((2*k+1)*(2*k+2))
            K.append((-1)**k * moment / factorial(2*k))
            phi.append((-c/2)**k/factorial(k))
            invR.append((c/2)**(k+1)/factorial(k+1))
        R = reciprocal(invR, deg)
        assert R[0] == 2/c and K[0] == c/2
        assert multiply(K, R, deg) == phi
        R[1] += 1
        assert multiply(K, R, deg) == [1]+[0]*deg
        tests += 2*(deg+1)
    print("Taylor coefficients K*R and K*(z+R):", tests)


def grids():
    bounded = unbounded = fine = ramps = 0
    # b=1, p=1/a. At n=h^p the transformed coordinate is p*h.
    for d in (1, 2, 3, 6):
        p = 2*(d+1)
        gamma = F(1, d+1)
        M = 5*(d+1)
        for j in range(2, 101):
            h = 2*j
            gap = (h+2)**p-h**p
            assert 2*p*h**(p-1) <= gap <= 2*p*(h+2)**(p-1)
            # Unobserved point at transformed midpoint.
            assert h**p < (h+1)**p < (h+2)**p
            assert p*h < p*(h+1) < p*(h+2)
            bounded += 1
            # n_j=j^(p-1): the pth power of the scaled gap is O(1/j).
            m = j**(p-1)
            gapfine = (j+1)**(p-1)-m
            assert j*gapfine**p <= (p-1)**p*2**(p*(p-2))*m**(p-1)
            fine += 1
        # Polynomial prototype 30 t^2 (1-t)^2 integrates to 1.
        assert 30*(F(1, 3)-F(1, 2)+F(1, 5)) == 1
        assert F(15, 8*M) <= gamma/2
        for i in range(18, 101):
            h = 2**i
            left, right = p*h, p*(2*h)
            gap = (2*h)**p-h**p
            assert gap == (2**p-1)*h*h**(p-1)
            rise = (left+right)//2
            assert (rise//p)**p == (3*2**(i-1))**p
            last = rise+1+M*i
            assert right-last >= F(i*i, 4)
            assert rise-left >= F(i*i, 4)
            # The total positive and negative variations of one ramp pair.
            assert i - F(1, M)*(M*i) == 0
            unbounded += 1
            for k in range(21):
                t = F(k, 20)
                eta = 30*t*t*(1-t)**2
                assert 0 <= eta <= F(15, 8)
                assert gamma-eta/M >= gamma/2
                ramps += 1
    print("fine, finite-spacing, growing sample gaps:", fine, bounded, unbounded)
    print("finite ramp slopes and positivity checks:", ramps)


def transitions():
    # Rational central prices with explicit x=scaled offset.
    count = 0
    for p in (4, 6, 8, 10):
        for h in range(100, 180, 2):
            n = h**p
            # b=1, s_n=n^(-2/p); a sampled horizon with pth root within 2 of h.
            for j in (-2, -1, 0, 1, 2):
                k = (h+j)**p
                for l in (-3, -1, 0, 2, 3):
                    m = F(h+l, h*n)
                    x = (n*m-1)*h
                    y = (k*m-1)*(h+j)
                    assert x == l
                    assert y == (F(k, n)*(1+x/h)-1)*(h+j)
                    assert abs(y) < 32
                    count += 1
    print("exact nearby-horizon transfers:", count)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    modes()
    grids()
    transitions()
    print("PASS: finite diagnostics only")
