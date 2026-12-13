"""Exact scalar checks. No numerical sampling of the geometry."""
from fractions import Fraction as F

N,K = 10**33,10**20
S = 1000*K
pi_upper = F(22,7)
assert pi_upper*F(26,10) < 10*(1-F(1,10**25)-F(2,N))
assert 1+F(10,N)*(S+3*F(3,4)) < F(101,100)
assert 2*pi_upper/2048 < F(1,300)
assert F(1,100)-F(1,6*100**3)> F(9,1000)
assert 3 < 400*F(9,1000)
assert 2048*(2+1600*pi_upper) < 12_000_000
assert F(81,100)**2+F(58,100)**2 < 1
assert 3*F(58,100)**2 > F(81,100)**2
z=F(15,10**26)
assert F(1,10**25)+F(48_000_000,N) <= z
assert 49*z < F(1,3)
loss = (295+900*K)*z+F(1,1000)+F(12_000_000*(1000*K+1),N)
assert loss < F(16,1000)
print("first loss upper bound", loss)

assert F(1,2) > F(7,10)**2
assert F(2*(10*K+1),K//2) <= 41
assert F(33,100)**4 > F(45,200)**3
assert (20*41*200*F(51,100))**3 < F(19,1000)**3*K
assert N > (F(51,100)*200)**3 * 10**16
fraction=1-F(16+19+2,1000)
assert 17*fraction/2 > 16*F(51,100)+F(31,N)
print("circle fraction strictly exceeds",fraction)
print("scalar checks passed")
