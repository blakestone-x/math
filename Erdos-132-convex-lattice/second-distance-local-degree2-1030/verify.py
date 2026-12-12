from fractions import Fraction
import sympy as S
x,y,u,v,d,r,c,s,g,t=S.symbols('x y u v d r c s g t', real=True)
# Open semicircle: substitute |u|²=d² into the translated squared-distance bound.
assert S.expand((x-u)**2+(y-v)**2-(u*u+v*v)-(x*x+y*y-2*(x*u+y*v)))==0
# Positive radial bisector; c²+s²=1.
pos=(r-d*c)**2+(d*s)**2
assert S.expand(pos-(d*d+r*r-2*d*r*c)-d*d*(c*c+s*s-1))==0
assert S.expand((2*d*c-r)-((d-r)+d*(2*c-1)))==0
# Opposite radial bisector; g²+t²=1.
neg=(-r-d*g)**2+(d*t)**2
assert S.expand(neg-(d*d+r*r+2*d*r*g)-d*d*(g*g+t*t-1))==0
# alpha,beta <=pi/3 imply alpha/2+beta<=pi/2, exactly.
assert Fraction(1,3)/2+Fraction(1,3)==Fraction(1,2)
assert S.sqrt(3)/2>S.Rational(1,2)
print('PASS exact semicircle identity, both radial squared-distance identities, positivity decomposition, and angle bound.')
