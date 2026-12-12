import sympy as s
z,x=s.symbols("z x")
t=1-z
u=x-1
d=1-t*x
den=x**2*u**2*d
j=(z**2*t**2*x**2-z*t*(1+z-z**2)*x+z**2*t)*den+z**2*t*x**2*u**2+z**2*x**2*d-z*(z**2-3*z+1)*x**2*u*d-t*(z**2-z+1)*x*u**2*d+t**2*u**2*d
a=2+26*z-115*z**2+166*z**3-111*z**4+42*z**5-10*z**6
b=6-36*z+72*z**2+12*z**3-54*z**4+12*z**5
c=-9+30*z-45*z**2+12*z**3
w=z*t*x
M=a+b*w+c*w**2
S=24*z**2*t**3-3*t**2*(t**2-z)**2+2*t**2*(z**4+26*z**3-45*z**2+18*z+1)+24*t**3*(z**3+t*z**2-(1+t)*z)
K=(1-t*x)*(t-z*x)**2+4*z**2*t*x**2

# Both sides use polynomial coefficient arrays in x over the exact field Q(z).
DN=s.diff(j,x)*den-j*s.diff(den,x)
A2=z**4+2*z**3+3*z**2-6*z+1
A4=-2*z*t*(10*z**5-59*z**4+81*z**3-61*z**2+10*z+10)
A6=-z*t*(4*z**9-72*z**8+304*z**7-727*z**6+843*z**5-528*z**4+280*z**3-148*z**2+36*z+4)
Qz=s.QQ.frac_field(z)
P=lambda e:s.Poly(e,x,domain=Qz)
N,D=map(P,(j,den))
assert (P(d*K)*(N.diff()*D-N*D.diff())**2-D*(4*N**3+A2*N**2*D+A4*N*D**2+A6*D**3)).is_zero
assert s.rem(s.expand((M-S)*den+12*t**2*j),s.expand(K),x)==0
print("Verified exact x-coordinate critical-value cubic and exceptional scalar reduction.")
