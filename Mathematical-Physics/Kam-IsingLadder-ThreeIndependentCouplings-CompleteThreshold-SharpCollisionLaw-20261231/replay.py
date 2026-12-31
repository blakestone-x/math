import sympy as s,itertools
a,c,b,z,l,t,x,p,U,M,w,Q=s.symbols('a c b z l t x p U M w Q')
states=list(itertools.product(range(2),repeat=2))
T=s.Matrix(4,4,lambda i,j:a**int(states[i][0]==states[j][0])*c**int(states[i][1]==states[j][1])*b**int(states[j][0]==states[j][1])*z**sum(states[j]))
D=(1-a*a)*(1-c*c); AA=a*a/(1-a*a); BB=c*c/(1-c*c)
Cp=s.Poly(T.charpoly(l).as_expr(),l)
coef=[1,U*(2-b*w),-(1+b*b)*(M+1)+b*w*M,-U*b*(w-2*b),b*b]
for i,k in enumerate(Cp.all_coeffs()):
 expected=s.sympify(coef[i]).subs({U:a*c/p,M:AA+BB,w:t+1/t})
 diff=s.cancel(k.subs(z,-t)/(p*t)**i-expected)
 num,den=s.fraction(diff)
 assert s.rem(s.Poly(num,p),s.Poly(p*p-D,p)).is_zero
P=sum(coef[i]*x**(4-i) for i in range(5))
w0=b+1/b
assert s.simplify(P.subs(w,w0)-(x*x-1)*(x*x+U*(1-b*b)*x-b*b))==0
assert s.expand(s.diff(P,w)-b*x*(-U*x*x+M*x-U))==0
critical={U:1,w:w0}
px=s.diff(P,x);pt=s.diff(P,w)*(1-b*b)
assert s.simplify((-pt/px).subs(critical).subs(x,1)+b*(M-2)/4)==0
s1t=-b*(M-2)/4
s2t=s.simplify((-pt/px).subs(critical).subs(x,b*b))
assert s.simplify(s2t-b**3*(-b**4+M*b*b-1)/(1+b*b)**2)==0
rt=s.simplify(-s.Rational(1,2)*(s1t+s2t/b**2))
assert s.simplify(rt-b*(M+2)*(1-b*b)**2/(8*(1+b*b)**2))==0
assert s.simplify(pt.subs(critical).subs(x,-1)-b*(M+2)*(1-b*b))==0
assert s.simplify(coef[1]-coef[3]-2*U*(1-b*b))==0
print('Full three-weight quartic determinant, special factorization, derivatives, and unit-circle imaginary coefficients PASS.')
