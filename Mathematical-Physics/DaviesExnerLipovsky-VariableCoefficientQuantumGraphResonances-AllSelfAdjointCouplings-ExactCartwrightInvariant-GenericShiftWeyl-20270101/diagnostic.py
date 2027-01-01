#!/usr/bin/env python3
"""Exact finite determinant and generic-coupling algebra checks."""
import sympy as s
R=s.Rational
I=s.I
y,t=s.symbols('y t',real=True)
C,S,Cp,Sp=s.symbols('C S Cp Sp', real=True, nonzero=True)
# One compact interval, two free leads; arbitrary complex, nonlocal endpoint coupling.
U=s.Matrix([[R(1,2),I/s.sqrt(2)],[R(1,2),-I/s.sqrt(2)],
            [R(1,2),0],[R(1,2),0]])
assert s.simplify(U.H*U)==s.eye(2)
Ui=U[:2,:]; Ul=U[2:,:]
b=s.symbols('b',real=True)
Lam=s.Matrix([[0,I*b],[-I*b,2]])
assert Lam.H==Lam
row0=Ui[0,:]; row1=Ui[1,:]
# Unknown h,u1,u2; endpoint row then projected flux rows.
Fmat=s.zeros(3)
Fmat[0,0]=S; Fmat[0,1:]=C*row0-row1
Fmat[1:,0]=row0.H-Sp*row1.H
Fmat[1:,1:]=-Cp*row1.H*row0+y*Ul.H*Ul-Lam
DtN=s.Matrix([[-C/S,1/S],[1/S,-Sp/S]])
M=Ui.H*DtN*Ui+y*Ul.H*Ul-Lam
assert s.cancel((Fmat.det()-S*M.det()).subs(Cp,(C*Sp-1)/S))==0
print("General complex global-coupling matching determinant: exact")
H=s.simplify(Ul.H*Ul-Ui.H*Ui)
assert H==s.diag(0,-1)
v0,v1=s.symbols('v0 v1',real=True)
A=s.simplify((Ui.H*s.diag(v0+t,v1+t)*Ui)/2)
schur=s.expand(A[0,0]+Lam[0,1]*(-1)*Lam[1,0])
assert s.expand(schur-((v0+v1)/8+t/4-b*b))==0
print("Balanced compressed Schur correction: constant-shift slope 1/4 exact")
# Two-arm Kirchhoff star leaf elimination, formal Dirichlet transfer data.
C2,S2,Sp2=s.symbols('C2 S2 Sp2',real=True,nonzero=True)
Mc=s.Matrix([[2*y-C/S-C2/S2,1/S,1/S2],[1/S,-Sp/S,0],[1/S2,0,-Sp2/S2]])
dN=(C*Sp-1)/(S*Sp)
dN2=(C2*Sp2-1)/(S2*Sp2)
assert s.cancel(Mc.det()-Sp*Sp2/(S*S2)*(2*y-dN-dN2))==0
print("Balanced star terminal elimination: exact")
