"""Exact local checks for rotating.tex, Python 3 standard library.

The curvature computation uses arbitrary independent block-metric jets at
a point. Kerr tests are separate finite rational substitutions. Neither
test determines a quantitative spin bound or verifies the global matching.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement as pairs, product

indices = range(4)  # t,r,theta,phi
sgn = (-1, 1, 1, 1)
normal = 1
slots = [(i, j) for i, j in pairs(indices, 2) if (i == normal) == (j == normal)]


def einstein(first=(), second=()):
    """Evaluate G in a linear adapted frame with metric diag(-1,1,1,1).

    All supplied jets are half the corresponding coordinate derivatives,
    with unit coefficient. Repetition adds another copy. Derivatives of
    metric components mixing the radial and tangential directions vanish.
    """
    def g1(i, j, k):
        return first.count((min(i, j), max(i, j), k))

    def g2(i, j, k, l):
        return second.count((min(i, j), max(i, j), min(k, l), max(k, l)))

    gamma = {(a, b, c): sgn[a]*(g1(a, c, b)+g1(a, b, c)-g1(b, c, a))
             for a, b, c in product(indices, repeat=3)}

    def dgamma(a, b, c, d):
        return sgn[a]*(g2(a, c, b, d)+g2(a, b, c, d)-g2(b, c, a, d)
                       -2*sum(g1(a, k, d)*gamma[k, b, c] for k in indices))

    ric = {(b, c): sum(dgamma(a, b, c, a)-dgamma(a, b, a, c)
                       +sum(gamma[a, a, d]*gamma[d, b, c]
                            -gamma[a, c, d]*gamma[d, b, a] for d in indices)
                       for a in indices) for b, c in product(indices, repeat=2)}
    scalar = sum(sgn[i]*ric[i, i] for i in indices)
    return {(b, c): value-(F(sgn[b]*scalar, 2) if b == c else 0)
            for (b, c), value in ric.items()}


def jets():
    # G is linear in second derivatives and quadratic in first derivatives.
    # Hence varying one first derivative alongside every basis vector
    # checks all its mixed coefficients by polarization.
    z = einstein()
    radial = (1, 1, 1)
    assert einstein(second=((1, 1, 1, 1),)) == z
    assert all(einstein(first=(radial,))[1, k] == 0 for k in indices)
    for i, j in slots:
        normal_normal = einstein(second=((i, j, 1, 1),))
        assert all(normal_normal[1, k] == 0 for k in indices)
        for d in indices:
            basis = (i, j, d)
            alone = einstein(first=(basis,))
            mixed = einstein(first=(basis, radial))
            assert all(mixed[1, k] == alone[1, k] for k in indices)
    # Positive controls: the tangential equations do use these inputs.
    assert einstein(second=((0, 0, 1, 1),))[2, 2] != 0
    assert einstein(first=(radial, (0, 0, 1)))[2, 2] != einstein(first=((0, 0, 1),))[2, 2]
    print("Block curvature: no radial second derivative of g_rr in G.")
    print("Normal constraints: all 7 radial second jets and 28 mixed first-jet tests passed.")


def kerr():
    # Prescribe sqrt(Delta) rationally, then solve for mass. The coordinate
    # vector used below is sqrt(Sigma) times the normalized null vector.
    directions = [(F(0), F(1)), (F(4, 5), F(3, 5)), (F(-3, 5), F(-4, 5))]
    count = 0
    for r, a, root, sine, (v2, v3) in product(
        [F(5, 2), F(3), F(4)], [F(0), F(1, 7), F(-1, 3)],
        [F(1, 4), F(1), F(7, 5)], [F(1), F(3, 5), F(5, 13)], directions):
        mass = (r*r+a*a-root*root)/(2*r)
        sigma = r*r+a*a*(1-sine*sine)
        sine2 = sine*sine
        time = (r*r+a*a)/root+v3*a*sine
        phi = a/root+v3/sine
        b = 2*mass*r/sigma
        bprime = 2*mass*(sigma-2*r*r)/(sigma*sigma)
        contraction = (-time*time+b*(time-a*sine2*phi)**2+sigma*v2*v2
                       +(r*r+a*a)*sine2*phi*phi)
        assert contraction == 0
        metric_prime = bprime*(time-a*sine2*phi)**2+2*r*(v2*v2+sine2*phi*phi)
        got = root**2*metric_prime/2
        expected = -(r-mass)*sigma+2*r*root**2+2*a*r*sine*root*v3
        assert got == expected
        count += 1
    print(f"Kerr radial Hessian: {count} exact rational null-vector cases passed.")


if __name__ == "__main__":
    jets()
    kerr()
