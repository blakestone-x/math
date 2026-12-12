"""Exact standalone verifier for strict dimension separation at B=13.2879.

The JSON files are explicit integer witnesses. No floating-point value enters
a proof assertion. The primal certificate uses exact Hermite integration and
Bernstein/geometric bounds. The dual certificate uses exact rational local
forms, directed fixed-point rounding, and exact Schur steps.
"""
from fractions import Fraction as Q
from hashlib import sha256
from math import comb
import json
from pathlib import Path

Z = 10**12
Y = 10**20
FIX = 10**34
B = Q(132879, 10000)
b = B * B / 2
EXPECTED = {
    "132879.json": "bee410f830abc2435e2e65e7566d01284e009077d8b496bbca5027185ae93078",
    "dim3-132879.json": "0a6f7fb9914d2da84c4abd799c2a84652fda744b65ff1b5cadd25485cc2a3427",
}


def add(a, c):
    n = max(len(a), len(c))
    return [Q(a[i] if i < len(a) else 0) + Q(c[i] if i < len(c) else 0)
            for i in range(n)]


def mul(a, c):
    out = [Q(0)] * (len(a) + len(c) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(c):
            out[i + j] += x * y
    return out


def deriv(a):
    return [i * a[i] for i in range(1, len(a))]


def integ01(a):
    return sum((x / (i + 1) for i, x in enumerate(a)), Q(0))


# Cubic Hermite basis in coordinates (value_0, h*slope_0,
# value_1, h*slope_1) on a unit reference cell.
H = ([1, 0, -3, 2], [0, 1, -2, 1],
     [0, 0, 3, -2], [0, 0, -1, 1])


def panel_poly(left, right, h):
    weights = (Q(left[0], Y), h * Q(left[1], Y),
               Q(right[0], Y), h * Q(right[1], Y))
    out = [Q(0)] * 4
    for weight, basis in zip(weights, H):
        for j, coefficient in enumerate(basis):
            out[j] += weight * coefficient
    return out


def compose_affine(a, left, width):
    out = [Q(0)] * len(a)
    for i, coefficient in enumerate(a):
        for j in range(i + 1):
            out[j] += (coefficient * comb(i, j) * left ** (i - j)
                       * width ** j)
    return out


def bernstein_controls(power):
    n = len(power) - 1
    return [sum((power[i] * Q(comb(k, i), comb(n, i))
                 for i in range(k + 1)), Q(0)) for k in range(n + 1)]


def reciprocal_upper(poly, depth=0):
    controls = bernstein_controls(poly)
    lo, hi = min(controls), max(controls)
    assert lo > 0
    if (hi - lo) * 64 > hi + lo:
        assert depth < 20
        return (reciprocal_upper(compose_affine(poly, Q(0), Q(1, 2)), depth + 1)
                + reciprocal_upper(
                    compose_affine(poly, Q(1, 2), Q(1, 2)), depth + 1)) / 2
    center = (lo + hi) / 2
    x = list(poly)
    x[0] -= center
    x = [-value / center for value in x]
    total = Q(0)
    power = [Q(1)]
    for _ in range(8):
        total += integ01(power)
        power = mul(power, x)
    rho = (hi - lo) / (hi + lo)
    total += rho**8 / (1 - rho)
    return total / center


def is_integer(value):
    return type(value) is int


def load_witness(path, expected_vectors):
    path = Path(path)
    raw = path.read_bytes()
    assert sha256(raw).hexdigest() == EXPECTED[path.name]
    data = json.loads(raw)
    assert type(data) is list and len(data) == 4
    nodes, vectors, saved_scale, rows = data
    assert type(nodes) is list and len(nodes) == 121
    assert all(is_integer(x) for x in nodes)
    assert nodes[0] == 0 and nodes[-1] == Z // 2
    assert all(left < right for left, right in zip(nodes, nodes[1:]))
    assert vectors == expected_vectors
    for vector in vectors:
        entries = vector if type(vector) is list else [vector]
        assert entries and all(is_integer(x) for x in entries)
        assert sum(x*x for x in entries) > 0
    assert is_integer(saved_scale) and saved_scale > 0
    assert type(rows) is list and len(rows) == len(vectors)
    for row in rows:
        assert type(row) is list and len(row) == 2 * len(nodes)
        assert all(is_integer(x) for x in row)
        assert row[0] == row[1] == 0
        assert row[-1] == 0
    return nodes, vectors, saved_scale, rows


def primal_lower(path):
    nodes, vectors, _, rows = load_witness(path, [[5, 0], [5, 1]])
    squared = [sum(x*x for x in vector) for vector in vectors]
    energy = Q(0)
    qpanels = []
    for i, (za, zb) in enumerate(zip(nodes, nodes[1:])):
        h = Q(zb - za, Z)
        q = [Q(0)] * 7
        for mode, t in enumerate(squared):
            p = panel_poly(rows[mode][2*i:2*i+2],
                           rows[mode][2*i+2:2*i+4], h)
            pp, ppp = deriv(p), deriv(deriv(p))
            energy += 2 * (h * t * integ01(mul(p, p))
                           + Q(2, h) * integ01(mul(pp, pp))
                           + Q(1, t * h**3) * integ01(mul(ppp, ppp)))
            q = add(q, mul(p, p))
        qpanels.append((h, q))
    scale = 10**24
    energy_bar = Q(-(-energy.numerator * scale // energy.denominator), scale)
    assert energy <= energy_bar
    resistance = Q(0)
    for h, q in qpanels:
        conductivity = [b * coefficient / energy_bar for coefficient in q]
        conductivity[0] += 1
        resistance += 2 * h * reciprocal_upper(conductivity)
    return energy, energy_bar, resistance, 1 / resistance


def gram_matrix(left, right):
    return [[integ01(mul(left[i], right[j])) for j in range(4)]
            for i in range(4)]


G0 = gram_matrix(H, H)
G1 = gram_matrix(tuple(deriv(x) for x in H),
                 tuple(deriv(x) for x in H))
G2 = gram_matrix(tuple(deriv(deriv(x)) for x in H),
                 tuple(deriv(deriv(x)) for x in H))
G02 = gram_matrix(H, tuple(deriv(deriv(x)) for x in H))


def lower_local_form(t, g, h):
    """Lower local form in common physical coordinates (w,w')."""
    a = t * h * h
    c = t * (t - g * g) * h**4
    V = Q(90) + min(c, Q(0))
    assert V > 0
    scaled = [[Q(0) for _ in range(4)] for _ in range(4)]
    for i in range(4):
        for j in range(4):
            cross = (G02[i][j] + G02[j][i]) / 2
            loss = (c*c*G0[i][j] - 4*a*c*cross
                    + 4*a*a*G2[i][j]) / V
            scaled[i][j] = (G2[i][j] + 2*a*G1[i][j]
                            + c*G0[i][j] - loss) / h**3
    # Convert (w0,h*w0',w1,h*w1') to the common coordinates
    # (w0,w0',w1,w1') before rounding and gluing unequal cells.
    factors = (Q(1), h, Q(1), h)
    return [[scaled[i][j] * factors[i] * factors[j]
             for j in range(4)] for i in range(4)]


def floor_fixed(x):
    return x.numerator * FIX // x.denominator


def integer_lower_matrix(matrix):
    dimension = len(matrix)
    assert dimension == 4 and all(len(row) == dimension for row in matrix)
    out = [[floor_fixed(x) for x in row] for row in matrix]
    for i in range(dimension):
        out[i][i] -= dimension
    return out


def schur_step(local, prior):
    assert len(local) == 4 and len(prior) == 2
    for i in range(2):
        for j in range(2):
            local[i][j] += prior[i][j]
    a, cross, c = local[0][0], local[0][1], local[1][1]
    determinant = a*c - cross*cross
    assert a > 0 and determinant > 0
    coupling = [[local[i][j] for j in range(2, 4)] for i in range(2)]
    out = [[0, 0], [0, 0]]
    for j in range(2):
        for k in range(j, 2):
            numerator = (c*coupling[0][j]*coupling[0][k]
                         - cross*(coupling[0][j]*coupling[1][k]
                                  + coupling[1][j]*coupling[0][k])
                         + a*coupling[1][j]*coupling[1][k])
            value = (local[2+j][2+k]*determinant - numerator) // determinant
            if j == k:
                value -= 2
            out[j][k] = out[k][j] = value
    return out


def build_dual_cells(path):
    nodes, _, saved_scale, rows = load_witness(path, [5])
    row = rows[0]
    cells = []
    subdivisions = 84
    factor = Q(saved_scale, 10**8) * Q(999999998, 10**9)
    assert factor > 0
    for i, (za, zb) in enumerate(zip(nodes, nodes[1:])):
        parent_h = Q(zb - za, Z)
        p = panel_poly(row[2*i:2*i+2], row[2*i+2:2*i+4], parent_h)
        for j in range(subdivisions):
            midpoint = Q(2*j + 1, 2*subdivisions)
            value = sum((coefficient * midpoint**degree
                         for degree, coefficient in enumerate(p)), Q(0))
            conductivity = 1 + b*value*value
            scaled = Q(10**12) * factor / conductivity
            g = Q(scaled.numerator // scaled.denominator, 10**12)
            assert 0 < g <= factor
            cells.append((parent_h / subdivisions, g))
    assert len(cells) == 120 * subdivisions
    assert 2 * sum((h for h, _ in cells), Q(0)) == 1
    return cells


def dual_upper(path):
    cells = build_dual_cells(path)
    integral_g = 2 * sum((h*g for h, g in cells), Q(0))
    integral_g2 = 2 * sum((h*g*g for h, g in cells), Q(0))
    assert integral_g > 0
    objective = (integral_g2 + b) / integral_g**2
    max_g2 = max(g*g for _, g in cells)
    assert max_g2 < 23**2
    diagnostics = []
    for k in range(1, 23):
        prior = None
        t = Q(k*k)
        minimum_path_diagonal = None
        for cell_index, (h, g) in enumerate(cells):
            local = integer_lower_matrix(lower_local_form(t, g, h))
            if prior is None:
                prior = [row[2:4] for row in local[2:4]]
            else:
                try:
                    prior = schur_step(local, prior)
                except AssertionError as error:
                    raise AssertionError((k, cell_index, prior, local[:2])) from error
            current = min(prior[0][0], prior[1][1])
            minimum_path_diagonal = (current if minimum_path_diagonal is None
                                     else min(minimum_path_diagonal, current))
        assert prior[0][0] > 0 and prior[1][1] > 0
        diagnostics.append((k, prior[0][0], prior[1][1],
                            minimum_path_diagonal))
    return objective, max_g2, diagnostics


def decimal_up(value, places):
    scale = 10**places
    return Q(-(-value.numerator * scale // value.denominator), scale)


def decimal_down(value, places):
    scale = 10**places
    return Q(value.numerator * scale // value.denominator, scale)


def main():
    assert __debug__, "run without python -O: assertions are the certificate"
    root = Path(__file__).resolve().parent
    print("standalone exact dimension certificate")
    print("budget", B)
    for name in ("132879.json", "dim3-132879.json"):
        digest = sha256((root / name).read_bytes()).hexdigest()
        print("sha256", name, digest)
    energy, energy_bar, resistance, lower = primal_lower(root / "dim3-132879.json")
    upper, max_g2, diagnostics = dual_upper(root / "132879.json")
    print("three-dimensional energy 24dp interval",
          decimal_down(energy, 24), decimal_up(energy, 24))
    print("three-dimensional rounded energy", energy_bar)
    print("energy rounding excess positive", energy_bar - energy > 0)
    print("three-dimensional resistance upper 18dp",
          decimal_up(resistance, 18))
    print("planar max g squared", max_g2)
    print("planar universal upper 18dp", decimal_up(upper, 18))
    print("three-dimensional lower 18dp", decimal_down(lower, 18))
    print("planar universal upper 12dp", decimal_up(upper, 12))
    print("three-dimensional lower 12dp", decimal_down(lower, 12))
    scaled_gap = (lower - upper) * 10**12
    print("strict gap times 10^12 interval",
          decimal_down(scaled_gap, 15), decimal_up(scaled_gap, 15))
    print("radii checked", len(diagnostics))
    for k, value, slope, minimum in diagnostics:
        print("terminal", k, value, slope, "path_min_diag", minimum)
    minimum_terminal = min(min(value, slope) for _, value, slope, _ in diagnostics)
    print("minimum terminal diagonal", minimum_terminal)
    assert upper <= Q(1775608697777, 10**12)
    assert lower >= Q(1775608697882, 10**12)
    assert lower > upper
    assert (lower - upper) * 10**12 > 100
    assert minimum_terminal == 15286774191765525935589348844
    print("VERIFIED: N2(13.2879) < N3(13.2879)")


if __name__ == "__main__":
    main()
