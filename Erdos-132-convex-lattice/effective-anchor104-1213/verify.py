"""Coefficient checks for the shared thresholds; q,b>=1. No geometry replay."""
from fractions import Fraction as F

def require(x):
    if not x: raise ArithmeticError()

# e^-1 = 16 q, delta^-1 = 128 q^2; exponents 8 and 4 respectively.
require(512**3 * 81 * 16**2 * 128**3 <= 2**64)
require(5120*16**2*128 <= 2**64)
require(10*128 <= 2**64)
require(F(4**2,2*128) == F(1,16))
require(F(3,4)-F(3,4*128)-F(2,128)-F(1,16)>F(1,2)+F(1,128))
print("circle concentration excluded at max(128K, 2^64 q^8)")
require(2*4**2*2 <= 64)
require(F(1,4)*F(1,2)*F(1,2)==F(1,16))
print("rotation density >= z^6/16 for m >= 64 z^-8")
require(12*(4*10+1)+1==493)
require(72*493<=2**16)
require(6+8*16<=864 and 8<=48 and 2*8+1<=104)
require(4+6*16==100 and 1+2*6==13)
require(64+100*8==864 and 6*8==48 and 13*8==104)
print("sparse anchors excluded at max(128K, 2^864 b^48 q^104)")

