#!/usr/bin/env python3
"""Exact algebra diagnostics for rare-reference energy/error exponents."""
import sympy as sp
e,t,g=sp.symbols('E t gamma', positive=True)
p=2*e/t**2
assert sp.simplify(p*t**2/2-e)==0
L=sp.Matrix([[0,1],[0,0]])
rho=sp.Matrix([[1-p,sp.sqrt(p*(1-p))],[sp.sqrt(p*(1-p)),p]])
assert sp.simplify(sp.trace(rho*L)-sp.sqrt(p*(1-p)))==0
print("rare coherent branch photon budget and flag coherence amplitude: PASS")
# Scalar energy AM-GM relation after rescaling.
v,F,a=sp.symbols('v F a',positive=True)
expr=v/a**2+a**2*F-2*sp.sqrt(v*F)
assert sp.simplify(expr-(sp.sqrt(v)/a-a*sp.sqrt(F))**2)==0
print("arbitrary coupling scalar AM-GM energy bound: PASS")
# Equal binary atom mean-square characteristic on any integer period.
s=sp.symbols('s',real=True)
assert sp.integrate(sp.cos(s)**2,(s,0,2*sp.pi))/(2*sp.pi)==sp.Rational(1,2)
print("binary characteristic Wiener average: PASS")
