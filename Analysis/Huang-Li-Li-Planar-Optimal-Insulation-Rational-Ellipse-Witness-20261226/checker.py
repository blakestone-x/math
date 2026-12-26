from fractions import Fraction as F
from math import factorial

# Bessel sign certificate and source exact critical mass.
q = F(169,50)
z = q/4
m = F(93,50)
s = F(103,100)
pi_lower, pi_upper = F(157,50), F(22,7)
D = 1-3*z/2+5*z*z/12-7*z**3/144
L0 = sum((-z)**j/F(factorial(j)**2) for j in range(6))
U1 = q/2*sum((-z)**j/F(factorial(j)*factorial(j+1)) for j in range(5))
assert D == F(784337,1152000000) > 0
assert L0 > 0 and U1/L0 < 2*pi_lower/m
assert 2*pi_upper/q < m

# Exact polynomial arithmetic on radial variable v=x²+y².
def add(*ps):
    n = max(map(len,ps))
    return [sum(p[i] if i<len(p) else 0 for p in ps) for i in range(n)]
def mul(a,b):
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] += x*y
    return c
def scal(a,k): return [k*x for x in a]
def shift(a,n): return [F(0)]*n+a
def diff(a): return [i*a[i] for i in range(1,len(a))]
def integ(a): return sum(x/F(i+1) for i,x in enumerate(a))
P = [(-F(339,400))**j/F(factorial(j)**2) for j in range(5)]
Q = [F(12,25)*(-F(339,400))**j/F(factorial(j)*factorial(j+1)) for j in range(5)]
Pd,Qd=diff(P),diff(Q)
N=integ(add(mul(P,P),scal(shift(mul(Q,Q),1),F(1,2))))
X=integ(add(scal(shift(mul(Pd,Pd),1),2),mul(Q,Q),scal(shift(mul(Q,Qd),1),2),scal(shift(mul(Qd,Qd),2),F(3,2))))
Y=integ(add(scal(shift(mul(Pd,Pd),1),2),scal(shift(mul(Qd,Qd),2),F(1,2))))
P1,Q1=sum(P),sum(Q)
assert P1==F(517817563849,1638400000000)
assert Q1==F(15533422494747,51200000000000)
assert 0<Q1<P1<F(31606,100000)
assert N==F(691263848791243557959338522127,1468006400000000000000000000000)>F(47088,100000)
assert X==F(5348094085814851111182137757,10485760000000000000000000000)<F(51004,100000)
assert Y==F(30022002500439632038106683599,73400320000000000000000000000)<F(40902,100000)
U=(F(51004,100000)/s**2+F(40902,100000)*s**2+4*pi_upper/m*F(31606,100000)**2*(s**2+s**-2)/2)/F(47088,100000)
assert U<q
print("Exact fraction checks PASS: Q1<P1, above-critical mass, disk Robin lower bound, ellipse quotient upper bound.")
print("U =",U,"< q =",q,"margin =",q-U)
