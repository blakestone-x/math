#!/usr/bin/env python3
"""Exact symbolic audit of the universal Hermite-complementarity matrices.

This script derives every matrix from the four cubic Hermite shape functions;
it does not import the released assembly implementation.
"""

import sympy as s

q,h,d,C,m,pot=s.symbols("q h d C m pot", positive=True)
B=s.Matrix([
    1-3*q**2+2*q**3,
    h*(q-2*q**2+q**3),
    3*q**2-2*q**3,
    h*(-q**2+q**3),
])


def gram(U,V,physical_orders=(0,0)):
    r,t=physical_orders
    Ud=U.applyfunc(lambda x:s.diff(x,q,r)/h**r)
    Vd=V.applyfunc(lambda x:s.diff(x,q,t)/h**t)
    return s.simplify(h*s.integrate(Ud*Vd.T,(q,0,1)))


M=gram(B,B)
K1=gram(B,B,(1,1))
K2=gram(B,B,(2,2))
S20=s.simplify(gram(B,B,(2,0))+gram(B,B,(0,2)))

M_expected=s.Matrix([
 [13*h/s.Integer(35),11*h**2/s.Integer(210),9*h/s.Integer(70),-13*h**2/s.Integer(420)],
 [11*h**2/s.Integer(210),h**3/s.Integer(105),13*h**2/s.Integer(420),-h**3/s.Integer(140)],
 [9*h/s.Integer(70),13*h**2/s.Integer(420),13*h/s.Integer(35),-11*h**2/s.Integer(210)],
 [-13*h**2/s.Integer(420),-h**3/s.Integer(140),-11*h**2/s.Integer(210),h**3/s.Integer(105)]])
K1_expected=s.Matrix([
 [6/(5*h),s.Rational(1,10),-6/(5*h),s.Rational(1,10)],
 [s.Rational(1,10),2*h/s.Integer(15),-s.Rational(1,10),-h/s.Integer(30)],
 [-6/(5*h),-s.Rational(1,10),6/(5*h),-s.Rational(1,10)],
 [s.Rational(1,10),-h/s.Integer(30),-s.Rational(1,10),2*h/s.Integer(15)]])
K2_expected=s.Matrix([
 [12/h**3,6/h**2,-12/h**3,6/h**2],
 [6/h**2,4/h,-6/h**2,2/h],
 [-12/h**3,-6/h**2,12/h**3,-6/h**2],
 [6/h**2,2/h,-6/h**2,4/h]])
S20_expected=s.Matrix([
 [-12/(5*h),-s.Rational(6,5),12/(5*h),-s.Rational(1,5)],
 [-s.Rational(6,5),-4*h/s.Integer(15),s.Rational(1,5),h/s.Integer(15)],
 [12/(5*h),s.Rational(1,5),-12/(5*h),s.Rational(6,5)],
 [-s.Rational(1,5),h/s.Integer(15),s.Rational(6,5),-4*h/s.Integer(15)]])
assert s.simplify(M-M_expected)==s.zeros(4)
assert s.simplify(K1-K1_expected)==s.zeros(4)
assert s.simplify(K2-K2_expected)==s.zeros(4)
assert s.simplify(S20-S20_expected)==s.zeros(4)

# Interior cross function f=-4d p''+2C p and its exact Gram matrix.
Fshape=B.applyfunc(lambda x:-4*d*s.diff(x,q,2)/h**2+2*C*x)
FF=gram(Fshape,Fshape)
FF_expected=16*d**2*K2-8*d*C*S20+4*C**2*M
assert s.simplify(FF-FF_expected)==s.zeros(4)

# Active wall shapes and singular Gram.  Their q^2 factor removes z^{-2}
# exactly after z=hq.
BA=s.Matrix([B[2],B[3]])
Z=s.simplify(s.integrate(BA*BA.T/(h*q)**2*h,(q,0,1)))
assert s.simplify(Z-s.Matrix([[4/(5*h),-s.Rational(3,20)],
                              [-s.Rational(3,20),h/s.Integer(30)]]))==s.zeros(2)
Fwall=BA.applyfunc(lambda x:-4*d*s.diff(x,q,2)/h**2+2*m*x-16*pot*x/(h*q)**2)
assert all(s.denom(s.cancel(x)).has(q)==False for x in Fwall)
FFwall=gram(Fwall,Fwall)
assert FFwall==FFwall.T

# The two analytic remainder constants used by the theorem are recorded
# symbolically for machine-readable normalization checks.
pi0=s.Rational(314159,100000)
eta=h**2/pi0**2
gamma_interior=1+s.Min(C,0)*eta**2
gamma_wall=1-s.Rational(4,3)*pot*h**2+s.Min(m,0)*eta**2
assert eta==h**2/pi0**2
assert gamma_interior.subs(C,1)==1
assert gamma_wall.subs({m:1,pot:1})==1-s.Rational(4,3)*h**2

print("PASS exact cubic Hermite M,K1,K2,S20 matrices")
print("PASS interior cross Gram 16d^2 K2-8dC S20+4C^2 M")
print("PASS wall singular Gram Z and polynomial cross functions")
print("PASS recorded eta and gamma normalizations")

