"""Midpoint LP cross-check of staggered reciprocal filters. No continuum certification."""
import json
import math
from pathlib import Path

import numpy as np
from scipy import sparse
from scipy.optimize import brentq, linprog
from scipy.special import expit

# Terminals H,C,A,B indexed 0,1,2,3. Positive currents follow the listed orientation.
PAIRS = np.array([(0, 1), (0, 2), (0, 3), (2, 1), (3, 1), (2, 3)])
INCIDENCE = np.eye(4)[PAIRS[:, 0]] - np.eye(4)[PAIRS[:, 1]]
# Six single swaps, three disjoint double swaps. Slack is the identity.
PATTERNS = np.vstack([np.eye(6), np.eye(6)[:3] + np.eye(6)[[5, 4, 3]]])
assert np.max(PATTERNS @ np.abs(INCIDENCE)) == 1

V = brentq(lambda u: u * math.tanh(u / 2) - 3, 3, 4)
K_STAR = 2 * (9 / 8) * V**3 * expit(V) * expit(-V)


def mesh(slopes, offsets, h, resolution, span):
    """Merge crossing meshes. Retain only midpoint cells in their union."""
    windows = []
    for i, j in PAIRS:
        slope = slopes[j] - slopes[i]
        if slope == 0:
            continue
        root = (offsets[i] - offsets[j]) / slope
        scale = 1.5 * h / np.sqrt(abs(slope))
        windows.append(root + np.linspace(-span, span, 2 * resolution * span + 1) * scale)
    nodes = np.unique(np.concatenate(windows))
    dx = np.diff(nodes)
    x = nodes[:-1] + dx / 2
    inside = np.logical_or.reduce([(w[0] <= x) & (x <= w[-1]) for w in windows])
    return x[inside], dx[inside]


def coefficients(e, gap, resolution, span, opposite):
    h = V * gap / (1 - gap)
    slopes = np.array([0, 1, e, 1 - 2 * e if opposite else 2 * e])
    offsets = np.array([0, 0, e**2, -(e**2)])
    x, dx = mesh(slopes, offsets, h, resolution, span)
    i, j = PAIRS.T
    u = V + (slopes + 1) * x[:, None] + offsets
    # Stable formula for f_i - f_j, also when the two logits almost coincide.
    diff = (slopes[j] - slopes[i]) * x[:, None] + (offsets[j] - offsets[i])
    lo, hi = np.minimum(u[:, i], u[:, j]), np.maximum(u[:, i], u[:, j])
    q = -np.expm1(-np.abs(diff)) * expit(-lo) * expit(hi) * np.sign(diff)
    # x=(E-2V)/2. Currents are scaled by V/(K* gap^2), including dE=2 dx.
    q *= dx[:, None] * (2 * V / (K_STAR * gap**2))
    flux = (q[:, None, :] * PATTERNS) @ INCIDENCE
    hot, probe_a, probe_b = [flux[:, :, k] for k in (0, 2, 3)]
    entropy = (q * diff) @ PATTERNS.T
    moment = x[:, None] / np.max(abs(x))
    columns = [hot, probe_a, probe_a * moment, probe_b, probe_b * moment, hot - entropy / h]
    return np.stack(columns, axis=-1).reshape(-1, 6), q, x


def run(e, gap, resolution, span, opposite, tolerance):
    matrix, q, x = coefficients(e, gap, resolution, span, opposite)
    n = len(x)
    capacity = sparse.kron(sparse.eye(n), np.ones((1, len(PATTERNS))), format="csr")
    options = dict(primal_feasibility_tolerance=tolerance, dual_feasibility_tolerance=tolerance)
    # Start without columns whose scales dwarf the entropy budget. Add any
    # omitted columns that violate the dual. Check all columns on completion.
    active = np.max(abs(matrix), axis=1) < 1e3
    for _ in range(6):
        subset = matrix[active]
        group = capacity[:, active]
        primal = linprog(
            -subset[:, 0], sparse.vstack([group, -subset[:, 5]]), np.r_[np.ones(n), 0],
            subset[:, 1:5].T, np.zeros(4), method="highs", options=options,
        )
        dual = linprog(
            np.r_[np.zeros(5), np.ones(n)], sparse.hstack([subset[:, 1:], -group.T]),
            -subset[:, 0], bounds=[(None, None)] * 4 + [(0, None)] * (n + 1),
            method="highs", options=options,
        )
        if not primal.success or not dual.success:
            raise RuntimeError((primal.message, dual.message))
        price = matrix[:, 0] + matrix[:, 1:] @ dual.x[:5]
        residual = price - capacity.T @ dual.x[5:]
        extra = (residual > 2 * tolerance) & ~active
        if not extra.any():
            break
        active |= extra
    else:
        raise RuntimeError("Column generation did not converge")

    mix = np.zeros(len(matrix))
    mix[active] = primal.x
    total = mix @ matrix
    current = ((mix.reshape(n, -1) @ PATTERNS) * q).sum(axis=0)
    balance = float(np.max(abs(total[1:5])))
    price_error = max(0.0, float(residual.max()))
    power = float(total[0] * K_STAR * gap**2)
    heat = float(np.dot((2 * V + 2 * x), (mix * matrix[:, 0]).reshape(n, -1).sum(axis=1))
                 * K_STAR * gap**2 / V)
    # Finite precision checks only. The dual inequalities cover every pattern at every node.
    assert max(balance, price_error, -total[5], -min(mix), -min(dual.x[4:]),
               np.max(capacity @ mix) - 1, abs(total[0] - dual.fun)) < 1e-7
    assert power > 0 and heat > 0 and abs(2 * power / heat - (1 - gap)) < 1e-10
    assert abs(sum(current[:3]) - total[0]) < 1e-7
    return [e, gap, resolution, n, total[0], dual.fun, balance, price_error, power, heat, *current]


def main():
    cfg = json.loads(Path(__file__).with_name("states.json").read_text())
    assert cfg["lead_temperatures"] == [2, 1]
    print("family,e,delta,resolution,nodes,primal,dual,balance_error,price_error,P,Q,HC,HA,HB,AC,BC,AB")
    for opposite in (False, True):
        rates = [cfg["opposite_resolution"]] if opposite else cfg["resolutions"]
        for e in cfg["e"]:
            for rate in rates:
                row = run(e, cfg["gap_factor"] * e**3, rate, cfg["span"], opposite, cfg["tolerance"])
                print("opposite" if opposite else "staggered", *(f"{x:.12g}" for x in row), sep=",")


if __name__ == "__main__":
    main()
