"""Independent high-precision checks for the six-band counterexample.

Run with Python 3 and mpmath 1.3.0. Outputs a JSON record per trial.
Neither floating-point verification nor the finite examples prove the limit.
"""

import json

from mpmath import mp

mp.dps = 100
HOT, COLD = mp.mpf(2), mp.mpf(1)
VSTAR = mp.findroot(lambda x: x * mp.tanh(x / 2) - 3, 3)
NODES, WEIGHTS = mp.gauss_quadrature(16, "legendre")


def g(x):
    return mp.exp(-x) / (1 + mp.exp(-x))**2


def trial(t, hot=HOT, cold=COLD, v=VSTAR):
    U = hot * v
    V = (hot - cold) * v
    c = 1 / cold - 1 / hot
    D = 3 * U / 2
    J = c * g(v) * D**2 * t**10 / 2
    R = D**2 * g(v) / (4 * U * g(2 * v))
    beta = dict(H=1 / hot, C=1 / cold, A=1 / hot + c * t**2,
                B=1 / hot + c * t**2)
    mu = dict(H=mp.zero, C=V, A=c * U * (t**2 - t**4) / beta["A"],
              B=c * U * (t**2 + t**4) / beta["B"])
    left = dict(HA=U - U * t**2, HB=U + U * t**2,
                AC=U + U * t**4 / (1 - t**2), BC=U - U * t**4 / (1 - t**2),
                BA=2 * U, HC=U)
    width0 = dict(HA=D * t**4, HB=D * t**4, AC=D * t**5, BC=D * t**5,
                  BA=R * t**8, HC=D * t**5)
    variable = ("HA", "HB", "AC", "BC", "BA")

    def argument(i, E):
        return beta[i] * (E - mu[i])

    def density(pair, E):
        i, j = pair
        return 1 / (1 + mp.exp(argument(i, E))) - 1 / (1 + mp.exp(argument(j, E)))

    def primitive(i, E):
        z = -mp.exp(-argument(i, E))
        n = -mp.log1p(-z) / beta[i]
        return n, E * n + mp.polylog(2, z) / beta[i]**2

    def exact_integrals(pair, width):
        i, j = pair
        a = left[pair]
        b = a + width
        return tuple(r - s - p + q for r, s, p, q in zip(
            primitive(i, b), primitive(i, a), primitive(j, b), primitive(j, a)))

    def residual(charge, energy):
        return mp.matrix([
            (charge["HA"] + charge["HB"] - 2 * J) / J,
            (charge["HA"] + charge["BA"] - charge["AC"]) / J,
            (charge["HB"] - charge["BA"] - charge["BC"]) / J,
            (energy["HA"] + energy["BA"] - energy["AC"]) / (U * t**2 * J),
            (energy["HB"] - energy["BA"] - energy["BC"]) / (U * t**2 * J),
        ])

    def equations(*L):
        values = {pair: exact_integrals(pair, width0[pair] * ell)
                  for pair, ell in zip(variable, L)}
        return residual({p: x[0] for p, x in values.items()},
                        {p: x[1] for p, x in values.items()})

    def jacobian(*L):
        mat = mp.matrix(5)
        for i, (pair, ell) in enumerate(zip(variable, L)):
            b = left[pair] + width0[pair] * ell
            current = dict.fromkeys(variable, mp.zero)
            current[pair] = density(pair, b) * width0[pair]
            flux = {p: b * y for p, y in current.items()}
            col = residual(current, flux)
            col[0] += 2
            mat[:, i] = col
        return mat

    L = mp.findroot(equations, (1, 1, 1, 1, 1), J=jacobian, tol=mp.mpf("1e-63"))
    width = {p: width0[p] * ell for p, ell in zip(variable, L)}
    width["HC"] = width0["HC"]
    assert min(width.values()) > 0
    windows = sorted((left[p], left[p] + width[p]) for p in left)
    assert all(a[1] < b[0] for a, b in zip(windows, windows[1:]))

    # Cross-check the endpoint solution by independent quadrature, using E
    # rather than E-U for energy, and sum the pair entropy production.
    n, e = {}, {}
    entropy = mp.zero
    for pair, start in left.items():
        n[pair] = e[pair] = mp.zero
        i, j = pair
        for node, weight in zip(NODES, WEIGHTS):
            E = start + (node + 1) * width[pair] / 2
            dI = weight * density(pair, E) * width[pair] / 2
            assert dI > 0
            n[pair] += dI
            e[pair] += E * dI
            entropy += (argument(j, E) - argument(i, E)) * dI
    I = n["HA"] + n["HB"] + n["HC"]
    Q = e["HA"] + e["HB"] + e["HC"]
    P = V * I
    actual = 1 - P / ((1 - cold / hot) * Q)
    target = t**5 * (1 + mp.sqrt(t))
    baseline = 9 * hot * (hot - cold)**2 * v**3 * g(v) / (8 * cold)
    error = max(mp.norm(residual(n, e), mp.inf),
                abs((Q - U * I) * c / entropy - 1),
                abs((I - n["HC"] - n["AC"] - n["BC"]) / I),
                abs((Q - e["HC"] - e["AC"] - e["BC"]) / Q))
    assert 0 < actual < target
    assert error < mp.mpf("1e-45")
    assert 2 < P / (baseline * target**2) < 3

    def fmt(x):
        return mp.nstr(x, 16)

    return dict(t=fmt(t), TH=fmt(hot), TC=fmt(cold), v=fmt(v), V=fmt(V),
                target_gap=fmt(target), actual_gap=fmt(actual),
                power=fmt(P), heat=fmt(Q), efficiency=mp.nstr(P / Q, 30),
                P_over_K_target_squared=fmt(P / (baseline * target**2)),
                P_over_K_actual_squared=fmt(P / (baseline * actual**2)),
                max_normalized_residual=fmt(error),
                widths={p: fmt(w) for p, w in width.items()},
                no_return_A_energy_error_over_Ut2J=fmt((e["HA"] - e["AC"]) / (U * t**2 * J)))


if __name__ == "__main__":
    for divisor in (20, 50, 100, 1000, 10000):
        print(json.dumps(trial(mp.one / divisor), sort_keys=True))
