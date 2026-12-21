"""Numerical replay of the massive particle construction (K3)--(K6).

Run: python3 check_kinetic.py  (NumPy and SciPy).
All stress entries below absorb 8*pi*R**2. Only differences of log R
occur, so no dimensionful mass, radius, or time normalization is needed.
This is a deterministic floating-point test, not a bound on the theorem's
existence interval or a validation of any spacetime's dynamical stability.
"""
from dataclasses import dataclass
from functools import lru_cache
import math
import numpy as np
from scipy.interpolate import CubicSpline
from scipy.special import roots_legendre

P0 = math.sqrt(0.5)
PMAX = P0*26/25
BETA = P0/2
TOL = 2e-13


def turn_on(t):
    """Smooth step from 0 at t=0 to 1 at t=1."""
    v = np.zeros_like(t)
    mask = t > 0
    v[mask] = np.exp(-1/t[mask])
    return v


def cutoff(a, S):
    t = np.minimum(a, S-a)-3
    g = turn_on(t)
    return g/(g+turn_on(1-t))


def bump(H):
    # exp(1-1/(1-x*x)), extended by zero, x=(H-1.55)/.04.
    # Its closed support [1.51,1.59] lies strictly inside (3/2,8/5).
    q = 1-((H-1.55)/0.04)**2
    return math.e*turn_on(q)


@lru_cache(maxsize=None)
def moment_rule(order):
    """Gauss-Legendre t_* and a table of even radial rapidity integrals.

    Put m=1+exp(2t_*), w=sqrt(m) sinh(q), Gamma=sqrt(m)cosh(q).
    Then dw/Gamma=dq and H=h cosh(q), h=exp(beta*(a-s)-t_*) sqrt(m).
    For |t_*|<=1, p0<=p<=pmax, h>=sqrt(2)*exp(-1/52)>1.38.
    Thus q>=1 contributes nothing. The two needed q integrals depend on
    h alone and are tabulated with smooth cubic interpolation. Both
    quadrature orders, the table density and the spatial grid are refined.
    """
    t, wt = roots_legendre(order)
    q = (1+t)/2
    # Weight for [0,1] times two (the integrands are even).
    wq = wt
    hgrid = np.linspace(1.35, 1.60, 16*order+1)
    psi = bump(hgrid[:, None]*np.cosh(q))
    table = CubicSpline(hgrid, np.column_stack(
        [psi @ wq, psi @ (wq*np.sinh(q)**2)]), extrapolate=False)
    return t, wt, table


def particle_stress(s, p, eps, order):
    """K4 inverse label and K5 energy density and principal pressures."""
    S = s[-1]
    ds = s[1]
    pad = int(round(2/ds))
    z = ds*np.arange(-pad, len(s)+pad)
    profile = CubicSpline(z, np.pad(p, pad, constant_values=P0))
    log_r = profile.antiderivative()
    t, wt, table = moment_rule(order)
    u2 = np.exp(2*t)
    m = 1+u2
    out = np.zeros((3, len(s)))
    support_error = 0.
    inverse_error = 0.
    for start in range(0, len(s), 256):
        ix = slice(start, start+256)
        x = s[ix, None]
        log_label = log_r(x)+t
        a = x+t/P0
        for _ in range(4):
            a -= (log_r(a)-log_label)/profile(a)
        inverse_error = max(inverse_error, np.max(abs(log_r(a)-log_label)))
        h = np.exp(BETA*(a-x)-t)*np.sqrt(m)
        assert np.min(h) > 1.38
        # Values above the energy cutoff vanish, with no extrapolation.
        tab = table(np.minimum(h, 1.60))
        a0, a2 = tab[..., 0], tab[..., 1]
        chi = cutoff(a, S)
        factor = 16*np.pi**2*eps*chi*wt
        out[0, ix] = np.sum(factor*m*(a0+a2), axis=1)
        out[1, ix] = np.sum(factor*m*a2, axis=1)
        out[2, ix] = np.sum(factor*(u2/2)*a0, axis=1)
        support_error = max(support_error, np.max(abs(a-x))-math.sqrt(2))
        assert np.all(chi[np.broadcast_to((x <= 1) | (x >= S-1), a.shape)] == 0.)
    assert inverse_error < 1e-11 and support_error < 1e-11
    return out


@dataclass
class Result:
    logratio: float
    rrpeak: float
    rrmin: float
    circular_min: float
    dec_min: float
    trace_min: float
    derivative_peak: float
    radial_error: float
    tangent_error: float
    steps: list
    p: np.ndarray


def solve(S, eps, scale, order):
    s = np.linspace(0., S, int(S*scale)+1)
    p = np.full_like(s, P0)
    steps = []
    for _ in range(25):
        density, radial, tangent = particle_stress(s, p, eps, order)
        new_p = (BETA+np.sqrt(BETA**2+3*(1+radial)))/3
        steps.append(np.max(np.abs(new_p-p)).item())
        if steps[-1] < TOL:
            break
        assert np.min(new_p) >= P0-1.e-14 and np.max(new_p) <= PMAX
        p = new_p
    else:
        raise AssertionError("Picard iteration stalled")
    # p and the current stresses are evaluated on the same grid iterate.
    diff = CubicSpline(s, p-P0)
    dp = diff(s, 1)
    rho = 1-p**2-2*dp
    pr = 3*p**2-2*BETA*p-1
    pt = (p-BETA)**2+2*dp
    alpha = (p-BETA)/p
    rho_c = rho-density
    radial_error = np.max(np.abs(pr-radial))
    # The angular moment was integrated independently, using v_T^2/2.
    tangent_error = np.max(np.abs(pt-tangent-alpha*rho_c/2))
    dec = rho-np.maximum(np.abs(pr), np.abs(pt))
    trace = rho-pr-2*pt
    middle = (s >= 6) & (s <= S-6)
    collars = (s <= 1) | (s >= S-1)
    assert np.max(abs(p[collars]-P0)) < 1e-14
    assert np.max(abs(density[collars])) == 0.
    assert np.min(radial[middle]) > 0 and np.min(pr) > -1e-12
    assert np.min(pt) > 0 and np.min(dec) > 0 and np.min(trace) > 0
    assert np.min(alpha) > 0 and np.max(alpha) < 1
    assert np.min(rho_c) > 0 and np.max(abs(dp)) < 1/128
    assert radial_error < 1e-11
    assert tangent_error < 3e-4
    return Result(2*diff.integrate(0., S), np.max(radial),
                  np.min(radial[middle]), np.min(rho_c), np.min(dec),
                  np.min(trace), np.max(abs(dp)), radial_error, tangent_error,
                  steps, p)


def main():
    eps_a, eps_b = 5e-4, 1.5e-3
    print('Dimensionless kinetic replay. All stresses include 8 pi R^2.')
    print('Grid check at S=24, epsilon=0.0015')
    print(' s steps/unit  Gauss order  log(A0/Ab)    max|rr err|  max|ttan err|   change in p')
    last = None
    for scale, order in [(8, 64), (16, 128), (32, 256), (64, 512)]:
        result = solve(24, eps_b, scale, order)
        change = np.max(abs(result.p[::2]-last.p)) if last else np.nan
        change_text = f'{change:15.3g}' if last else '              -'
        print(f'{scale:9d} {order:12d} {result.logratio:16.11f}'
              f' {result.radial_error:12.3g} {result.tangent_error:14.3g}'
              f' {change_text}')
        last = result
    print('Fine-grid Picard sup-norm changes:', ', '.join(f'{x:.3g}' for x in result.steps))
    assert result.tangent_error < 2e-6 and change < 1e-6
    print('Positive amplitudes a=0.0005, b=0.0015. Grid 16 steps/unit, Gauss order 128.')
    print('  S  log(A0/Aa)  log(A0/Ab)   log(Aa/Ab)      Aa/Ab')
    logs = []
    for S in [24, 48, 96, 192]:
        a = solve(S, eps_a, 16, 128)
        b = solve(S, eps_b, 16, 128)
        logpair = b.logratio-a.logratio
        logs.append(logpair)
        print(f'{S:3d} {a.logratio:11.7f} {b.logratio:11.7f} {logpair:12.7f}'
              f' {np.exp(logpair):11.6f}')
    assert np.all(np.diff(logs)>0)
    for name, val in [('a', a), ('b', b)]:
        print(f'S=192, {name}: min middle Pr(F)={val.rrmin:.8f}, '
              f'min rho_c={val.circular_min:.8f}, min DEC margin={val.dec_min:.8f}, '
              f'min rho-Pr-2Pt={val.trace_min:.8f}, max|dp/ds|={val.derivative_peak:.8f}')
    print('PASS. Grid tests only. Existence and the large-S conclusion use the proof.')


if __name__ == '__main__':
    main()
