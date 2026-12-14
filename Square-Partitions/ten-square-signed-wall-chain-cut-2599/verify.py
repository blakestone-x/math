"""Rational floor and pressure comparisons for the sharp wall-chain cut theorem."""
from fractions import Fraction as F
if not __debug__:raise RuntimeError('Run with assertions.')
pi_lb=16*(F(1,5)-F(1,3*5**3))-4*F(1,239)
assert pi_lb>F(157,50)
floors=[F(14,25),F(79,100),F(97,100),F(1),F(1)]
assert all(F(157,50)*k/10>floors[k-1]**2 for k in range(1,6))
defects=tuple(min(2*i,4,10-i) for i in range(1,10))
assert defects==(2,4,4,4,4,4,3,2,1) and sum(defects)==28
bound=sum(q/floors[min(i,10-i)-1] for i,q in enumerate(defects,1))
assert bound==F(3451109,107282)<33
print('sharp cut rational floors:',*[str(c) for c in floors])
print('prefix defects and total:',defects,sum(defects))
print('pressure oscillation in pi/6 units <=',bound,'< 33')
A=((0,0),(1,2),(1,1),(0,0))
triangle=sum(x*v-y*u for (x,y),(u,v) in zip(A,A[1:]))
selected=2+F(triangle,200)
assert selected==F(399,200) and F(157,50)*(selected-1)>1
assert F(9,4)**2>5 and F(3,2)**2>2 and (F(9,4)+1+F(3,2))/10<1
print('repeated-wall negative control: selected signed area',selected,'and cut length < 1')
