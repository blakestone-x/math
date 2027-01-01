#!/usr/bin/env python3
import sympy as s
E=s.Matrix([[0,1],[0,0]])
F=E.T
H=E*F-F*E
z,d,a,b,v,w=s.symbols('z d a b v w')
D=E-z*F
assert D**2==-z*s.eye(2)
L=s.Matrix([[a,b],[v,d]])
adj=L.adjugate()
assert s.expand(L.det())==a*d-b*v
assert L*F*adj==s.Matrix([[b*d,-b*b],[d*d,-b*d]])
A=s.diag(b,1/b)
assert A*D*A.inv()==b*b*E-z*F/b**2
def comm(A,B):
    return A*B-B*A
for j in range(8):
    assert comm(z*H,z**j*F)==-2*z**(j+1)*F
    assert comm(E,z**j*F)==z**j*H
    assert comm(z**j*H,E)==2*z**j*E
for n in range(2,13):
    for p in range(1,n//2+1):
        X=w**p*E+w**(n-p)*F
        assert X**2==w**n*s.eye(2)
        P=sum((X**j/s.factorial(j) for j in range(n+1)),s.zeros(2))
        P=P.applyfunc(lambda x:s.series(x,w,0,n+1).removeO().expand())
        assert s.series(P.det(),w,0,n+1).removeO().expand()==1
        assert s.trace(P)==2+w**n
        assert min(min(poly.as_poly(w).monoms())[0] for poly in P-s.eye(2) if poly!=0)==p
print("PASS: shear conjugation, diagonal isolation, brackets, determinant-one target jets and exact trace orders for 36 (d,p) cases.")
