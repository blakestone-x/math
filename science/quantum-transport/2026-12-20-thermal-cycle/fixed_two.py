"""Floating-point checks of fixed-two.md, using NumPy and SciPy.

Checks the cubic by direct eigenvector projection and shoots for cycles
on the pinned (h=0) graph. No finite-device certification is intended.
"""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import root
from scipy.special import expit

c = np.pi**2 / 3
U = 1.
A = 3 + U**2 / c
omega = np.sqrt(1 + 2 * U**2 / c)
k0 = A * omega**2
K0 = k0 * c / U
M = np.array([[-1, 1, 0], [1, -2, -U], [K0/c, -U/c, -U**2/c]])
B = np.array([0., 0., K0/c])
vals, V = np.linalg.eig(M)
i = np.argmax(vals.imag)
left = np.linalg.inv(V)[i] * V[0, i]
r20 = np.linalg.solve(2j * omega * np.eye(3) - M, B)[0]
r11 = np.linalg.solve(-M, B)[0]
cubic = (left @ B) * (.5 + .5*r20 + r11)
expected = -k0 * omega**2 / ((A*A + omega**2) * (A*A + 4*omega**2))
print(f"U={U:.1f}, K*={K0:.9f}, omega={omega:.9f}")
print(f"cubic {cubic:.9f}, closed real part {expected:.9f}")
assert abs(vals[i] - 1j*omega) < 1e-12
assert abs(cubic.real - expected) < 1e-12 and expected < 0

K = 1.01 * K0
growth = .01 * k0 / (2 * (A*A + omega**2))
radius = np.sqrt(-growth / expected)
X0 = 2 * radius * omega
start = np.array([X0, -3 * X0 / U, 2*np.pi/omega])


def limit(u):
    y, x, z = u
    return np.array([x-y, y-2*x-U*z, (-K*np.expm1(-y)-U*x-U**2*z)/c]), x+U*z


def diff(a, t):
    """[F(a)-F(a+t)] / g(a)."""
    y = np.expm1(t)
    return y / (1 + expit(a) * y)


def pinned(t_h, t_c, mu_h, p, b, Q, L):
    s = (t_h+t_c)/2
    mu_c = -mu_h
    R = (Q+1)*L
    f_h = lambda x: expit((mu_h-s*x)/t_h)
    f_c = lambda x: expit((mu_c-s*x)/t_c)
    hot = f_h(p) > f_c(p)
    gap = max(f_h(p), f_c(p)) - expit(-p)
    assert gap > 0
    gp = expit(p) * expit(-p)
    v = p+b*U
    m = expit(-v-K/(U*Q)) - K*expit(v)*expit(-v)/(U*Q)
    rho_b = (m-f_c(p+U)) / (f_h(p+U)-f_c(p+U))
    a_h = (-s*L-mu_h)/t_h
    a_c = (-s*L-mu_c)/t_c
    assert a_c < -L < a_h and 0 < rho_b < 1
    vacancy = lambda a: np.exp(a-a_h) / (1+np.exp(a))
    rho_a = (vacancy(-L)-vacancy(a_c)) / (vacancy(a_h)-vacancy(a_c))

    def model(u):
        y, x, z = u
        a0 = (1+p/L)*y/Q
        b0 = (K/U+x)/Q
        ba = 1+y/(Q*L)
        bb = b+z/Q
        assert bb.real > 1
        tail = b0-(R+p)*(bb-1)
        scaled = lambda a: np.exp(a)/(1+np.exp(a-R))
        jf = K*(scaled(tail)-scaled(-y))/R
        j0 = Q*(diff(p,b0)-diff(p,a0))
        ja = -(K/U)*(1+gp*diff(p,a0)/gap)
        jb = K/U+Q*(diff(v,K/(U*Q))-diff(v,b0+U*z/Q))
        sa = -Q*L*jf + (p+L)*(j0+ja)
        pb, sb = jb-j0-jf, U*jb+(R+p)*jf
        nu = -(p+b0)/bb
        dy = L*ba**3*sa/(L*L+c)
        dz = bb**3*(sb-nu*pb)/c
        dx = bb*pb-nu*dz
        signal = -rho_a*(dy/ba**2-jf-j0-ja)-hot*ja-rho_b*jb
        return np.array([dy, dx, dz]), signal
    return model


def shoot(tag, model, guess):
    def shooting_error(s):
        x0, z0, period = s
        u0 = np.array([0., x0, z0])
        sol = solve_ivp(lambda t,u: model(u)[0], [0,period], u0,
                        method="DOP853", atol=1e-12, rtol=1e-11)
        assert sol.success
        return sol.y[:,-1]-u0

    sol = root(shooting_error, guess, tol=1e-10)
    assert sol.success and abs(sol.fun).max() < 1e-9
    x0, z0, period = sol.x

    def variation(t, w):
        u = w[:3]
        jac = np.column_stack([model(u+1e-20j*e)[0].imag/1e-20
                               for e in np.eye(3)])
        return np.r_[model(u)[0], (jac@w[3:].reshape(3,3)).ravel()]

    init = np.r_[0, x0, z0, np.eye(3).ravel()]
    test = solve_ivp(variation, [0,period], init, method="DOP853",
                     t_eval=np.linspace(0,period,601), rtol=1e-11, atol=1e-12)
    assert test.success
    powers = sorted(abs(np.linalg.eigvals(test.y[3:,-1].reshape(3,3))))
    span = np.ptp([model(u)[1] for u in test.y[:3].T])
    print(f"{tag:12s} T={period:.8f}  Floquet", *(f"{a:.8f}" for a in powers),
          f"  span={span:.8f}")
    assert powers[1] < .9999 and abs(powers[2]-1) < 1e-7 and span > 1e-3
    return sol.x


start = shoot("limit", limit, start)
for tag, th, tc, mu, p in [
        ("generator", 2, 1, .12, 0.),
        ("consumer", 2, 1, -.12, 0.),
        ("bias only", 1.5, 1.5, -.12, 0.),
        ("thermal only", 2, 1, 0., -.0002)]:
    model = pinned(th, tc, mu, p, 1.00005, 1e8, 1e6)
    shoot(tag, model, start)
