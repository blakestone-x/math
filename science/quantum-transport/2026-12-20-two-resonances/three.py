"""Checks for three.md. Requires NumPy and SciPy.

Compare the characteristic determinant and Hopf calculation with direct
eigensystem projection. Shoot cycles in (1) and in the pinned system (8).
Scaled vacancy formulas avoid forming the exponentially large weights.
No finite-width certificate is intended.
"""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.optimize import root
from scipy.special import expit

p, y, l = 4., .25, .2
c = np.pi**2 / 3
r, D, H = -p, 2*p, p*p+c
l0 = (p*p-c)/H-y
a, u = D**2/H + (1+y+l)*H/c, D/H
b, v = D**2*(y+l*(2+y))/c, D*(l-l0)/c
d, w = l*y*D**4/(c*H), l*y*D**3/(c*H)
K0 = max(np.roots([u*v, a*v+b*u-w, a*b-d]))
B = b+v*K0
A = a+u*K0
omega = np.sqrt(B)
mass = np.array([[H,0,0], [0,1,-p], [0,-p,H]])
linear = np.array([[-D**2,D**2,0], [1,-1-y-l,l*D], [0,l*D,-l*D**2]])
nonlinear = np.linalg.solve(mass, np.array([-D*K0,0,K0]))
M0 = np.linalg.solve(mass, linear)
for k in (0, 1, K0, 40):
    M = M0 + np.outer(nonlinear, [k/K0,0,0])
    assert np.allclose(np.poly(M), [1,a+u*k,b+v*k,d+w*k], atol=1e-10, rtol=1e-10)
M = M0 + np.outer(nonlinear, [1,0,0])
e, V = np.linalg.eig(M)
i = np.argmax(e.imag)
assert abs(e[i]-1j*omega) < 1e-10 and abs(e.min().real+A) < 1e-10
right = V[:,i]/V[0,i]
left = np.linalg.inv(V)[i]*V[0,i]
proj = left @ nonlinear
r20 = np.linalg.solve(2j*omega*np.eye(3)-M, nonlinear)[0]
r11 = np.linalg.solve(-M, nonlinear)[0]
normal = proj*(.5 + .5*r20 + r11)


def response(z):
    return -K0*(u*z*z+v*z+w)/((z+A)*(z*z+B))


res = -K0*(-u*B+1j*v*omega+w)/(2j*omega*(A+1j*omega))
assert abs(normal-res*(.5+.5*response(2j*omega)+response(0))) < 1e-10
assert normal.real < 0 and proj.real > 0
print(f"p={p:g} l={l:g} y={y:g} l0={l0:.9f}")
print(f"K*={K0:.9f}, omega={omega:.9f}, cubic={normal:.9f}")
K = 1.01*K0
amplitude = 2*np.sqrt(-.01*proj.real/normal.real)
guess = np.r_[amplitude*right[1:].imag, 2*np.pi/omega]


def limit(state):
    Y, X, Z = state
    F = M0@state - (K/K0)*nonlinear*np.expm1(-Y)
    signal = (r/D)*F[0]+X-Y+l*(X-D*Z)+y*X
    return F, signal


def diff(a, t):
    """[F(a)-F(a+t)] / g(a)."""
    s = np.expm1(t)
    return s/(1+expit(a)*s)


def pinned(Q, T_h, T_c, mu_h, sigma):
    mu_c = -mu_h
    z = Q**.25
    t0 = D*z+K/(D*l)
    f = r-Q*D
    m0 = D*t0+K
    h_logit = (sigma*f-mu_h)/T_h
    delta = f-h_logit
    assert delta < 0
    hp = lambda x: expit((mu_h-sigma*x)/T_h)
    cp = lambda x: expit((mu_c-sigma*x)/T_c)
    rho_r = (expit(-r)-cp(r))/(hp(r)-cp(r))
    gp = expit(p)*expit(-p)
    mp = expit(-p-t0/Q)-gp*(t0+K/D)/(Q*y)
    rho_p = (mp-cp(p))/(hp(p)-cp(p))
    assert 0 < rho_r < 1 and 0 < rho_p < 1 and hp(r) < cp(r)

    def model(state):
        Y, X, Z = state
        b_a = 1+Y/(Q*D)
        b_b = 1+(z+Z)/Q
        a_b = p+(t0+X)/Q
        # Internal currents at r,p, and external at p, multiplied by Q
        dr = K/(D*l)+X-D*Z
        jr = Q*l*diff(r,dr/Q)
        jp = Q*(diff(p,(t0+X)/Q)-diff(p,Y/Q))
        extp = t0+K/D-Q*y*(diff(p,(t0+X)/Q)-diff(p,t0/Q))
        # Internal and external currents at the far site multiplied by Q² D
        vacancy = lambda s: np.exp(s)/(1+np.exp(f+s))
        farb = (t0+X)/Q-(1+1/Q)*D*(z+Z)
        jf = K*(vacancy(farb)-vacancy(-Y))
        factor = np.exp(delta)*(1+np.exp(h_logit))
        extf = m0*(1-factor*vacancy(-Y))/(1-factor*vacancy(0.))
        sa = D*jp-jf-extf
        pb = extp-jp-jr-jf/(Q*D)
        sb = D*jr+(1+1/Q)*jf
        nu = -a_b/b_b
        dy = D*b_a**3*sa/H
        dz = b_b**3*(sb-nu*pb)/c
        dx = b_b*pb-nu*dz
        signal = (rho_r*(r*dy/(D*b_a**2)+jr+jp+(jf+extf)/(Q*D))
                  -rho_p*extp-extf/(Q*D))
        return np.array([dy, dx, dz]), signal
    return model


def shoot(tag, model, guess):
    def error(q):
        x0, z0, period = q
        state = np.array([0., x0, z0])
        sol = solve_ivp(lambda _,s: model(s)[0], [0,period], state,
                        method="DOP853", atol=1e-11, rtol=1e-10)
        assert sol.success
        return sol.y[:,-1]-state

    sol = root(error, guess, tol=1e-8)
    assert sol.success and abs(sol.fun).max() < 1e-7, sol
    x0, z0, period = sol.x

    def variation(t, q):
        s = q[:3]
        M = np.column_stack([model(s+1e-20j*v)[0].imag/1e-20 for v in np.eye(3)])
        return np.r_[model(s)[0], (M@q[3:].reshape(3,3)).ravel()]

    initial = np.r_[0, x0, z0, np.eye(3).ravel()]
    test = solve_ivp(variation, [0,period], initial, method="DOP853",
                     t_eval=np.linspace(0,period,601), rtol=1e-10, atol=1e-11)
    assert test.success
    vals = sorted(abs(np.linalg.eigvals(test.y[3:,-1].reshape(3,3))))
    span = np.ptp([model(s)[1] for s in test.y[:3].T])
    print(f"{tag:12s} T={period:.7f}  Floquet", *(f"{a:.7f}" for a in vals),
          f"  span={span:.7f}")
    assert vals[1] < .9999 and abs(vals[2]-1) < 1e-6 and span > 1e-4
    return sol.x


guess = shoot("limit", limit, guess)
for tag, th, tc, mu, sigma in [
        ("generator", 2, 1, .12, 1.5),
        ("consumer", 2, 1, -.12, 1.5),
        ("bias only", 1.5, 1.5, -.12, 1.49),
        ("thermal only", 2, 1, 0., 1.5)]:
    shoot(tag, pinned(1e12, th, tc, mu, sigma), guess)
