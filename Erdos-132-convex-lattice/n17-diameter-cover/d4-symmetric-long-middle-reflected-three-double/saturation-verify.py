import sympy as s
t,C,w,z=s.symbols('t C w z')
h=C-w;rho=h*h+s.Rational(1,4);eta=s.Rational(1,2)-t
for br in ('radial-small-old','radial-inner-novel'):
 if br=='radial-small-old':
  a=1-rho/2
  c=C*a+t*z;b=C*z-t*a
  target=(c-h)**2+(s.Rational(1,2)+b)**2
 else:
  E=4*h*h+1;c=4*h/E;b=(4*h*h-1)/E
  target=2-2*(C*c-t*b)
 # Equation system 2(c-C) R_x + 2(t-b) R_y=1-4t^2,
 # 2w R_x + 2eta R_y = target-rho.
 m=2*(c-C);n=2*(t-b);u=2*w;v=2*eta
 A=1-4*t*t;B=target-rho
 D=m*v-n*u;X=A*v-n*B;Y=m*B-A*u
 F=s.fraction(s.cancel((X-D*C)**2+(Y+D*t)**2-D**2))[0]
 print(br,"initial",len(s.Poly(F,t,C,w,z).terms()),flush=True)
 def reduce(F,x,R):
  return s.rem(F,x*x-R,x)
 if br=='radial-small-old':
  F=reduce(F,z,rho-rho*rho/4)
  p=s.Poly(F,z);F=s.cancel(p.nth(0)**2-(rho-rho*rho/4)*p.nth(1)**2)
 # C and w are independent radicals.
 F=reduce(F,C,1-t*t);p=s.Poly(F,C);F=s.cancel(p.nth(0)**2-(1-t*t)*p.nth(1)**2)
 F=reduce(F,w,1-(t+s.Rational(1,2))**2);p=s.Poly(F,w);F=s.cancel(p.nth(0)**2-(1-(t+s.Rational(1,2))**2)*p.nth(1)**2)
 f=s.Poly(F,t).primitive()[1];assert f
 while f.eval(s.Rational(1,2))==0:f=f.exquo(s.Poly(2*t-1,t,domain='QQ'))
 n=f.count_roots(s.Rational(499,1000),s.Rational(1,2));assert n==0
 print(br,"norm degree",f.degree(),"high-aperture roots",n,flush=True)
