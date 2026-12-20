"""Exact three-clock construction from algorithm.md. Python 3.11+, stdlib only.

By default run deterministic replay cases. Alternatively give one JSON file with
  rates: a square array of nonnegative off-diagonal rates, zero diagonal
  eta: optional rational relative tolerance in (0,1), default "1/10"
  through: optional integer index starting at zero
  observable: optional nonconstant real column instead of through
  starts: optional list of initial probability vectors.
Use integers or strings such as "1/3" for rational entries. The default output
is a compact representation. Use --hex to print every multiplier in full.
The theorem guarantees signs at late times, not a feasible observation time.
"""

import argparse
import json
from fractions import Fraction as F
from itertools import combinations
from math import factorial, lcm


def require(condition, message):
    if not condition:
        raise ValueError(message)


def rational(x):
    require(type(x) in (int, str), "Use integers or rational strings")
    return F(x)


def clear(v):
    d = lcm(*(a.denominator for a in v))
    return [int(a * d) for a in v]


def diagonal(n):
    return [[F(i == j) for j in range(n)] for i in range(n)]


def norm(a):
    return max((sum(map(abs, row)) for row in a), default=0)


def multiply(a, b):
    cols = list(zip(*b))
    return [[sum(x * y for x, y in zip(row, col)) for col in cols] for row in a]


def reduce_matrix(a, inverse=False):
    n = len(a)
    rows = [list(map(F, r)) + e for r, e in zip(a, diagonal(n))]
    det = F(1)
    for j in range(n):
        k = next((k for k in range(j, n) if rows[k][j]), None)
        if k is None:
            require(not inverse, "Singular matrix")
            return F(0)
        if k != j:
            rows[k], rows[j] = rows[j], rows[k]
            det = -det
        entry = rows[j][j]
        det *= entry
        rows[j] = [x / entry for x in rows[j]]
        for i in range(n):
            if i != j and rows[i][j]:
                factor = rows[i][j]
                rows[i] = [x - factor * y for x, y in zip(rows[i], rows[j])]
    return [row[n:] for row in rows] if inverse else det


def inverse(a):
    return reduce_matrix(a, inverse=True)


def generator(rates):
    n = len(rates)
    require(n >= 3, "Need at least three states")
    a = []
    for i, row in enumerate(rates):
        require(len(row) == n, "Square matrix required")
        row = list(map(rational, row))
        require(row[i] == 0 and min(row) >= 0, "Invalid rates")
        row[i] = -sum(row)
        a.extend(-x for x in row)
    a = clear(a)
    k = [a[j:j+n] for j in range(0, n*n, n)]
    for mat in [k, list(zip(*k))]:
        seen, pending = {0}, [0]
        while pending:
            for j, value in enumerate(mat[pending.pop()]):
                if value < 0 and j not in seen:
                    seen.add(j)
                    pending.append(j)
        require(len(seen) == n, "The chain must be irreducible")
    return k


def stationary(k):
    pi = inverse([r[:-1] + [1] for r in k])[-1]
    assert min(pi) > 0 and sum(pi) == 1
    assert not any(multiply([pi], k)[0])
    return pi


def schur(k, retained):
    others = [i for i in range(len(k)) if i not in retained]

    def block(i, j):
        return [[F(k[r][c]) for c in j] for r in i]

    m = block(retained, retained)
    if not others:
        return m, F(1)
    g = inverse(block(others, others))
    a = multiply(multiply(block(retained, others), g), block(others, retained))
    m = [[x - y for x, y in zip(r, s)] for r, s in zip(m, a)]
    assert all(sum(r) == 0 for r in m)
    return m, max(F(1), norm(g))


def optimize(m):
    a = []
    for i in range(3):
        j, k = (i + 1) % 3, (i + 2) % 3
        a.append(1 - m[j][k] * m[k][j] / (m[j][j] * m[k][k]))
    den = sum(a)**2 - 2 * sum(t*t for t in a)
    assert den > 0
    q2 = 4*a[0]*a[1]*a[2]/den - 1
    if not q2:
        return None
    x = [t * (sum(a) - 2*t)/den for t in a]
    assert sum(x) == 1 and min(x) > 0 and 0 < q2 <= F(1, 3)
    ray = clear([m[i][i]/x[i] for i in range(3)])
    s = sum(m[i][i]/ray[i] for i in range(3))
    return q2, ray, s


# Univariate polynomials, coefficients in ascending powers.
def trim(p):
    while p and not p[-1]:
        p.pop()
    return p


def monic(p):
    return [x / p[-1] for x in p]


def divide(p, q):
    p = p.copy()
    out = [F(0)] * (len(p) - len(q) + 1)
    while p and len(p) >= len(q):
        i = len(p) - len(q)
        c = out[i] = p[-1] / q[-1]
        for j, x in enumerate(q):
            p[i+j] -= c*x
        trim(p)
    return out, p


def gcd(p, q):
    while q:
        p, q = q, monic(divide(p, q)[1])
    return monic(p)


def interpolate(values):
    p = [F(0)] * len(values)
    term = [F(1)]
    scale = 1
    for i in range(len(values)):
        for j, a in enumerate(term):
            p[j] += values[0] * a / scale
        values = [b-a for a, b in zip(values, values[1:])]
        scale *= i+1
        term = [a-i*b for a, b in zip([F(0)] + term, term + [F(0)])]
    return p


def moving_norm(k, triple):
    n = len(k)
    coefficients = []
    for mask in range(8):
        h = [1]*n
        for j, i in enumerate(triple):
            h[i] = (mask >> j) & 1
        values = []
        for z in range(n+1):
            mat = [row.copy() for row in k]
            for i in range(n):
                mat[i][i] -= z*h[i]
            values.append(reduce_matrix(mat))
        coefficients.append(interpolate(values))
    for bit in (1, 2, 4):
        for mask in range(8):
            if mask & bit:
                p, q = coefficients[mask], coefficients[mask-bit]
                coefficients[mask] = [x-y for x, y in zip(p, q)]
    common = []
    for p in coefficients:
        common = gcd(common, trim(p))
    assert len(common) >= 2 and not common[0]
    out = []
    for p in coefficients:
        quotient, remainder = divide(p, common)
        assert not remainder
        out.extend(quotient)
    return sum(map(abs, clear(out))), len(common)-1


def solve(data, detailed=False):
    k = generator(data["rates"])
    n = len(k)
    pi = stationary(k)
    obs = data.get("observable")
    through = data.get("through")
    require(through is None or obs is None, "Choose through or observable")
    require(through is None or type(through) is int and 0 <= through < n,
            "Bad prescribed state")
    eta = rational(data.get("eta", "1/10"))
    require(0 < eta < 1, "Tolerance outside (0,1)")
    weights = clear(pi)
    u = max(max(map(abs, row)) for row in k)
    u = max(u, max(weights))
    if obs is not None:
        obs = clear(list(map(rational, obs)))
        require(len(obs) == n and min(obs) != max(obs), "Bad observable")
        u = max(u, max(weights)*max(map(abs, obs)))
    for row in data.get("starts", []):
        row = list(map(rational, row))
        require(len(row) == n and min(row) >= 0 and sum(row) == 1,
                "Bad initial law")
        u = max(u, max(clear(row)))

    best = None
    for choice in combinations(range(n), 3):
        if through is not None and through not in choice:
            continue
        if obs is not None and len({obs[i] for i in choice}) < 2:
            continue
        m, c = schur(k, choice)
        answer = optimize(m)
        if answer is not None and (best is None or answer[0] > best[0]):
            best = (*answer, choice, c)
    require(best is not None, "The chain is reversible")
    q2, ray, s, triple, c = best

    pnorm, fixed_degree = moving_norm(k, triple)
    v = n*n*u*u*factorial(n-1)*(u+1)**(n-1)
    w = factorial(2*n)*max(pnorm, v)**(2*n)
    d = 4*n
    base = w+2
    exponents = [1, d+1, (d+1)**2]
    x = [base**e for e in exponents]
    wprime = w*(1+max(ray)+max(x))**(3*d)
    metric = [weights[i]*r for i, r in zip(triple, ray)]
    a = F(2*max(metric), min(metric))
    d1 = 2*c*c*norm(k)**2+max(x)
    radius = eta*s*q2/8
    cut = 4*c*s + 4*a*d1*s/radius
    t = max(wprime+2, int(cut)+1)
    assert t > cut and t > wprime
    h = [1]*n
    for i, r, offset in zip(triple, ray, x):
        h[i] = t*r + offset
    assert min(h[i] for i in triple) > 1

    def show(x):
        return str(x) if x.bit_length() < 13000 else hex(x)

    def ratio(x):
        return show(x.numerator) + "/" + show(x.denominator)

    result = {
        "triple_zero_based": triple,
        "trace_optimum_squared": ratio(q2),
        "certified_ratio_squared_lower_bound": ratio((1-eta)**2*q2),
        "fixed_spectral_factor_degree": fixed_degree,
        "multiplier_bit_lengths": [x.bit_length() for x in h],
        "construction": {
            "formula": "H[i] = t*ray[i] + base**powers[i] on triple, 1 elsewhere",
            "ray": [show(r) for r in ray],
            "base": show(base),
            "powers": exponents,
            "t": "Wprime+2" if t == wprime+2 else "floor(cut)+1",
            "D": d,
        },
    }
    if t == wprime+2:
        result["construction"]["Wprime"] = (
            "(base-2)*(1+max(ray)+base**max(powers))**(3*D)"
        )
    else:
        result["construction"]["t"] = show(t)
    if detailed:
        result["multipliers_hex"] = [hex(v) for v in h]
    return result


def replay():
    for data in (
        {"rates": [[0, 1, 0], [0, 0, 1], [1, 0, 0]]},
        {"rates": [[0, 1001, 999], [999, 0, 1001],
                   ["1007006/1000", "1004994/1000", 0]],
         "eta": "1/100", "through": 0},
        {"rates": [[0, 12, 5, 3], [12, 0, 3, 5],
                   [3, 5, 0, 12], [5, 3, 12, 0]],
         "starts": [["1/4"]*4], "observable": [1, -1, 0, 0]},
        {"rates": [[0, 1, 0, 1, 1], [0, 0, 1, 0, 0],
                   [1, 0, 0, 0, 0], [1, 0, 0, 0, 0], [1, 0, 0, 0, 0]],
         "through": 0},
    ):
        result = solve(data)
        print("triple", result["triple_zero_based"],
              "ratio^2", result["trace_optimum_squared"],
              "fixed degree", result["fixed_spectral_factor_degree"],
              "bits", result["multiplier_bit_lengths"])
        if len(data["rates"]) == 3:
            expected = F(1, 3) if "eta" not in data else F(1, 3000000)
            assert F(result["trace_optimum_squared"]) == expected
        if len(data["rates"]) == 5:
            assert result["fixed_spectral_factor_degree"] == 2

    print("All exact construction checks passed.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run Python with assertions enabled")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", nargs="?", help="path to JSON input")
    parser.add_argument("--hex", action="store_true",
                        help="also emit complete hexadecimal multipliers")
    args = parser.parse_args()
    if args.input:
        with open(args.input, encoding="utf-8") as stream:
            print(json.dumps(solve(json.load(stream), args.hex), indent=2))
    else:
        replay()
