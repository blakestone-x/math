"""Independent exact arithmetic checks for the explicit cutoff proof. No numerical logs are used.
Matveev's theorem, Fine--Wilf and the source kernel identities are mathematical inputs."""
from fractions import Fraction as F
S = 10**50
assert ((F(14,10)*30**5*9)**2 * 2**9) < (7*10**9)**2
assert ((F(14,10)*30**6*9)**2 * 3**9) < (F(13,10)*10**12)**2
# e > 27/10 (partial exponential series); therefore log(16(S+4)+1)<119.
assert sum(F(1,__import__('math').factorial(k)) for k in range(6)) > F(27,10)
assert F(27,10)**119 > 16*(S+4)+1
# log(16/15)>1/16 by integral bound; rational denominator exponent check.
assert 16**42 > 15**43
assert 44*4*10**38*120**3 < F(S,1000)
# e > 2; generous bounds on the error ratios in all approximation cases.
assert F(2*16,2**10) < F(1,10)
assert F(2*64,2**16) < F(1,10)
assert F(16, F(27,10)**4) < F(1,2)
assert F(32,S) < F(1,1000)
assert (F(999,1000)*S)**2/2 > 2560*S
print("PASS exact cutoff and approximation constants; external logarithmic theorem is a proved input")
