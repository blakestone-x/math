"""Exact, finite examples for the joint baseline and clustered projection.

Uses sympy. These diagnostics test the algebra, not asymptotic estimates.
"""
import itertools
import sympy as s


def assert_zero(matrix):
    for item in matrix:
        assert s.cancel(item) == 0


def baseline():
    # Test all minors, including nonsymmetric submatrices.
    variables = s.symbols('k0:6', real=True)
    K = s.zeros(4)
    for x, (i,j) in zip(variables,itertools.combinations(range(4),2)):
        v = s.eye(4)[:,i] - s.eye(4)[:,j]
        K += x*v*v.T/2
    M = s.eye(4)+s.I*K
    count = 0
    for r in range(1,5):
        for rows in itertools.combinations(range(4),r):
            for cols in itertools.combinations(range(4),r):
                poly = s.Poly(M.extract(rows,cols).det(method='berkowitz'),*variables)
                for monomial in poly.monoms():
                    assert max(monomial) <= 1 and sum(monomial) <= min(r,3)
                count += 1
    assert count == 69
    print('All 69 nonempty minors are separately affine.')

    # A deliberately repeated real denominator. The simultaneous
    # singularities of all six reactances make real cancellation relevant.
    x = s.symbols('x',real=True)
    vals = [2, 3, -1, 5, 4, -2]
    M = M.subs({k:v/x**2 for k,v in zip(variables,vals)})
    D = s.cancel(x**12*M.det(method='berkowitz'))
    assert s.Poly(D,x).degree() == 12
    assert s.Poly(D,x).nth(6) != 0 and all(s.Poly(D,x).nth(i)==0 for i in range(6))
    S = 2*M.inv()-s.eye(4)
    for value in S:
        assert s.cancel(value*D).as_numer_denom()[1].is_number
        assert s.cancel(value).as_numer_denom()[1].subs(x,0) != 0
    assert_zero(S-S.T)
    # The three nonzero real eigenvalues of x^2 K give three quadratic
    # factors x^2 + i*lambda, each with one upper and one lower root.
    assert s.cancel(D.conjugate()/D-(2*s.eye(4)-M).det(method='berkowitz')/M.det(method='berkowitz'))==0
    print('Simultaneous singularities: denominator degree 12, removable real order 6, corrected determinant degree 12.')


def clustered():
    z, t = s.symbols('z t')
    P = s.Matrix([[1,1],[1,1]])/2
    R = s.eye(2)+(z-1)*P
    G = (1-t/z)/(1-t*z)
    U = (R*s.diag(G,1)*R.T).applyfunc(s.cancel)
    q = s.Rational(1,2)
    phi = (1-q)**2/(1-q*z)**2
    B = (z-q)**2/(1-q*z)**2
    star = lambda matrix: matrix.T.subs(z,1/z).applyfunc(s.cancel)
    assert_zero(star(U)*U-s.eye(2))
    assert_zero(U-U.T)
    # Exactly one negative Laurent coefficient in U/phi when |t|<1.
    residue = (U*(z/phi)).applyfunc(lambda value: s.cancel(value).subs(z,0))
    K = (residue*phi/z).applyfunc(s.cancel)
    A = (U-K).applyfunc(s.cancel)
    assert not all(s.cancel(x)==0 for x in U*K-K*U)
    # Uncancelled reflected localizer genuinely contributes a pole.
    assert any(s.cancel(x).as_numer_denom()[1].subs(z,q)==0 for x in star(K))
    F = (B*(A+A*star(K)*A)).applyfunc(s.cancel)
    for M in [A,(B*star(K)).applyfunc(s.cancel),F]:
        assert_zero(M-M.T)
        for value in M:
            factors=s.factor_list(s.cancel(value).as_numer_denom()[1],z)[1]
            for f,m in factors:
                assert s.degree(f,z)==1
                root=s.cancel(-f.subs(z,0)/s.diff(f,z))
                assert root in [2,1/t]
    defect = star(F)*F-s.eye(2)
    order_two = s.zeros(2)
    for i,j in itertools.product(range(2),repeat=2):
        n,d = s.cancel(defect[i,j]).as_numer_denom()
        assert d.subs(t,0) != 0
        assert n.subs(t,0)==0 and s.diff(n,t).subs(t,0)==0
        order_two[i,j]=s.cancel((s.diff(n,t,2)/2/d).subs(t,0))
    assert any(x!=0 for x in order_two)
    print('Noncommuting example: reflected localizer poles canceled, tangent defect exactly second order.')
    # For t=0, the input determinant is z^2, and the correction B multiplies
    # both channels, adding exactly four to the winding. The final H^3
    # Newton projection preserves this integer for sufficiently small t.
    assert s.cancel(F.subs(t,0).det()-B**2*z**2)==0
    print('Reference determinant z^2 B^2 has winding 6.')


if __name__ == '__main__':
    baseline()
    clustered()
