"""Floating diagnostics for resolution.md. Requires NumPy and SciPy.

The independent calibration check uses numerical integration over the
inverse-temperature interval, followed by a bias optimization. The replay
solves the exact probe moment equations on two quadrature grids. No
interval arithmetic is used and none of these tests enter the proof.
"""
from math import exp, pi, sqrt, tanh
from functools import lru_cache

import numpy as np
from numpy.polynomial.legendre import leggauss
from scipy.optimize import brentq
from scipy.special import expit

if not __debug__:
    raise RuntimeError('Run with assertions enabled')

TH, TC = 2., 1.
bh, bc = 1 / TH, 1 / TC
g = lambda v: exp(-v) / (1 + exp(-v))**2
vstar = brentq(lambda v: v*tanh(v/2)-3, 2, 4)
M = vstar**3 * g(vstar)
nodes, weights = leggauss(48)
beta = (bh + bc + (bc - bh)*nodes) / 2


@lru_cache(None)
def excursion(v):
    """Worst shift, penalty, derivative of log penalty in log bias."""
    def eq(t):
        a = v - beta*t
        return np.dot(weights, beta*expit(a)*expit(-a)*np.tanh(a/2))
    t = brentq(eq, v/bc, 2*v/(bh+bc), xtol=1.e-15)
    a = v-beta*t
    w = weights*expit(a)*expit(-a)
    penalty = sum(w)/(2*g(v))
    slope = v*(tanh(v/2) - np.dot(w, np.tanh(a/2))/sum(w))
    assert abs((tanh((-v+bc*t)/2)-tanh((-v+bh*t)/2))/2/(t*(bc-bh)*g(v))/penalty-1) < 2.e-10
    return -t, penalty, slope


def order(n):
    x = pi*sqrt(2*n)
    H, B = 1., 0.
    for d in range(1, 19, 2):
        a = exp(-x*d)
        H += 24*d*a/(1-a)
        B += 24*d**2*a/(1-a)**2
    return (H-x*B)/H**2


def critical(H, fraction=1.):
    def deriv(v):
        p, slope = excursion(v)[1:]
        return 2*v*v/(v*v-4*H*H) - slope*fraction*p / (1+fraction*(p-1))
    v = brentq(deriv, 2*H+1.e-7, 32.)
    return v, sqrt((v*v/4-H*H)/(1+fraction*(excursion(v)[1]-1)))


def design(v, h, L):
    if h*h+L >= .25:
        return 0., 0., 0.
    u = max(.5+h, (3+4*h+sqrt(9-8*h+16*h*h-32*L))/8)
    sd = sqrt(u*(1-u)-L)
    G = v**3*g(v)/M * (16*sqrt(3)/9)*(u-2*h)*sd
    return G, u-h, sd


def optimize(H, S, thermal, rms):
    if thermal and rms:
        vc, sc = critical(H)
        assert S < sc
        error = lambda v: (H*H+S*S*excursion(v)[1])/(v*v) - .25
        lo = brentq(error, 1.e-5, vc) if H+S else 0.
        hi = brentq(error, vc, 18.) if error(18.) > 0. else 18.
    elif thermal:
        lo, hi = 2*sqrt(H*H + S*S), 18.
    else:
        assert H*H+S*S < .25
        lo, hi = 0., 18.
        error = lambda v: H*H+S*S*excursion(v)[1]-.25
        if rms and error(hi) > 0.:
            hi = brentq(error, 1.e-5, hi)

    def eval_bias(v, details=False):
        p, eta = excursion(v)[1:] if rms else (1., 0.)
        h, s = (H/v, S/v) if thermal else (H, S)
        L = p*s*s
        G, m, sd = design(v, h, L)
        assert G > 0
        if details:
            return v, G, m, sd
        dh = -h if thermal else 0.
        dL = L * (eta-2*thermal)
        return 3-v*tanh(v/2)-dh/(m-h)-((2*(m+h)-1)*dh+dL)/(2*sd**2)
    v = brentq(eval_bias, max(lo + 1.e-8*(hi-lo), 1.e-5), hi - 1.e-8*(hi-lo))
    out = eval_bias(v, True)
    for test in np.linspace(max(lo, .0001), hi, 103)[1:-1]:
        assert eval_bias(test, True)[1] <= out[1]+1.e-10
    return out


def print_designs():
    assert abs(order(3)-pi/(2*sqrt(3))) < 1.e-12
    print('TH, TC =', TH, TC)
    print('ideal v* = %.10f  Y* = %.10f  penalty = %.10f' % (vstar, *excursion(vstar)[:2]))
    print('thermal offset    critical v    critical RMS')
    for H in (0., .1, .2, .5, 1.):
        print('%14.3f %13.8f %15.8f' % (H, *critical(H)))
    print('tail variance    critical v    critical RMS  (thermal units, H0=0)')
    for fraction in (1., .5, .1, .05, .01, .005, .001, 1.e-6, 1.e-10):
        print('%13g %14.8f %15.8f' % (fraction, *critical(0., fraction)))
    print('thermal units H0=0')
    print('    S0   fixed v   fixed G      RMS v      RMS G      mean        sd    d to beat direct')
    for S in (0., .1, .2, .3, .4, .5, .55, .58, .6, .62, .64, .66, .68):
        fixed = optimize(0., S, True, False)
        if S < critical(0.)[1]:
            rms = optimize(0., S, True, True)
            budget = next((2*n for n in range(2, 101) if 2*order(n)*rms[1]>1), None)
            print('%6.2f %9.6f %9.6f %10.6f %10.6f %9.6f %9.6f' % (S, *fixed[:2], *rms), '   ', budget)
        else:
            print('%6.2f %9.6f %9.6f    --     0' % (S, *fixed[:2]))
    sc = critical(0.)[1]
    for n in (2,3,4,6,10,None):
        R = order(n) if n else 1.
        for rms in (True, False):
            hi = sc-1.e-5 if rms else 2.
            t = brentq(lambda S: 2*R*optimize(0., S, True, rms)[1]-1, 0., hi)
            print('thermal direct parity n=%4s %-6s S0=%.9f' % (n, 'RMS' if rms else 'fixed', t))
    print('relative units h=.1, ratios to threshold asymptotes')
    print('  epsilon    fixed G    RMS G      RMS v^2')
    C = 3*(bh+bc)**2/(16*(bh**2+bh*bc+bc**2))
    h = .1
    ss = .25-h*h
    for eps in (1.e-2, 1.e-3, 1.e-4, 1.e-5):
        s = sqrt(ss-eps)
        v, G = optimize(h, s, False, True)[:2]
        fixed = optimize(h, s, False, False)[1]
        rf = fixed/(16*sqrt(3)*(.5-h)*sqrt(eps)/9)
        rg = G/((.5-h)*eps**2/(4*M*(C*ss)**1.5))
        rv = v*v/(3*eps/(4*C*ss))
        print('%9.0e %10.7f %10.7f %10.7f' % (eps, rf, rg, rv))
    assert max(abs(rf-1), abs(rg-1), abs(rv-1))<1.e-3


def replay(delta, b, rare, count):
    """Normalize I,D by 2*k*lambda^j times the nominal scaled mass."""
    v, s, m, sigma = vstar, .15, .60, .30
    V = (TH-TC)*v
    U = TH*v
    lam = U*delta/(1-delta)
    k = (bc-bh)*g(v)
    Y, p = excursion(v)[:2]
    if rare:
        a = Y/lam
        p1 = s*s/(s*s+a*a)
        law = ((p1, a), (1-p1, -s*s/a))
    else:
        law = ((.5, s), (.5, -s))
    assert abs(sum(p0*z for p0,z in law)) < 1.e-14
    assert abs(sum(p0*z*z for p0,z in law)-s*s) < 1.e-14
    # Exact n=3 optimum in a coordinate with unit standard deviation.
    # Geometric panels cover the real line after a tangent substitution.
    grid = np.arctan(2.**np.arange(-1, 25))
    grid = np.r_[0.,grid,pi/2]
    grid = np.r_[-grid[:0:-1],grid]
    nodes, weights = leggauss(count)
    angle = ((grid[1:]+grid[:-1])[:,None]+np.diff(grid)[:,None]*nodes[None,:])/2
    x = np.tan(angle)
    w = weights[None,:]*np.diff(grid)[:,None]*.5*(1+x*x)*4/((x**3-x)**2+4)
    assert abs(w.sum()-pi) < 2.e-11 and abs((w*x*x).sum()-pi)<2.e-11
    y = m+sigma*x
    gap = np.concatenate([lam*(y+b+z).ravel() for p0,z in law])
    E = U+gap
    mass = np.concatenate([p0*lam*sigma*w.ravel() for p0,z in law])
    fH = expit(-E/TH)
    fC = expit((V-E)/TC)
    def occupation(offset, mu, T):
        shift, energy = offset
        temp2 = T*T+6/pi**2*(energy-shift*(mu+shift/2))
        return expit((mu+shift-E)/sqrt(temp2))
    def moments(diff):
        return np.array([np.sum(mass*diff), np.sum(E*mass*diff)])
    A, B = np.zeros(2), np.zeros(2)
    for _ in range(40):
        FA = occupation(A, 0., TH)
        FB = occupation(B, V, TC)
        nextA, nextB = -moments(fH-FB), moments(FA-fC)
        if max(abs(nextA-A).max(), abs(nextB-B).max())<1.e-11*lam**2:
            break
        A,B = nextA,nextB
    else:
        raise AssertionError('balance did not settle')
    combined = (fH-fC)+(FA-FB)
    I,D = np.sum(mass*combined), np.sum(mass*gap*combined)
    i = I/(2*k*lam**2*pi*sigma)
    d = D/(2*k*lam**3*pi*sigma)
    i0 = m+b
    d0 = (m+b)**2 +sigma**2+s*s*(p if rare else 1.)
    return np.array([i,d,i0,d0])


def check_replay():
    print('finite-deficit replay, v=v*, m=.6, sd=.3, s=.15, |b|=.04')
    print(' law      b     delta        i         d        i0        d0')
    grid_diff = 0.
    for rare in (False, True):
        for b in (-.04, .04):
            for delta in (1.e-2, 1.e-3, 1.e-4, 1.e-5):
                a = replay(delta, b, rare, 20)
                x = replay(delta, b, rare, 32)
                grid_diff = max(grid_diff, max(abs(x-a)))
                assert min(x) > 0
                if delta <= 1.e-4:
                    assert (x[1] > x[0]) == (rare and b > 0)
                print('%6s %5.2f %9.0e %9.6f %9.6f %9.6f %9.6f' % ('rare' if rare else 'fixed', b, delta, *x))
            assert max(abs(x[:2]-x[2:])) < 1.e-4
    print('maximum two-grid difference %.4g' % grid_diff)
    assert grid_diff<1.e-9


if __name__ == '__main__':
    print_designs()
    check_replay()
