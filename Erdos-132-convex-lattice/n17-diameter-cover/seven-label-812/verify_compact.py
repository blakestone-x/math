from math import comb
from fractions import Fraction as F
from sympy import symbols,expand
z,w=symbols('z w',nonzero=True)
def n(s):return expand(s*s.subs({z:1/z,w:1/w},simultaneous=True))
e=[1,-z,z*w,-z*z*w,z*z*w*w]; t=n(sum(e[:3])); f=n(sum(e));lam2=2+z*w+1/(z*w)
assert expand(1-f-(lam2-1)*(1-t))==0
g=[3,5,7,9,12,13];a=[(17//h)*comb(h,2)+comb(17%h,2) for h in g];assert a==[16,31,45,64,76,84] and all(e<18*k for k,e in enumerate(a,1))
assert 4*(F(22,7)/18)**2<F(1,8) and F(22,63)/(1-F(22,63)**2/2)<F(3,8)
print('component ceilings',a,'; Laurent and rational bounds passed')
