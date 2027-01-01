#!/usr/bin/env python3
"""Exact operator identities at a defective reciprocal Jordan resonance."""
import sympy as sp
N=sp.Matrix([[0,1],[0,0]])
basis=[sp.Matrix(2,2,lambda a,b: int((a,b)==(i,j))) for i in range(2) for j in range(2)]
vec=lambda M:sp.Matrix(list(M))
L0=sp.Matrix.hstack(*[vec(N*E+E*N.T) for E in basis])
I=sp.eye(4)
assert L0**3==sp.zeros(4) and L0**2!=sp.zeros(4)
R=L0+L0**2/2
F0=I+L0/2+L0**2/6
assert F0.det()==1
assert L0*F0==R
print("defective zero-branch reciprocal resonance f(nilpotent) invertible: PASS")
c=2*sp.pi*sp.I
L=L0+c*I
F=L.inv()*R
assert F.rank()==R.rank() and F.rank()==2
D=vec(sp.Matrix([[0,0],[0,1]]))
Y=F*D
assert Y!=sp.zeros(4,1)
assert sp.simplify(R*D-L*Y)==sp.zeros(4,1)
for z in R.nullspace():
    assert sp.simplify(F*(D+z)-Y)==sp.zeros(4,1)
print("defective nonzero-branch reciprocal resonance with nonzero noise/kernel freedom: PASS")
# Nonresonant defective block: product eigenvalue four.
Lp=L0+sp.log(4)*I
Xp=4*(I+L0+L0**2/2)
for k in (-5,0,3):
    Lk=Lp+2*sp.pi*sp.I*k*I
    Fk=Lk.inv()*(Xp-I)
    assert sp.simplify(Fk*Lk*(Xp-I).inv()-I)==sp.zeros(4)
print("nonresonant defective finite inverse for three branches: PASS")
