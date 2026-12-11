from fractions import Fraction as F
import sympy as s
x=s.symbols('x');q=2-x;p=x**3-8*x*x+21*x-16
assert s.expand(x*x-4*q*q+q**4)==s.expand(x*p)
assert s.discriminant(p,x)==-116
assert p.subs(x,F(130437923044013,10**14))<0
assert p.subs(x,F(130437923044015,10**14))>0
assert s.expand(q*q/4+1-x*x/4-q)==0
assert p.subs(x,1)<0 and p.subs(x,s.Rational(4,3))>0
print('PASS: polynomial identity, unique real root, exact rational bracket, equality obstruction')
print('130437923044013/10^14 < rho < 130437923044015/10^14')
