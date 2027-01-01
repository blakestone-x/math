import sympy as s
z=s.symbols("z", real=True)
v=s.exp(z)*(1-s.Rational(3,5)*z+s.Rational(2,15)*z*z)
D=[s.diff(v,z,k) for k in range(4)]
C=s.integrate(sum(s.binomial(3,k)*D[k]**2 for k in range(4)),(z,-s.oo,0))
assert C==s.Rational(28,15)
assert s.diff(v,z,3).subs(z,0)==0
assert (-s.diff(v,z,4)+3*s.diff(v,z,2)).subs(z,0)==0
beta=s.symbols("beta", real=True)
# b(y)=2+cos(2pi*y); positive frequency coefficients at k=1,2.
norm=2*(2*s.pi)**5*(1-beta/2)**2+2*(4*s.pi)**5*s.Rational(1,8)**2
opt=s.solve(s.diff(norm,beta),beta)[0]
print("unit-frequency half-space energy:",C)
print("optimal beta for b=2+cos(2pi*y):",opt)
print("K1:",s.simplify(C*(2*s.pi)**5/2))
print("K2:",s.simplify(C*norm.subs(beta,opt)))
