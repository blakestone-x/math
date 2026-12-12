"""Exact rational substitution into (1); no spectral truncation or floats."""
from fractions import Fraction as F
from math import factorial

# Standard 3 < pi < 22/7, 2 < e < 3. Constant bounds used below.
pi_lo, pi_hi = 3, F(22,7)
a=F(1,10**40)
g=F(1,8)
lam_max=S0=1
delta=F(1,10**17)
r=F(1,2)
t=F(1,8)
b=(1-r)**2
k=2
E=220
R=k*S0
d0=F(2,10**20)
assert d0**2==4*a and g>2*a and 0<t<b
Q=(delta+lam_max*d0)/(1-delta-lam_max*d0)
assert 0<Q<=1
# D < 8 exp(-5) < 1/4; M < 8*3/(1-1/4)=32
assert 2*pi_lo*(1/t-t)*(g-2*a)>5 and (1/t)/2**5==F(1,4)
assert 4*pi_hi*a*(1/t-t)<1
M=32
assert pi_hi*(2*d0**2+2*R*d0+4*a+F(R**2,1)/r)<26
C=5*r**(-3)*3**26
# exp(-2 pi (b-t) E) < exp(-165) < 10^(-70)
assert 2*pi_lo*(b-t)*E==165
assert sum(F(47,20)**j/factorial(j) for j in range(8)) > 10
assert 70*F(47,20)<165
tail=F(1,10**70)
lhs=a/(5*(6*R)**5)
rhs=C*((M+3)*Q**(2*k)+M*tail)
assert lhs>100*rhs
print("PASS: lhs > 100 * rhs (conservative exact rational upper bound)")
print("floor(lhs/rhs_upper) =",lhs//rhs)
