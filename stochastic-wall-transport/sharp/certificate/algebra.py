import sympy as s
from math import factorial
z,k,x,t=s.symbols('z k x t',real=True)
f=s.Function('f')(t)
d=lambda f: s.diff(f,t)
P=d(d(f))-4*d(f)/t+(6/t**2-k**2)*f
J=-4*d(f)**2/t+12*f*d(f)/t**2+(4*k**2/t-12/t**3)*f**2-2*k**2*f*d(f)
assert not s.expand(P**2-(d(d(f))**2+2*k**2*d(f)**2+k**4*f**2-8*k**2*f**2/t**2+d(J)))
assert not s.expand(J-4*(k**2*f**2-d(f)**2)/t-d(6*f**2/t**2-k**2*f**2))
y=z*(1-z)
m=s.Rational(5,6)
slope=s.Rational(3,2)
assert not s.cancel(sum(slope*(m-t)/t**2 for t in (z,1-z))-slope/(2*y)-(5-19*y)/(4*y**2))

def I(a,r):
    return factorial(a)/s.prod(2*k-r+i for i in range(1,a+2))
A=4*I(0,0)-16*k*I(1,1)+(16*k**2+4*k*(k-1))*I(2,2)-8*k**2*(k-1)*I(3,3)+(k*(k-1))**2*I(4,4)
B=4*I(2,0)-4*k*I(3,1)+k**2*I(4,2)
D=I(4,0)
assert not s.cancel(A-6*k*(k-1)/((2*k-3)*(2*k-1)*(2*k+1)))
assert not s.cancel(B-2/((2*k-1)*(2*k+1)*(2*k+3)))
assert not s.cancel(D-6/((k+1)*(k+2)*(2*k+1)*(2*k+3)*(2*k+5)))
E=k*(k-1)/2*(A/(k+2)**2+2*B+(k+2)**2*D)
M=k*(k+1)*(k+2)**2*s.prod(2*k+2*i-1 for i in range(-1,4))
coefs=s.Poly(s.cancel((1/k-E)*M).subs(k,x+2),x).all_coeffs()
print('shifted coefficients',coefs)
assert coefs==[128,2396,18524,76115,177566,231053,150300,35064]
R=(1-3*y**2+2*y**3)/(2+y)**3+12*y**3
q=y*R
assert not s.cancel(q-sum(t*(1-t)**4/(2-t)**3+6*t**4*(1-t)**4 for t in (z,1-z)))
assert not s.cancel(1/(8*q)-1/y-(12+30*y-15*y**2-96*y**2*(2+y)**3)/(8*(1-3*y**2+2*y**3+12*y**3*(2+y)**3)))
n=s.symbols('n')
# tail sum exact ratio
num=n*(n+1)/(2*(1-x))+(2*n+1)*x/(2*(1-x)**2)+x*(1+x)/(2*(1-x)**3)
assert not s.cancel(num*(1-x)**3-(1+(n-1)*(1-x)+n*(n-1)*(1-x)**2/2))
assert s.integrate(2*(3+2*x)*s.exp(-2*x),(x,10,s.oo))==24*s.exp(-20)
print('all direct checks passed')

# Saturation square, with clamped endpoint sign checked separately in the paper.
h=[s.diff(f,t,j) for j in range(5)]
c=s.sqrt(12)
boundary=(c*(h[3]+s.sqrt(3)*h[2])**2 + 2*c*h[3]*h[1]+3*h[3]*f+
          21*h[2]*h[1]+3*c*h[2]*f+s.Rational(5,2)*c*h[1]**2+
          12*h[1]*f+s.Rational(3,2)*c*f**2)
sq=(h[4]+c*h[3]+4*h[2]+c*h[1]+s.Rational(3,2)*f)**2
assert not s.expand(sq-(h[4]-2*h[2])**2+9*h[2]**2-s.Rational(9,4)*f**2-s.diff(boundary,t))
print('saturation identity passed')
