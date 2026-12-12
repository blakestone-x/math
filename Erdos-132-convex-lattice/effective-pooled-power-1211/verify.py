"""Arithmetic checks only; no crossing, incidence, or Lean proofs replayed."""
from fractions import Fraction as F

def require(ok):
    if not ok:
        raise ArithmeticError("inequality")

# Crossing lemma 100; I/2 edges and at most I^2/(2 B^2) crossings.
require(2**3*100//2 == 400)
require(16*56 <= 900 and 128 <= 900)
require(F(19,128)+F(800,55**2) < F(1,2))
require(4**3*100 == 6400 and 6400*56 <= 900**2)
print("crossing constants: N <= 900 t^(5/4)")

require((1-F(1,4))**2 == F(9,16))
require(2**5 < F(12,5)**4)
require(16*900*F(12,5) == 34560)
require(F(9,16)/17280 == F(1,30720) > F(2,2**16))
print("pooled endpoints: |T| > n/(30720 K^(1/4))")

require(110000 + 105*56000 == 5990000)
require(8+2 <= 10 and 24 < 2**5)
require(5000+5*610 == 8050 and 600+3*610 == 2430)
require(F(6,24)+F(2,8) == F(1,2))
require(8050 < 110000 and 2430 < 56000)
require(110000 >= 51000 and 56000 >= 27000)
require(2**16+1 == 65537 < 2**105)
C = 16*2916
N = 3*2916
require(C==46656 and 32*N == 2*3*C)
require(F(4,2*4)+F(64,256)+F(16,2*32) == 1)
require(256*N**2 < 2**110000)
print("sparse chain and arc errors: PASS")

require(2**12 < 2**17 and F(8*(1+8),2**12) < F(1,8))
require(2**104 >= 4*64*(36+36**2)*65537)
require(65537*(6*C+1) < 2**35 and 3*35 == 105)
require(1+F(1,4)+F(1,8)<F(3,2))
print("mean upper < 11/8 versus lower > 3/2, in n/L units")
print("n >= 2^5990000 K^56000 suffices")

