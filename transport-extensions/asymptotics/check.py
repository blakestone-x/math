"""Exact algebra and numerical checks of the two asymptotic arguments. Requires SymPy."""
import sympy as S
t,k,H,s,h,a,x,y,T,C=S.symbols('t k H s h a x y T C',positive=True)
f=t**2*S.exp(-t)
def integrate(poly):
    return S.integrate(S.expand(poly),(t,0,S.oo))
def grad(f,k):
    return sum(S.binomial(2,j)*S.sympify(k)**(2-2*j)*f.diff(t,j)**2 for j in range(3))
def hess(f,k):
    return sum(S.binomial(3,j)*S.sympify(k)**(4-2*j)*f.diff(t,j)**2 for j in range(4))
assert integrate(grad(f,1))==2
assert integrate(f**2/t**2)==S.Rational(1,4)
assert S.simplify(grad(f.subs(t,t*s)/S.sqrt(s),s*k)-s*grad(f,k).subs(t,t*s))==0
assert S.simplify(hess(f.subs(t,t*H),H*k)-H**4*hess(f,k).subs(t,t*H))==0
D=integrate(hess(f,1))
print('D_1(F) =',D)
A=S.integrate((s*f.subs(t,t/s))**2/s,(s,1,S.oo))
assert S.simplify(A-t**2*(1-(1+2*t)*S.exp(-2*t))/4)==0
assert D==12
scale=S.sqrt(2*D/(1-3*S.exp(-2)))
print('J_2 bounds',float(18**S.Rational(1,3)*2*S.pi/(3*S.sqrt(3))),float(4+scale*(S.pi/2-S.atan(4/scale))))
# Exact half-kernel antiderivative and seam cancellation
K=lambda z: 4*S.exp(-3*z-2*S.exp(-z))
F=lambda z: (1+2*S.exp(-z)+2*S.exp(-2*z))*S.exp(-2*S.exp(-z))
assert S.simplify(F(x).diff(x)-K(x))==0
assert S.limit(F(x),x,S.oo)==1
assert S.limit(F(x),x,-S.oo)==0
low=1-F(x)
high=F(x-h)
bridge=F(x)-F(x-h)
assert S.simplify(low+bridge+high)==1
assert S.expand(2*(4*T+C)**2-16*T*(2*T+C))==2*C**2
assert S.limit(S.sqrt(2*(32*T**2+16*C*T))/16-T/2,T,S.oo)==C/8
print('scalings, inserted interval, normalization checks passed')
