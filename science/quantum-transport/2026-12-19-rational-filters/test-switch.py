"""Numerical comparison and independent balance checks for two-pole.md."""
import csv
import json
from pathlib import Path
from math import exp, pi, sqrt, tanh
from functools import cache

import numpy as np
from scipy.integrate import quad_vec
from scipy.optimize import brentq, minimize, minimize_scalar
from scipy.special import expit

if not __debug__:
    raise RuntimeError("Tests require assertions enabled")


@cache
def rule(n):
    return np.polynomial.legendre.leggauss(n)


def grid(c, w, n):
    # Truncate thermal tails only after at least 48 hot thermal energies.
    steps = w * (2.0 ** np.arange(1 + int(np.log2(128 / w))))
    edges = np.unique(np.clip(np.r_[-110., c-steps[::-1], c, c+steps, 110.],
                              -110., 110.))
    half = np.diff(edges)/2
    x, q = rule(n)
    return ((edges[:-1]+half)[:, None]+half[:, None]*x).ravel(), (
        half[:, None]*q).ravel()


def spectrum(x, a, gamma, eps, p):
    W = 4*(eps*x+a*gamma)**2 / (
        ((x-a)**2+(gamma+eps)**2)*((x+a)**2+(gamma-eps)**2))
    return p+(1-2*p)*W


def solve(d, knobs, *, eps=0., p=0., direct=False, n=24):
    # T_H=2, T_C=1. Knobs are bias, center offset, width and squared pole split.
    v, t, s, split = knobs
    E0 = 2*v
    lam = E0*d/(1-d)
    c, w = E0+t*lam, s*lam
    a, gamma = sqrt(split), sqrt(1-split)
    assert abs(eps) < gamma and 0 <= p <= .5 and w > 0
    E, q = grid(c, w, n)
    W = spectrum((E-c)/w, a, gamma, eps, p)
    weight = np.array([q*W, q*W*(E-E0)])
    H, C = expit(-E/2), expit(v-E)
    # State vector stores probe shifts in particle and centered energy moments.
    z = np.zeros((2, 2))

    def state(z):
        mA, mB = z[0, 0], v+z[1, 0]
        TA = sqrt(4 + 6/pi**2*(z[0, 1]+E0*mA-.5*mA**2))
        TB = sqrt(1 + 6/pi**2*(z[1, 1]+v*z[1, 0]-.5*z[1, 0]**2))
        return mA, TA, mB, TB

    if direct:
        I, L = 2 * (weight @ (H-C))
    else:
        for step in range(150):
            mA, TA, mB, TB = state(z)
            A, B = expit((mA-E)/TA), expit((mB-E)/TB)
            zz = np.array([weight @ (B-H), weight @ (A-C)])
            if np.max(np.abs(zz-z)) <= 3e-15:
                break
            z = zz
        else:
            raise ArithmeticError('probe iteration did not converge')
        I, L = weight @ ((H-C)+(A-B))
    return v*I, E0*I+L, (lam*I-L)/d**3, state(z)


def ideal(d):
    # At fixed v, a direct filter admits [0,b] in u=E-E0.
    # b is selected by integral (u-lam)g(u) = 0, or infinity if slack.
    x, q = rule(80)

    def point(v):
        lam = 2*v*d/(1-d)

        def value(b):
            u = b*(1+x)/2
            z = (q*b/2)*(expit(-v-u/2)-expit(-v-u))
            return v*sum(z), z @ (u-lam)
        b = 96.
        if value(b)[1] > 0:
            b = brentq(lambda y: value(y)[1], lam, b, xtol=1e-14)
        return value(b)[0], b

    best = minimize_scalar(lambda v: -point(v)[0]/d**2, bounds=(.05,15),
                           method='bounded', options={'xatol': 2e-9})
    assert best.success
    return best.x, *point(best.x)


def tune(d, *, direct=False, fixed=False):
    start = [3.24, .75, .43, 2/3]
    bounds = [(2., 4.), (.4, 1.1), (.16, .74),
              ((2/3, 2/3) if fixed else (.38, .85))]

    @cache
    def run(z):
        return solve(d, z, direct=direct)

    best = minimize(lambda z: -run(tuple(z))[0]/d**2, start,
                    method='SLSQP', bounds=bounds,
                    constraints={'type': 'eq',
                                 'fun': lambda z: run(tuple(z))[2]-1e-6},
                    options={'ftol': 2e-10, 'maxiter': 100})
    assert best.success, best
    return best.x


def crosscheck(d, knobs, *, eps=0., p=0., direct=False):
    """Independently integrate total terminal currents from complex amplitudes."""
    v, t, s, split = knobs
    E0, lam = 2*v, 2*v*d/(1-d)
    c, w = E0+t*lam, s*lam
    a, gamma = sqrt(split), sqrt(1-split)
    P, Q, slack, (mA, TA, mB, TB) = solve(d, knobs, eps=eps, p=p,
                                            direct=direct, n=40)
    eye = np.eye(4)
    U = eye if direct else eye[[2, 3, 0, 1]]
    J = eye[[1, 0, 3, 2]]
    hi = (U+J)/2
    lo = (U-J)/2
    mu = np.array([0., v, 0., v] if direct else [0., v, mA, mB])
    temp = np.array([2., 1., 2., 1.] if direct else [2., 1., TA, TB])

    def value(E):
        x = (E-c)/w

        def resonator(offset, damping):
            return (x-offset-1j*damping)/(x-offset+1j*damping)
        A = hi*resonator(-a, gamma-eps)
        B = lo*resonator(a, gamma+eps)
        S = A+B
        assert np.max(np.abs(S.T-S)) < 2e-14
        assert np.max(np.abs(S.conj().T @ S-eye)) < 2e-14
        R = (1-p)*np.abs(S)**2+p*np.abs(A-B)**2
        f = expit((mu-E)/temp) if E >= 0 else -expit((E-mu)/temp)
        currents = np.sum(R*(f[:, None]-f[None, :]), axis=1)
        return np.r_[currents, E*currents]

    steps = np.r_[0., w*np.array([1., 4., 16., 64.])]
    points = sorted(set(np.r_[0., v, c-steps, c+steps]))
    result, error = quad_vec(value, -np.inf, np.inf, epsabs=2e-13, epsrel=2e-11,
                             points=points)
    ratio = 2 if direct else 1
    losses = [abs(v*result[0]*ratio-P), abs(result[4]*ratio-Q),
              abs(sum(result[:4])), abs(sum(result[4:]))]
    if not direct:
        losses += list(abs(result[[2, 3, 6, 7]]))
    assert max(losses) < 3e-12 and error < 8e-12, (losses, error)
    assert min(TA, TB, P, Q) > 0 and slack > 0, (P, Q, slack)
    return max(losses)


VSTAR = brentq(lambda v: v*tanh(v/2)-3, 3., 4.)


def K(v):
    return (9/4)*v**3*exp(-v)/(1+exp(-v))**2


def direct_upper(d):
    # Analytic inequality for each v bin in README, evaluated in binary64.
    edges = np.arange(0., 9.01, .01)
    results = [K(edges[-1])]
    for lo, hi in zip(edges, edges[1:]):
        a = lo*tanh(lo/2)*d/(1-d)
        factor = min(1., 1.-(9/8)*a+(63/80)*a**2)
        results.append(K(max(lo, min(hi, VSTAR)))*factor)
    return max(results)*(d/(1-d))**2


def stress_run(z, case, *, n=24):
    # case gives signed shift, fractional scaling and signed linewidth error
    # together with the dephasing floor.
    t_err, w_err, eps, p = case
    d = .02
    point = (z[0], z[1]+t_err, z[2]*(1+w_err), 2/3)
    P, Q, _, _ = solve(d, point, eps=eps, p=p, n=n)
    net = (1-.025*d)*P-.02*d**3
    total = Q+.06*d**3
    return net, total, (net-.49*total)/d**3, point


def scenarios(full=False):
    from itertools import product
    axis = np.array([-1., 0., 1.]) if full else np.array([-1., 1.])
    return list(product(.005*axis, .005*axis, .008*axis, (0., 2e-8)))


def robust():
    cases = scenarios()

    @cache
    def margins(z):
        rows = []
        for case in cases:
            P, Q, gap, _ = stress_run(z, case)
            rows.extend((P*1000-z[3], 2.6-Q*1000, gap-.005))
        return np.array(rows)

    opt = minimize(lambda z: -z[3], [3.12, .70, .36, 1.0],
                   method='SLSQP', bounds=[(2.,4.), (.52,.9), (.2,.5), (0.,1.5)],
                   constraints={'type': 'ineq', 'fun': lambda z: margins(tuple(z))},
                   options={'ftol': 1e-8, 'maxiter': 80})
    assert opt.success, opt
    return opt.x[:3]


DATA = Path(__file__).with_name('designs.json')


def search():
    rows = []
    for d in [.1,.05,.02,.01,.005,.002,.001]:
        z = tune(d)
        rows.append(dict(delta=d, switch=z.tolist(),
                         equal_modes=tune(d, direct=True).tolist(),
                         fixed_shape=tune(d, fixed=True).tolist()))
    return {'rows': rows, 'robust': robust().tolist()}


def test(data):
    errors = []
    rows = []
    for point in data['rows']:
        d = point['delta']
        v, best, b = ideal(d)
        upper = direct_upper(d)
        assert best <= upper
        for key in ('switch','equal_modes','fixed_shape'):
            z = point[key]
            pair = key == 'equal_modes'
            P, Q, gap, state = solve(d, z, direct=pair)
            P2, Q2, gap2, _ = solve(d, z, direct=pair, n=40)
            assert max(abs(P-P2), abs(Q-Q2)) < 3e-13
            assert min(gap, gap2) > 0 and P > upper and Q > 0
            errors.append(crosscheck(d, z, direct=pair))
            rows.append([d, key, *z, *state, P, Q, P/Q, v, b, best, upper,
                         P/best, P/upper])
            if key == 'switch':
                print(f"d={d:g}, P={P:.9g}, Q={Q:.9g}, P/box={P/best:.7f}, "
                      f"P/upper={P/upper:.7f}")
    assert abs(rows[-1][-2]-4*pi/9) < .004
    stressed = []
    z = data['robust']
    for case in scenarios(True):
        P, Q, gap, point = stress_run(z, case, n=40)
        assert P > direct_upper(.02) and 0 < Q <= .0026 and gap > .0049
        stressed.append([*case, P, Q, P/Q, P/direct_upper(.02)])
    # Full terminal-current replay for cases closest to each constraint.
    for i in [np.argmin(np.array(stressed)[:, 4]),
              np.argmax(np.array(stressed)[:, 5]),
              np.argmin(np.array(stressed)[:, 6])]:
        case = stressed[i][:4]
        _, _, _, point = stress_run(z, case)
        errors.append(crosscheck(.02, point, eps=case[2], p=case[3]))
    print(f"stress n={len(stressed)}")
    print("  min(net P, Q, efficiency, P/upper):",
          np.min(stressed, axis=0)[4:])
    print("  max(net P, Q, efficiency, P/upper):",
          np.max(stressed, axis=0)[4:])
    print(f"PASS {len(errors)} matrix replays, worst residual {max(errors):.3g}")
    return rows, stressed


def save(file, header, rows):
    with Path(__file__).with_name(file).open('w', newline='') as f:
        writer = csv.writer(f, lineterminator='\n')
        writer.writerow(header.split())
        writer.writerows(rows)


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--search', action='store_true',
                        help='Reoptimize and replace designs.json and CSV tables')
    args = parser.parse_args()
    data = search() if args.search else json.loads(DATA.read_text())
    results, stress = test(data)
    if args.search:
        DATA.write_text(json.dumps(data, indent=2)+'\n')
        save('results.csv',
             'delta design V t s a2 mu_A T_A mu_B T_B P Q efficiency V_box '
             'width_box P_box P_upper ratio_box ratio_upper', results)
        save('stress.csv',
             'dt dw epsilon floor net_P total_Q efficiency ratio_upper', stress)
    else:
        for name, rows in [('results.csv',results), ('stress.csv',stress)]:
            with Path(__file__).with_name(name).open() as f:
                expected = list(csv.reader(f))[1:]
            assert len(rows) == len(expected)
            for got, want in zip(rows, expected):
                assert len(got) == len(want)
                for x, y in zip(got, want):
                    if isinstance(x,str):
                        assert x == y
                    else:
                        assert np.isclose(x,float(y),rtol=2e-6,atol=2e-13), (x,y)
