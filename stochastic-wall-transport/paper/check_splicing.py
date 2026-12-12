"""Exact symbolic checks for the elementary barriers in Splicing.tex."""
import sympy as sp
r,k = sp.symbols('r k',positive=True)
f = 2*k*r**2*sp.exp(-k*r)*(1-r)**2
cost = sp.expand((sp.diff(f,r,2)**2/k**2 + 2*sp.diff(f,r)**2+k**2*f**2)/8)
poly = sp.Poly(sp.expand(cost*sp.exp(2*k*r)),r)
full = sum(a*sp.factorial(n)/(2*k)**(n+1) for (n,),a in poly.terms())
assert sp.expand(full - (1/k-6/k**2+24/k**3-54/k**4+54/k**5))==0
assert sp.simplify(sp.integrate(cost.subs(k,1),(r,0,1))-(19-139*sp.exp(-2)))==0
assert sp.simplify(sp.integrate(((1+r**2)/(1-r)**4-1)/r,(r,0,sp.Rational(1,2)))-sp.log(2)-sp.Rational(17,3))==0
print('Barrier integrals verified')
