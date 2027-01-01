# Exact algebraic diagnostic for the inverse-square determinant.
# This checks coefficient identities; it is not a substitute for the analytic proof.
import sympy as s
I=s.I
nu,r=s.symbols("nu r", positive=True, real=True)
a=s.Rational(1,2)-I*nu
ab=s.conjugate(a)
X,Y,u=s.symbols("X Y u")
F=s.expand((a*r**-1*X+ab*r*Y)*(X+Y)+(a*X+ab*Y)*(r**-1*X+r*Y))
P=s.factor(F.subs(Y,u*X)/(r**-1*X**2))
assert s.simplify(P-(2*a+(r**2+1)*u+2*ab*r**2*u**2))==0
print("PASS exact leading quadratic")
cm=1/(4*(1-I*nu)); cp=s.conjugate(cm)
x,y=s.symbols("x y", real=True); U=x+I*y
L=cm+cp*U
M=(a+2)*cm+(ab+2)*cp*U
Z=s.expand(M*(1+s.conjugate(U))-(a+ab*U)*s.conjugate(L))
T=(a+2)*cm-a*cp
assert s.simplify(Z-(T+s.conjugate(T)*(x*x+y*y)+2*cp*U+2*cm*s.conjugate(U)))==0
assert s.simplify(s.im(Z)-(1-x*x-y*y)*3*nu/(4*(1+nu**2)))==0
print("PASS exact next-term imaginary coefficient for arbitrary phase")
# Critical relation r-r^{-1}=4nu.
ncrit=(r-r**-1)/4
acrit=a.subs(nu,ncrit)
dcrit=(r+r**-1)/4
Ucrit=-acrit/(r*dcrit)
assert s.simplify(Ucrit*s.conjugate(Ucrit)-r**-2)==0
leading=s.re((acrit+s.conjugate(acrit)*Ucrit)*(1+s.conjugate(Ucrit)))
assert s.simplify(leading)==0
coeff= -(1-r**-2)*3*ncrit/(4*(1+ncrit**2))
assert s.simplify(coeff+3*ncrit**2/(r*(1+ncrit**2)))==0
print("PASS critical double-root and strictly negative splitting coefficient")
print("PASS all symbolic identities (exact; no floating point)")
