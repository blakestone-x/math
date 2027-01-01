import sympy as s
A,F,I,T,t=s.symbols('alpha a_f a_i T t', positive=True)
B=4*F*A
G=2*A*(F+I+4*F*I*T)/(T*(1+2*I*T))
q=A+B*t-G*t*t
K=A*G+B*B/4
qT=s.factor(q.subs(t,T))
assert s.simplify(qT-A*(1+2*F*T)/(1+2*I*T))==0
assert s.simplify(s.diff(q,t).subs(t,T)+4*I*qT)==0
assert s.simplify(2*q*s.diff(q,t,2)-s.diff(q,t)**2+4*K)==0
cosh_squared=(K+4*F*I*A*qT)**2/(G**2*A*qT)
assert s.simplify(cosh_squared-(1+2*F*T)*(1+2*I*T))==0
z=s.symbols('z', positive=True)
eta=2/s.pi*(1-z*z)
M=s.integrate(2*s.pi*z**3*eta,(z,0,1))
J=s.integrate(2*s.pi*z*eta**2,(z,0,1))
assert M==s.Rational(1,3) and J==4/(3*s.pi)
k1,k2,h,L=s.symbols('k1 k2 h L',positive=True)
k=k1+k2; alpha=8*h/(k*L)
KL=M*alpha*k*L/8
BQ=J*k*L/alpha
assert s.simplify(KL-h/3)==0
assert s.simplify((h-KL)**2/(2*BQ)-4*s.pi*h**3/(3*k*k*L*L))==0
assert s.simplify((4*s.pi/3)*(k1**3/k**3/k1**2+k2**3/k**3/k2**2)-4*s.pi/(3*k*k))==0
p=s.symbols('p',positive=True)
I2=s.integrate((1-z**p)**2*z,(z,0,1))
assert s.simplify(I2-p**2/(2*(p+1)*(p+2)))==0
print('PASS symbolic Robin endpoint, curvature, cosh invariant; Epanechnikov moments; hard entropy constant and two-layer allocation; slow polar integral')
