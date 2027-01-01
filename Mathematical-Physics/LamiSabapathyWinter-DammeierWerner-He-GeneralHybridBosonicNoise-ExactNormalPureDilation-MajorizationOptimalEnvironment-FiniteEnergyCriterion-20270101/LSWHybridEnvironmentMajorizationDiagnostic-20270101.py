#!/usr/bin/env python3
"""Exact finite-fiber diagnostic for hybrid environment majorization."""
import sympy as sp
# Two disjoint unit-volume classical intervals, quantum basis e1,e2.
T1=sp.diag(sp.Rational(2,5),sp.Rational(1,10))
T2=sp.diag(sp.Rational(1,10),sp.Rational(2,5))
assert sp.trace(T1+T2)==1
# Stack the two fibers; direct-sum Hilbert representation of constant functions.
# Aligned eigenvalue columns cross the quantum eigenvector order at fiber two.
aligned=sp.Matrix([[sp.sqrt(sp.Rational(2,5)),0],[0,sp.sqrt(sp.Rational(1,10))],
                   [0,sp.sqrt(sp.Rational(1,10))],[sp.sqrt(sp.Rational(2,5)),0]])
unaligned=sp.Matrix([[sp.sqrt(sp.Rational(2,5)),0],[0,sp.sqrt(sp.Rational(1,10))],
                     [sp.sqrt(sp.Rational(1,10)),0],[0,sp.sqrt(sp.Rational(2,5))]])
for P in (aligned,unaligned):
 assert P[:2,:]*P[:2,:].T==T1
 assert P[2:,:]*P[2:,:].T==T2
 assert sp.trace(P*P.T)==1
assert aligned.T*aligned==sp.diag(sp.Rational(4,5),sp.Rational(1,5))
assert unaligned.T*unaligned==sp.eye(2)/2
print("joint operator density preserved by both realizations: PASS")
print("aligned spectrum (4/5,1/5) majorizes unaligned (1/2,1/2): PASS")
# Hilbert-Schmidt sqrt Lipschitz on rank-one amplitudes.
A=sp.Matrix([[1],[0]]); B=sp.Matrix([[1],[1]])
sqrtA=A*A.T
sqrtB=B*B.T/sp.sqrt(2)
norm2=lambda M:sp.simplify(sp.trace(M.T*M))
assert norm2(sqrtA-sqrtB)<=2*norm2(A-B)
print("Hilbert-Schmidt square-root Lipschitz fixture: PASS")
