"""Floating-point engineering diagnostic. Requires SciPy and numpy."""
import itertools
import numpy as np
from scipy.integrate import quad
from scipy.optimize import root, minimize
from scipy.special import expit, roots_legendre

if not __debug__:
    raise RuntimeError("Enable assertions")
V, S = 3.3, np.pi**2/3
center, width = 6.8854, 0.14975
q = np.sqrt((0.1+np.sqrt(1.01))/2)
p, delta = 1/(2*q), 2*q-1
gamma = np.sqrt((delta+np.hypot(delta, 2*p))/2)
a, b = np.sqrt(q), p/gamma
chain = np.array([center]*4+[width*v for v in (a, b, a, gamma, gamma)])


def series(e, params):
    """Transmission from a 4x4 continuant, direct denominator evaluation."""
    u, v, z, t, l, m, r, gl, gr = params
    d1 = e-u+1j*gl
    d2 = (e-v)*d1-l*l
    d3 = (e-z)*d2-m*m*d1
    d4 = (e-t+1j*gr)*d3-r*r*d2
    return 4*gl*gr*(l*m*r)**2/abs(d4)**2


def quadrature(n):
    t, h = roots_legendre(n)
    t, h = (1+t)/2, h/2
    return np.r_[t, -t, 1/t, -1/t], np.r_[h, h, h/t**2, h/t**2]


def states(P, Q):
    I = P/V
    return (-I, np.sqrt(4-(2*Q+I**2)/S)), (V+I, np.sqrt(1+(2*(Q-P)-I**2)/S))


def solve(e, mass):
    def residual(y):
        (mu, t), (nu, s) = states(*y)
        j = mass * (expit((mu-e)/t)-expit((nu-e)/s))
        return [y[0]-V*j.sum(), y[1]-j@e]
    y = root(residual, [.02, .0421], tol=1e-12).x
    assert np.linalg.norm(residual(y), ord=np.inf) < 1e-11
    return y


x, h = quadrature(128)
e = center+width*x


def point(P, Q):
    return np.array([P, Q, P/Q])


def numerical_tests():
    expected = 1/(1+(x**4-x*x+.1)**2)
    actual = series(e, chain)
    assert max(abs(actual-expected)) < 1e-13
    y = solve(e, 6*width*h*actual)
    assert y[0] > .02 and y[0]/y[1] > .475
    (mu, t), (nu, s) = states(*y)
    def integrand(E):
        return 6*series(E,chain)*(expit((mu-E)/t)-expit((nu-E)/s))
    cuts = [-np.inf, center-width, center, center+width, np.inf]
    for j, ref in enumerate([y[0]/V, y[1]]):
        val = sum(quad(lambda E: E**j*integrand(E), l, r,
                       epsabs=1e-13, epsrel=1e-12)[0]
                  for l,r in zip(cuts,cuts[1:]))
        assert abs(val-ref) < 1e-11
    print("hoppings and endpoint widths", *(f"{v:.10f}" for v in chain[4:]))
    print("nominal P Q efficiency", *(f"{v:.12f}" for v in point(*y)))
    for d, rel in [(.0005, .0025), (.001, .005), (.002, .01)]:
        step = np.r_[[d]*4, rel*chain[4:]]
        rows = []
        for signs in itertools.product([-1, 1], repeat=9):
            params = chain+step*signs
            rows.append(point(*solve(e, 6*width*h*series(e, params))))
        power, _, efficiency = np.array(rows).T
        passed = (power >= .02) & (efficiency >= .475)
        print(f"onsite +/-{d:g}, coupling +/-{100*rel:g}%, "
              f"pass {sum(passed)}/512, min power {min(power):.9f}, "
              f"min efficiency {min(efficiency):.9f}")
        if d == .0005:
            assert all(passed)


def search():
    """One local optimization per order. No global optimality inferred."""
    for n in (2, 3, 4, 5, 6, 8, 10, 12):
        def calc(params):
            c,w = params
            return solve(c+w*x, 6*w*h/(1+x**(2*n)))
        def margin(params):
            P,Q = calc(params)
            return P/Q-.475
        result = minimize(lambda v: -calc(v)[0], [6.89,.18],
                          method="SLSQP", bounds=[(6.4,7.3),(.02,.45)],
                          constraints={"type":"ineq", "fun":margin},
                          options={"ftol":1e-12})
        assert abs(margin(result.x)) < 1e-7
        print(f"Butterworth order {n:2d} candidate at 0.475, P={-result.fun:.8f}")
    for n,c,w,d in [(5,6.8859,.18695,.0005),(12,6.8842,.1941,.0028)]:
        def calc(i,j):
            return point(*solve(c+i*d+(w+j*d)*x, 6*(w+j*d)*h/(1+x**(2*n))))
        rows = np.array([calc(i,j) for i,j in itertools.product([-1,1],repeat=2)])
        assert min(rows[:,0]) > .02 and min(rows[:,2]) > .475
        print(f"Butterworth {n}, P Q efficiency", *(f"{v:.11f}" for v in calc(0,0)),
              f"all 4 center and width corners at +/-{d:g} pass")


if __name__ == '__main__':
    numerical_tests()
    search()
