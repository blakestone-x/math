import sympy as S
x,e,y,s,z=S.symbols('x e y s z', positive=True)
k=(x-e*y)/(x*x-e*e*s)
beta=e/y-e*e*(1-s)*k
gamma_scaled=-e*(2-s)+e*e*(1-s)*(x*y-e*s)/(x*x-e*e*s)
alpha0=x+e*y*(1-s)/s-e*e*(1-s)*k
det=alpha0*beta-gamma_scaled**2/s
factor=e*(x-e*y)*(s*(x*x-e*e+3*e*x*y)-3*e*x*y)/(s*y*(x*x-e*e*s))
assert S.cancel(det-factor)==0
phi=S.symbols('phi', positive=True)
first_at_y2=x-e*y*(2-y*y)/(y*y)-e*e*(1-y*y)/(z*y*y)
assert S.cancel((first_at_y2*z*y*y).subs(x,phi-y*e)-(z*y*(y*phi-2*e)-e*e*(1-y*y)))==0
assert S.factor((s*(x*x-e*e+3*e*x*y)-3*e*x*y).subs(s,y*y)-y*(y*(x*x-e*e)-3*e*x*(1-y*y)))==0
print('PASS: determinant factorization, first inequality, second worst-boundary identity')

