"""Finite exact checks of radial discretization identities; requires SymPy."""
from fractions import Fraction as F
import sympy as S

a,b,C,d,E,e,j,s,t,x,m,n,p=S.symbols("a b C d E e J s t x m n p",positive=True)
v=S.sqrt(b*t)
assert S.simplify(S.diff(S.cos(v),b,t)+(S.cos(v)+S.sin(v)/v)/4)==0
for sign in (-1,1):
    z=(S.sqrt(e+s)+sign*S.sqrt(e-s))**2
    assert S.expand(z-2*e-2*sign*S.sqrt(e+s)*S.sqrt(e-s))==0
assert S.expand((E+j)+(E-j))==2*E
assert S.simplify(S.diff(S.sqrt(E**2-j**2),E)-E/S.sqrt(E**2-j**2))==0
en=m*m*t+n*n/(4*t)
assert S.simplify((t*S.diff(en,t))**2-en**2+(m*n)**2)==0
assert S.simplify(sum(S.solve(en-E,t))-E/m**2)==0
print("PASS: scalar target mixed derivative, radial variables and spinning root loss.")

assert F(1,4)-F(2,100)*(2+1)>F(1,6)
assert F(1,40)**2<4*F(1,25)*(F(48,100)-F(2,5))
# pi > 3, e^pi > 4; integral over spinning rows plus scalar row.
assert F(2,3)*F(1,3)+F(1,3)<2
assert 2*32*2+16<=200 and 2*32<=200
assert 2*200<=400
print("PASS: continuous lower margins and operator majorants.")

# epsilon*K <= 8/(6*400*pi^0); in the norm condition the pi^2 cancels separately.
epsK=F(8,6*400)
assert 32*(F(22,7))**2*epsK*F(1,8000)<F(1,2)
assert F(105,100)-F(1,100)>1
assert F(115,100)+F(1,100)+F(2,8000)<F(5,4)
assert 1-F(1,4)>F(1,2)
assert sum(i*i+k*k==4 for i in range(-2,3) for k in range(-2,3))==4
assert all(not (1<=F(i*i,2)+h<=F(5,4)) for i in range(4) for h in (0,F(2,8000)))
print("PASS: circle compensation and fixed-window bounds.")
