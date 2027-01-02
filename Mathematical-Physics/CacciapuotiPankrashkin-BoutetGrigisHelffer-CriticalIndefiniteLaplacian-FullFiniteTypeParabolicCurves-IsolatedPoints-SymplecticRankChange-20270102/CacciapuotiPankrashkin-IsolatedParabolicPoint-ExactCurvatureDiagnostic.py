#!/usr/bin/env python3
"""Exact symbolic check of the explicit isolated-parabolic perturbation.
Diagnostic only; the proof establishes convexity, smoothness, asymptotic
shape operator and the general spectral theorem analytically.
Requires SymPy.
"""
import sympy as S
h,Y,Z,e=S.symbols('h Y Z e', real=True)
y,z,q=S.symbols('y z q', real=True)
x=S.sqrt(1-y*y-z**4-e*y*y*z*z)
V=S.Matrix([[S.diff(x,y),S.diff(x,z)],[1,0],[0,1]])
H=S.Matrix([[2,0,0],[0,2+2*e*z*z,4*e*y*z],
            [0,4*e*y*z,12*z*z+2*e*y*y]])
assert S.expand(H[1:,1:].det()-
 (24*z*z*(1+e*z*z)+4*e*y*y*(1-3*e*z*z)))==0
grad=S.Matrix([2*x,2*y*(1+e*z*z),4*z**3+2*e*y*y*z])
norm=S.sqrt((grad.T*grad)[0])
G=V.T*V
II=V.T*H*V/norm
def ser(f):
    return S.series(f.subs({y:h*Y,z:h*Z}),h,0,4).removeO().expand()
G0=G.applyfunc(ser)
II0=II.applyfunc(ser)
det=S.series((II0-q*h*h*G0).det(),h,0,4).removeO().expand()
assert S.expand(det.coeff(h,2)-(e*Y**2+6*Z**2-q))==0
assert II0.subs(h,0)==S.diag(1,0)
print("PASS: Hessian block determinant; k1(0)=1; k0(hY,hZ)=h²(eY²+6Z²)+O(h⁴).")
