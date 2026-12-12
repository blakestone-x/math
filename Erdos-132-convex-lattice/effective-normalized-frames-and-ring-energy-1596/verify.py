"""Arithmetic only. No geometry or external files; Python 3 standard library."""
from fractions import Fraction as F

def require(test):
    if not test:
        raise ArithmeticError("A numerical inequality failed")

# Angular cell estimate, normalized energy and shell margins.
require(4**4 * 2 * 12**3 < 32**4)
require(F(127,128)**2 / (F(1,2) + F(1,64)) >= F(15,8))
require(F(3,4) - F(1,128) - F(1,512) > F(1,2) + F(1,128))
require(max(1 + F(3,4), F(5,3)) + F(1,8) <= F(15,8))
require(96 % 3 == 0 and 96 // 3 > 17)
arc = 48*F(2)**(17-96//3) + 32*F(2)**(-16*3//4)
require(arc < F(1,64) and 4*arc < F(1,8))
print("unmatched per ordered target pair / (n*m^2) <=", arc)
print("all unmatched < required:", 4*arc, "<", F(1,8))

# Frame coincidence and sparse anchor constants.
require(3+2+6 <= 16 and 2**(18//2) >= 32*16)
require(2*F(1,8)**2 == F(1,32))
require(12*(4*10+1) <= 2**9)
require(12 == 9+3 and 168 == 96+12*6)
require(168 >= 18+4*9 and 6 >= 4 and 18-1 >= 4*2)
print("frame domain cost: m >= 2^18 T^4; circle size >= m/(8T)")
print("sparse anchor cost apart from 128K: 2^168 b^6 q^18")

# Transfer of batch 1218 at J=2^105 K, L<=2^17 K^(1/4).
N=8748
require(12*2**47 <= 2**51 and 51+17+12*105 == 1328)
require(2*(32*N*N+1)*(2**14+1) <= 2**48 and 48+11*105 == 1203)
require(24 <= 2**5 and 5+105+17 == 127)
require(max(2*(4*N+1),8) <= 2**17 and 17+2*105 == 227)
require(256*N*N <= 2**(245-2*105))
# Pairs (log_2 constant, K exponent) bounding monomials for K>=1.
cost = lambda a,d,e=0: (168+18*a, 18*d+6*e)
bounds = [
    cost(1328,F(49,4)), cost(1203,11), cost(127,F(9,4),2),
    (96+6*227,12),
    (7,1), (49+17+12*105,F(49,4)), (3+105+17,F(9,4)),
    (4,2), (2+2*105,2), (245,2)
]
require(bounds[:4]==[(24072,F(441,2)),(21822,198),(2454,F(105,2)),(1458,12)])
for a,d in bounds:
    require(a<=24072 and d<=F(441,2))
for a,d in bounds[:4]:
    print(f"threshold 2^{a} K^({d})")
require(F(3,2)>F(11,8))
require(2**168 * 10**(18*49) < 10**933)
print("K=1 via batch 1218: n >= 10^933")
