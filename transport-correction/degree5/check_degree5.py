"""Symbolic energy identity and high-precision numerical cross-check."""
import sympy as s
import mpmath as mp

mp.mp.dps=50
z,k=s.symbols('z k', positive=True)
P=1+s.Rational(11,4)*z-16*z**2+136*z**3-321*z**4+330*z**5
h=z**2*(1-z)**2*P
w=2*k*h*s.exp(-k*z)
d=s.simplify(s.integrate((s.diff(w,z,2)/k-k*w)**2/8,(z,0,1)))
print("d_k =",d)

dm=s.lambdify(k,d,'mpmath')
E=mp.euler-mp.harmonic(4)+mp.nsum(lambda j:dm(j)-1/j,[5,mp.inf])
center=mp.mpf(6)*247/(250*36)

def S5(r):
    x=mp.exp(-2*r)
    return x**5*((5-4*x)**2+x)/(1-x)**3
def F5(r):
    x=mp.exp(-2*r)
    return (r/mp.sinh(r))**3*mp.exp(-7*r)*(((5-4*x)**2+x)/2) if r else mp.mpf(1)
def p(r):
    return 1+mp.mpf(11)*r/4-16*r*r+136*r**3-321*r**4+330*r**5
def V(r):
    return ((1-r)**4*p(r)**2*F5(r)
            +r**3*(1-r)*p(1-r)**2*F5(1-r)
            +24*r**3*(1-r)**4)
A=mp.quad(lambda r:(1/V(r)-1)/r,[0,mp.mpf('.05'),mp.mpf('.2'),mp.mpf('.5')])
G=lambda t:mp.exp(-2*t)*(1+2*t+2*t*t)
lam=mp.mpf(9)/16
I=mp.quad(lambda t:1/(lam+t*(1-G(t))),[0,1])+mp.quad(lambda t:1/(lam+t*(1-G(t)))-1/t,[1,10,mp.inf])
c=(E+center+A+I-mp.log(2)-2*mp.log(mp.mpf(16)/9))/4-3*mp.log(2)
print("E, center, A, I, c =",E,center,A,I,c)
assert c < mp.mpf('-2.4457')
