# Independent exact WWY unequal-diagonal coefficient replay (SymPy)
import sympy as s
t,y=s.symbols('t y')
N=3*t*(2*t+1);P=(t+2)*(2*t*t+2*t-1);H=N+P
C=(1+t+t*t)/3;hc=t*(t+1)/2
B0=N*N*C+P*P*t;B1=2*N*P
U=s.Poly(H**5*(N*hc+P*t**3)-B0**3-3*B0*B1**2*C,t)
V=s.Poly(-3*B0**2*B1-B1**3*C,t)
R,rem=s.div(U**2-V**2*s.Poly(C,t),s.Poly((1-t)**3,t))
assert rem.is_zero
assert (U.degree(),R.degree())==(20,37)
for poly in [U,R]:
    p1=s.Poly(poly.as_expr().subs(t,1+y),y)
    z=s.Rational(9,25)
    p2=s.Poly(sum(co*(z+y)**i*(1+y)**(poly.degree()-i)
                  for (i,),co in poly.terms()),y)
    for p in [p1,p2]:
        assert all(c>0 for c in p.all_coeffs())
        print('min',min(p.all_coeffs()),'count',len(p.all_coeffs()))
h=(2*t*t+2*t-1)/3;k=(2+2*t-t*t)/(3*t)
assert s.factor((1+3*h*h)/4-hc-(t-1)*(t+2)*(2*t*t+2*t-1)/6)==0
assert s.factor((t**3+3*t*k*k)/4-hc-(t-1)*(2*t+1)*(t*t-2*t-2)/(6*t))==0
assert s.factor(h*h-C-(t-1)*(t+2)*(2*t+1)**2/9)==0
print('PASS')
