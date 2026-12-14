"""Exact normal/sign diagnostics for the analytic outer-tip theorem.
No computations replace the proof of the entire continuous turn range.
"""
from sympy import Rational as Q, Symbol, cos, pi, simplify, sin, trigsimp

a, b, R = [Symbol(x, real=True) for x in ("a", "b", "R")]
target = R*(1-cos(a))*sin(b)+R*sin(a)*cos(b)
assert trigsimp(target-R*(sin(b)+sin(a-b))) == 0
print("exact radial-dot endpoint identity")
cases = (
    ("negative turn", pi/12, -pi/12, Q(1), Q(-1)),
    ("straight turn", pi/6, 0, Q(2), None),
    ("positive turn", pi/3, pi/6, Q(2), Q(1)),
    ("past quarter turn", 5*pi/6, 2*pi/3, Q(4), Q(1)),
)
for name, a, b, Ra, Rb in cases:
    assert simplify(a-b-pi/6) == 0 and 0 < a < pi and -pi < b < pi
    if Rb is None:
        assert b == 0
        xT = Q(1,2)
        v = yT = simplify(Ra*sin(a))
    else:
        xT = simplify(Rb*sin(b))
        yT = simplify(Ra*sin(a))
        v = simplify(yT-Rb*(1-cos(b)))
    w = simplify(xT+Ra*(1-cos(a)))
    assert xT > 0 and yT > 0 and v > 0 and w > xT
    if Rb is not None:
        dot = simplify(w*sin(b)+(v+Rb)*cos(b)-Rb)
        assert dot == simplify(Ra*(sin(b)+Q(1,2))) and dot > 0
        if b>pi/2:
            assert yT>Rb and w>Rb
        if b<0:
            assert -Rb-v < (-Rb)*cos(b)
            assert w > Rb*sin(b)
    else:
        assert v > 0
    print(name, "branch: positive tip clearance and radial-dot endpoints")
assert Q(1,6)>Q(1,8)
print("direct nested-quarter control: pi/6 > pi/8")
