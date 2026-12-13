"""Independent exact replay of the proposed B=1000 N3 upper certificate.

The Hermite Gram matrices are regenerated from polynomial definitions.
All proof decisions use integers or Fraction. Floating point appears only
when printing a diagnostic.
"""
from fractions import Fraction as F
from hashlib import sha256
from math import comb
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
WITNESS = ROOT / "dim3-1000.json"
EXPECTED_SHA = "b2d8a49386b5c0cb57d6627e633140ab2fc23d204681edf6157fc697cffb3104"
EXPECTED_SQUARES = [32, 34, 485, 3866, 21640, 100570, 530180, 3898161]
Z, Y, GSCALE, ROUND = 10**12, 10**20, 10**8, 10**25
BUDGET, SUBDIVISIONS, SHRINK = 500000, 10, 999992
FORM_SCALE = 10**24


def poly_derivative(p):
    return [i*p[i] for i in range(1, len(p))]


def poly_product(p, q):
    out = [F(0)]*(len(p)+len(q)-1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i+j] += x*y
    return out


def integrate01(p):
    return sum((x/F(i+1) for i, x in enumerate(p)), F(0))


HERMITE = (
    [F(1), F(0), F(-3), F(2)],
    [F(0), F(1), F(-2), F(1)],
    [F(0), F(0), F(3), F(-2)],
    [F(0), F(0), F(-1), F(1)],
)


def gram(order):
    basis = HERMITE
    for _ in range(order):
        basis = tuple(poly_derivative(p) for p in basis)
    return [[int(420*integrate01(poly_product(p, q))) for q in basis]
            for p in basis]


M0, M1, M2 = gram(0), gram(1), gram(2)
assert M0 == [[156,22,54,-13],[22,4,13,-3],[54,13,156,-22],[-13,-3,-22,4]]
assert M1 == [[504,42,-504,42],[42,56,-42,-14],[-504,-42,504,-42],[42,-14,-42,56]]
assert M2 == [[5040,2520,-5040,2520],[2520,1680,-2520,840],
              [-5040,-2520,5040,-2520],[2520,840,-2520,1680]]


def quadratic(matrix, vector):
    return sum(vector[i]*matrix[i][j]*vector[j]
               for i in range(4) for j in range(4))


def load_and_build():
    raw = WITNESS.read_bytes()
    assert sha256(raw).hexdigest() == EXPECTED_SHA
    nodes, vectors, scale, rows = json.loads(raw)
    assert len(nodes) == 161 and nodes[0] == 0 and 2*nodes[-1] == Z
    assert all(type(x) is int for x in nodes)
    assert all(a < b for a, b in zip(nodes, nodes[1:]))
    assert vectors == [[4,4],[3,5],[1,22],[29,55],[18,146],[9,317],[14,728],[345,1944]]
    squares = [sum(x*x for x in vector) for vector in vectors]
    assert squares == EXPECTED_SQUARES
    assert type(scale) is int and scale > 0
    assert len(rows) == len(squares)
    assert all(len(row) == 2*len(nodes) and row[:2] == [0,0] and row[-1] == 0
               and all(type(x) is int for x in row) for row in rows)

    energy_integer = 0
    raw_cells = []
    for cell, (left, right) in enumerate(zip(nodes, nodes[1:])):
        width = right-left
        cubics = []
        for t, row in zip(squares, rows):
            a, u, c, v = row[2*cell:2*cell+4]
            q = [Z*a, width*u, Z*c, width*v]
            numerator = (
                quadratic(M0, q)*t*t*10**12*width**4
                + 2*quadratic(M1, q)*t*10**12*width**2*Z**2
                + quadratic(M2, q)*Z**4*10**12
            )
            denominator = 420*Y**2*Z**3*width**3*t*10**12
            energy_integer += -((-2*ROUND*numerator)//denominator)
            cubics.append((q[0], q[1], 3*(q[2]-q[0])-2*q[1]-q[3],
                           2*(q[0]-q[2])+q[1]+q[3]))

        for subcell in range(SUBDIVISIONS):
            coeff = [0]*7
            for a, u, c, v in cubics:
                x = a*SUBDIVISIONS**3 + u*subcell*SUBDIVISIONS**2 + c*subcell**2*SUBDIVISIONS + v*subcell**3
                y = u*SUBDIVISIONS**2 + 2*c*subcell*SUBDIVISIONS + 3*v*subcell**2
                s = c*SUBDIVISIONS + 3*v*subcell
                terms = (x*x, 2*x*y, 2*x*s+y*y, 2*x*v+2*y*s,
                         s*s+2*y*v, 2*s*v, v*v)
                for degree, value in enumerate(terms):
                    coeff[degree] += value
            raw_cells.append((width, coeff))

    # The normalization uses the total energy of the complete witness, not the
    # running energy accumulated up to the current physical cell.
    cells = []
    for width, coeff in raw_cells:
            base = energy_integer*(Z*Y*SUBDIVISIONS**3)**2
            conductivity = [BUDGET*ROUND*x for x in coeff]
            conductivity[0] += base
            mean = sum((F(x, i+1) for i, x in enumerate(conductivity)), F(0))
            lower = min(sum(F(conductivity[j]*comb(i,j), comb(6,j))
                            for j in range(i+1)) for i in range(7))
            assert lower > 0
            g = int(F(scale*base*SHRINK, 10**6)/mean)
            assert g > 0
            cells.append((width, g))
    assert energy_integer > 0 and len(cells) == 1600
    return scale, energy_integer, cells


def objective(cells):
    integral = sum(2*width*g for width, g in cells)
    square = sum(2*width*g*g for width, g in cells)
    denominator_scale = Z*SUBDIVISIONS
    return F((square+BUDGET*denominator_scale*GSCALE**2)*denominator_scale,
             integral**2)


def is_sum_two_squares(n):
    original = n
    p = 2
    while p*p <= n:
        exponent = 0
        while n % p == 0:
            n //= p
            exponent += 1
        if p % 4 == 3 and exponent % 2:
            return False
        p = 3 if p == 2 else p+2
    return n % 4 != 3


def brute_check_two_square_predicate(limit=10000):
    represented = {a*a+b*b for a in range(int(limit**0.5)+1)
                   for b in range(int(limit**0.5)+1)
                   if a*a+b*b <= limit}
    assert all(is_sum_two_squares(n) == (n in represented)
               for n in range(1, limit+1))


def local_entry(width, g, t, ratio_num, ratio_den):
    total_width = Z*SUBDIVISIONS
    derivative = min(FORM_SCALE,
                     FORM_SCALE*t*width**2//total_width**2)
    mass = min(
        FORM_SCALE,
        FORM_SCALE*t*(ratio_num*t*GSCALE**2-ratio_den*g*g)*width**4
        // (ratio_den*GSCALE**2*total_width**4),
    )
    remainder = 81*FORM_SCALE + min(mass, 0)
    assert remainder > 0
    c0 = (mass*remainder-2*mass*mass)*ROUND//(remainder*width**3)
    c1 = 2*derivative*ROUND//width**3
    c2 = (FORM_SCALE*remainder-8*derivative*derivative)*ROUND//(remainder*width**3)

    def entry(i, j):
        return (c0*M0[i][j]+c1*M1[i][j]+c2*M2[i][j]) * width**((i&1)+(j&1))
    return entry


def check_form(cells, t, ratio_num=1, ratio_den=1):
    last = max((j for j, (_, g) in enumerate(cells)
                if ratio_num*t*GSCALE**2 < ratio_den*g*g), default=-1)
    state = None
    for j, (width, g) in enumerate(cells):
        entry = local_entry(width, g, t, ratio_num, ratio_den)
        if state is None:
            state = [entry(2,2), entry(2,3), entry(3,3)]
        else:
            x, y, z = state
            x += entry(0,0)
            y += entry(0,1)
            z += entry(1,1)
            determinant = x*z-y*y
            if x <= 0 or determinant <= 0:
                return False
            e, f, h, i = entry(0,2), entry(0,3), entry(1,2), entry(1,3)
            q00 = (z*e*e-2*y*e*h+x*h*h)
            q01 = (z*e*f-y*(e*i+h*f)+x*h*i)
            q11 = (z*f*f-2*y*f*i+x*i*i)
            state = [entry(2,2)-q00//determinant-1,
                     entry(2,3)-q01//determinant,
                     entry(3,3)-q11//determinant-1]
        x, y, z = state
        if j >= last and x > 0 and x*z >= y*y:
            return True
    x, y, z = state
    return x >= 0 and z >= 0


def verify_spectrum(cells):
    cutoff = max(g for _, g in cells)**2//GSCALE**2
    calls = leaves = admissible_leaves = 0
    failures = []

    def trial(t, p=1, q=1):
        nonlocal calls
        calls += 1
        return check_form(cells, t, p, q)

    def block(a, b):
        nonlocal leaves, admissible_leaves
        if b < a:
            return
        if b-a >= 3:
            p, q = 4*a*b, (a+b)**2
            if trial(a, p, q) and trial(b, p, q):
                return
            middle = (a+b)//2
            block(a, middle)
            block(middle+1, b)
            return
        for t in range(a, b+1):
            leaves += 1
            if is_sum_two_squares(t):
                admissible_leaves += 1
                if not trial(t):
                    failures.append(t)

    start = 1
    while start <= cutoff:
        end = min(cutoff, start+max(1, start//8))
        block(start, end)
        start = end+1
    assert not failures
    return cutoff, calls, leaves, admissible_leaves


def main():
    assert __debug__
    brute_check_two_square_predicate()
    scale, energy, cells = load_and_build()
    upper = objective(cells)
    expected = F(
        162586108254348571461102941104483865000000000000,
        598344195242200878039679215153788860362487249,
    )
    assert upper == expected
    cutoff, calls, leaves, admissible = verify_spectrum(cells)
    print("witness sha256", EXPECTED_SHA)
    print("support squared radii", EXPECTED_SQUARES)
    print("scale", scale, "energy integer", energy)
    print("upper exact", upper.numerator, upper.denominator)
    print("upper decimal", float(upper))
    print("cutoff", cutoff, "form calls", calls,
          "leaves", leaves, "admissible leaves", admissible)
    assert upper < F(271726725, 10**6)
    assert F(271726725, 10**6) < F(271726982, 10**6)
    print("VERIFIED PLANAR UPPER < 271.726725 < 271.726982")


if __name__ == "__main__":
    main()
