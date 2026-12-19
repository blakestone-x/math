"""Exact algebraic diagnostics for closure.md and joint-sharp.md.

Requires sympy. The analytic comparison and limiting steps are in the proofs.
"""
import sympy as sy


def check_cost():
    t = sy.Symbol('t', real=True)
    b = sy.Rational(1, 2) - t
    c = sy.Rational(1, 2) - t/2
    quarter, half = sy.Rational(1, 4), sy.Rational(1, 2)
    outer = sy.integrate(4*b, (t, 0, half))
    inner = sy.integrate(2*c + b, (t, 0, quarter)) + sy.integrate(4*b, (t, quarter, half))
    cost = (2*outer + 4*inner)/2
    assert cost == sy.Rational(11, 8)
    assert cost/4 == sy.Rational(11, 32)
    print('pi^2 times pole coefficients', cost, cost/4)


def check_localizer():
    z, p, q = sy.symbols('z p q', nonzero=True)
    # p on the unit circle, q in (0,1). Verify the single-order factors.
    conjugate_phi = (1-q)/(1-q*p/z)
    blaschke = (z-q*p)/(1-q*z/p)
    analytic = z*(1-q)/(1-q*z/p)
    assert sy.cancel(conjugate_phi*blaschke-analytic) == 0
    # The correction of the derivative at infinity uses a real zero.
    scalar = (z-q)/(1-q*z)
    assert scalar.subs(z,1) == 1
    assert sy.cancel(sy.diff(scalar,z).subs(z,1)-(1+q)/(1-q)) == 0
    print('Analytic localizer and angular derivative formulas passed')


def check_sequential():
    # In the ideal main-window limit take b=-d, M_A=M_B=1/2.
    d, b, u, w, r = sy.symbols('d b u w r')
    m_a = sy.Rational(1,2)
    m_b = sy.Rational(1,2) - d - b
    residual = sy.Matrix([m_a-u+r, m_b-w-r,
                          d*u+(d-b)*r, b*w/2-(d-b)*r])
    zero = {u:sy.Rational(1,3), w:sy.Rational(2,3), r:-sy.Rational(1,6), b:-d}
    assert residual.subs(zero).applyfunc(sy.simplify) == sy.zeros(4,1)
    determinant = sy.factor(residual.jacobian([u,w,r,b]).subs(zero).det())
    assert determinant.subs(d,1) != 0
    assert sy.expand(residual[2]+2*residual[3]+d*residual[0]+b*residual[1]
                     -d*m_a-b*m_b) == 0
    print('Sequential limiting return Jacobian determinant', determinant)


def check_joint():
    u, w, q, b, s = sy.symbols('u w q b s')
    d, r, F = sy.symbols('d r F', nonzero=True)
    an, bn = -d*(1+r)/F, -d*(1-r)/F
    zn, zm, za = -d/an, -b/bn, (d-b)/(bn-an)

    def moment(p, offset, k):
        x, y = s*p-offset, s*(p+1)-offset
        return (y**(k+1)-x**(k+1))/(k+1)

    windows = [(0,0), (d,d), (-d,b)]
    j0, ja, jb = [moment(*pair,1) for pair in windows]
    entropy = sum(moment(*pair,2) for pair in windows)
    j = j0+ja+jb
    last = entropy-sy.Rational(2,3)*j
    reference = {u:1+r,w:1-r,q:r,b:-d,s:1}
    residual = sy.Matrix([u-q-2*ja,w+q-2*jb,u*zn-q*za,w*zm+q*za,last])
    assert residual.subs(reference).applyfunc(sy.factor) == sy.zeros(5,1)
    compatibility = d*ja+b*jb
    test = an*residual[2]+bn*residual[3]+d*residual[0]+b*residual[1]+2*compatibility
    assert sy.cancel(test) == 0
    reduced = sy.Matrix([compatibility,last]).jacobian([s,b])
    expected = sy.Matrix([[2*d*d,d+sy.Rational(1,2)], [1,-sy.Rational(1,3)]])
    assert reduced.subs(reference).applyfunc(sy.factor) == expected.applyfunc(sy.factor)
    assert reduced.subs(reference).det().subs(d,1) == -sy.Rational(13,6)
    assert sy.cancel((zn-za).subs(reference)+F/((1+r)*r)) == 0
    gain = j-entropy
    assert sy.simplify(gain.subs(reference)) == sy.Rational(1,2)
    for coordinate in [s,b]:
        assert sy.simplify(sy.diff(gain,coordinate).subs(reference)) == 0
    print('Joint reduced determinant at d=1', -sy.Rational(13,6))
    print('Gain is stationary in both offset and dilation')


if __name__ == '__main__':
    check_cost()
    check_localizer()
    check_sequential()
    check_joint()
