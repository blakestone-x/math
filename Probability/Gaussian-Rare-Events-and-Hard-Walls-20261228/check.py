"""Exact checks for Gaussian-walls.tex using the Python standard library.

These verify finite algebraic reductions. All transcendental inequalities
and probability limits still require mathematical arguments.
"""
from fractions import Fraction as F
from itertools import product


def matvec(matrix, vector):
    return [sum(a*b for a, b in zip(row, vector)) for row in matrix]


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def check_example():
    # Represent each normal by coefficients in the basis (v1,v2,e).
    gram = [[1, F(-1, 4), 0], [F(-1, 4), 1, 0], [0, 0, 1]]
    rows = [[1, 0, 0], [0, 1, 0], [F(4, 5), F(4, 5), F(1, 5)]]
    C = [[dot(row, matvec(gram, col)) for col in rows] for row in rows]
    assert C == [[1, F(-1, 4), F(3, 5)],
                 [F(-1, 4), 1, F(3, 5)], [F(3, 5), F(3, 5), 1]]
    b = [F(4, 3), F(4, 3), 0]
    assert dot(b, matvec(gram, b)) == F(8, 3)
    assert matvec(rows, matvec(gram, b)) == [1, 1, F(8, 5)]
    x = [4, 4, -5]
    assert dot(x, matvec(C, x)) == 1 < F(sum(x)**2, 3) == 3
    # Exact minimizer of the energy over the probability simplex:
    # the directional derivatives at x0 towards its vertices are >=0.
    x0 = [F(1, 2), F(1, 2), 0]
    y0 = matvec(C, x0)
    assert min(y0) == dot(x0, y0) == F(3, 8) > F(1, 3)
    # The forms at signed and nonnegative directions really differ.
    print("Example: minimum simplex energy 3/8 > 1/3, signed witness 1 < 3")
    return C


def check_pressure(C):
    n = 0
    # Use algebraically independent positive w, q, psi values. These
    # tests concern the identity even without the scalar normal laws.
    for i, j, k in product(range(1, 8), repeat=3):
        w = [F(i, 4), F(j, 3), F(k, 5)]
        q = [F(3, j), F(2, k), F(5, i)]
        u = [F(k, i), F(i, j), F(j, k)]
        v = [F(1, 5)+F(i, k), F(1, 4)+F(k, j), F(2, 7)+F(j, i)]
        ell = [1/t-a for a, t in zip(q, v)]
        # b and s represented by coefficients in the normal basis.
        b = [F(i-j, 7), F(i-k, 3), F(k-j, 4)]
        h = [t-a for t, a in zip(v, matvec(C, b))]
        d1 = sum(a*(t-x-y) for a, t, x, y in zip(w, u, h, matvec(C, w)))
        d2 = sum(a*t+(t-r)*(p-a)-p*z
                 for p, a, z, t, r in zip(w, q, u, v, ell))
        assert d1+d2 == dot(w, matvec(C, b))-dot(w, matvec(C, w)) \
            -sum(r*(p-a) for p, a, r in zip(w, q, ell))
        # Derivative -R' on the path of exponentially decreasing q,b.
        deriv = dot(w, [a+t for a, t in zip(ell, matvec(C, b))])
        deriv -= dot(b, matvec(C, b))+dot(q, ell)
        diff = [x-y for x, y in zip(w, b)]
        assert -deriv == dot(diff, matvec(C, diff))+d1+d2
        n += 1
    print("Algebraic deficit and flow identities:", n)


def check_moments():
    n = 0
    for z, w in product(range(-10, 11), range(1, 50)):
        z, w = F(z, 7), F(w, 23)
        m = z+w
        v = 1-w*m
        if min(m, v) <= 0:
            continue
        # Recurrence by integration by parts of x^k exp(zx-x^2/2).
        T = [F(1), m]
        for j in range(2, 5):
            T.append(z*T[j-1]+(j-1)*T[j-2])
        assert T[2] == m*m+v
        A = [1, z, -1]
        assert dot(A, T[:3]) == 0 and dot(A, T[1:4]) == -m
        assert sum(a*b*T[i+j] for i, a in enumerate(A)
                   for j, b in enumerate(A)) == 1+T[2]
        fp = 1-1/(w*m)
        d2 = 1+fp*(1+1/m**2)
        assert d2*w*m*m**2 == m**2-v*(1+2*m**2)
        if v*(1+v+m**2) > m**2:
            assert d2 < 0
        n += 1
    print("Truncated moment recurrences and curvature reductions:", n)


def check_exponents():
    # The smallest positive exponents in the proof, in units eps*u^2.
    k = F(1, 10_000)
    a = F(1, 100)
    assert (F(1, 16)-F(1, 40))**2/2 - k > a/20 > k
    assert (1+F(1, 40))**2/2 - (1+F(1, 100))**2/2 > a
    assert F(3, 4)**2/2 - k > 20*a
    assert 20*a-2*k > 18*a
    assert 18*a-4*a-k > 0
    assert 200-8*a-k-F(1, 25) > 100*a
    for j in range(1, 1001):
        e = F(j, 1_000_000)
        assert (1-3*e)**2/(2-1000*e) >= F(1, 2)+200*e
        assert (1+e/100)**2/2+k*e < F(1, 2)+e/25
        assert ((1+e/40)**2-(1+e/100)**2)/2 > a*e
        assert 1+e/100-(1-e)+e/8 <= 2*e
        assert 1-e/100-(1-e)-e/8 >= F(3, 4)*e
    print("Exponent margins: 1000 rational gap parameters and fixed inequalities")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    check_pressure(check_example())
    check_moments()
    check_exponents()
    print("PASS finite rational checks only")
