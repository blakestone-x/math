"""Scaled weak-shell ODE in weak.tex. Run python3 checkshell.py.

NumPy and SciPy only. Numerical illustration, with no interval enclosures.
The zero-sigma row retains the same positive nu and q0 as the other rows.
"""
import math

import numpy as np
from scipy.integrate import solve_ivp
from scipy.special import expit, roots_legendre

NU = 0.002
Q0 = 0.0001
SIGMAS = (0., 0.01, 0.001, 0.0001)
SAMPLE = np.linspace(1., 8., 28001)


def eta(label):
    """Smooth angular step from zero at 4 to one at 5."""
    out = np.zeros_like(label)
    out[label >= 5.] = 1.
    mid = (4. < label) & (label < 5.)
    x = label[mid] - 4.
    out[mid] = expit(1/(1-x) - 1/x)
    return out


def moments(sigma, order):
    """Return the (rho_bar, P_bar) moment integrator."""
    x, wt = roots_legendre(order)
    x, wt = (x+1)/2, wt/2
    t2 = x[None, :]**2

    def evaluate(r, y):
        if y <= 0:
            return 0., 0.
        vmax2 = math.expm1(2*sigma*y)/sigma if sigma else 2*y
        if vmax2 <= 4/r**2:
            return 0., 0.

        # z^2 = vmax2 - |V_tan|^2 and V_r=+/- z*t. Both signs included.
        # d^3V = 4*pi*z^2 dz dt, H_sigma = exp(-2*sigma*y)*z^2*(1-t^2).
        # Split at the two endpoints of the angular transition.
        stop = math.sqrt(vmax2-4/r**2)
        split = math.sqrt(max(0., vmax2-5/r**2))
        rho = pr = 0.
        for left, right in ((0., split), (split, stop)):
            if right <= left:
                continue
            z2 = (left+(right-left)*x)**2
            label = r*r*(vmax2-z2)
            radial2 = z2[:, None]*t2
            excess = z2[:, None]*(1-t2)
            gap = math.exp(-2*sigma*y)*excess
            gamma = np.sqrt(1+sigma*(vmax2-excess))
            weights = (4*np.pi*(right-left)*wt*z2*eta(label))[:, None]*wt
            weighted = weights * gap * np.exp(-NU/gap)
            rho += np.sum(weighted*gamma)
            pr += np.sum(weighted*radial2/gamma)
        return rho, pr

    return evaluate


def trial(sigma, order):
    integrate = moments(sigma, order)

    def rhs(r, state):
        q, y = state
        assert r > 2*sigma*q
        rho, pr = integrate(r, y)
        return 4*math.pi*r*r*rho, -(q+4*math.pi*sigma*r**3*pr)/(r*(r-2*sigma*q))

    assert integrate(1., 1.) == (0., 0.)
    out = solve_ivp(rhs, (1., 8.), (Q0, 1.), method="DOP853",
                    rtol=2e-11, atol=2e-13, max_step=0.03, t_eval=SAMPLE)
    if not out.success:
        raise RuntimeError(out.message)
    q, y = out.y
    compact = sigma*q/SAMPLE
    assert np.all(np.isfinite(out.y)) and np.min(np.diff(q)) > -1e-8
    assert np.max(np.diff(y)) <= 1e-10 and y[-1] < 0 and q[-1] > Q0
    assert np.max(compact) < 0.5 and integrate(8., y[-1]) == (0., 0.)
    return np.array([q[-1], y[-1], np.max(compact), 2*np.max(compact)])


def main():
    assert np.array_equal(eta(np.array([3., 4., 4.5, 5., 6.])), [0., 0., 0.5, 1., 1.])
    print("Numerical illustration only. Scaled weak shell on 1 <= r <= 8.")
    print("nu=0.002, q0=0.0001, y(1)=1. sigma=0 keeps nu and q0 positive.")
    print("DOP853, 28001 equally spaced radial samples. Compactness uses m=sigma Q.")
    print("   sigma   order          Q(8)           y(8)        max m/r       max 2m/r")
    errors = []
    for sigma in SIGMAS:
        rows = []
        for n in (48, 96):
            val = trial(sigma, n)
            rows.append(val)
            print(f"{sigma:8g} {n:7d} " + " ".join(f"{x:14.10f}" for x in val))
        errors.append(abs(rows[1]-rows[0]))
    diff = np.max(errors, axis=0)
    print("Maximum absolute differences between orders 48 and 96, in column order")
    print("                 " + " ".join(f"{x:14.4g}" for x in diff))
    assert np.max(diff) < 1e-4
    print("Checks passed. Differences and sampled extrema are not certified bounds.")


if __name__ == "__main__":
    main()
