"""Exact redundant algebra checks on the two possible endpoint collapses.
Python 3 + SymPy. The compactness and embedding proofs do not use samples.
"""
import sympy as s
P, Q, D = s.symbols("P Q D", real=True)
n = s.Matrix([1,0])
m = s.Matrix([s.Rational(1,2), -s.sqrt(3)/2])
Z = n + m
bj, bk = n-P*Z, m-Q*Z
def check(p):
    assert s.expand(p) == 0, s.expand(p)
check(Z.dot(Z)-3)
for R, b in ((P,bj), (Q,bk)):
    check(b.dot(b) - 1 + 3*(1-R)*R)
    check(R*Z.dot(Z)/2 + b.dot(Z) - 3*(1-R)/2)
    check((Z-R*Z-b).dot(Z-R*Z-b)-1)
check(2*bj.dot(bk) - 1 + 3*((1-P)+(1-Q)-2*(1-P)*(1-Q)))
check(s.Matrix.hstack(bj,bk).det().subs({P:1,Q:1})-s.sqrt(3)/2)
print("D=3: simultaneous inner/outer vertex and ordered Gram identities")
J = s.Matrix([[0,-1],[1,0]])
rot = (s.eye(2)+s.sqrt(3)*J)/2
z = n
for j in range(6):
    t = rot*z
    e = (z+t)/s.sqrt(3)
    X = s.sqrt(3)*e
    Y = D*e/s.sqrt(3)
    Yprev = rot.T*Y
    for b in (-z,-t):
        check(X.dot(X)/2 + b.dot(X))
        check(b.dot(Y) + D/2)
    for p in Y-D*e/s.sqrt(3): check(p)
    for p in (X-Y) - (3-D)*e/s.sqrt(3): check(p)
    for p in (Y-Yprev) - D*J*z/s.sqrt(3): check(p)
    for p in (t-z)-J*e: check(p)
    check(s.Matrix.hstack(X-z,X-t).det()+s.sqrt(3)/2)
    check(s.Matrix.hstack(z,t).det()-s.sqrt(3)/2)
    z = t.applyfunc(s.expand)
print("D=0,3: six reference pairs, chord factors and signs")
