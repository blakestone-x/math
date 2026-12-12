"""Arithmetic audit for the grid/arc proof. No geometry or Lean replay."""
from fractions import Fraction as F
from math import isqrt

def require(condition):
    if not condition:
        raise ArithmeticError('failed inequality')

# h = 2 sqrt(2) delta. Internal probability at equal projections.
p = (1-F(1,4))**2
require(p == F(9,16))
require(F(29,4) < 2**3)
require(16*(1+2) == 48)
require(48*(2/p)**3 < 48**2)
require(2*48 == 96)
print('grid: probability >= 9/16, m > n/(48 sqrt(K))')

M0 = 36*81
C = 16*M0
require(C == 46656)
# Ordered boundary, Js, and e terms relative to n at the given thresholds.
require(F(4,2*4)+F(64,256)+F(16,2*32)==1)
require(16*2*M0 == 2*C)
print('arc sum: C =',C,'; ordered error <= n')

require(24 <= 432 and 64 <= 2**11)
require(6*C*3 >= 100)
require(100**3-100 >= 72*8*12)
require(F(6,24)+F(2,8)==F(1,2))
require(F(1,6)+F(1,12)+F(8,64)==F(3,8))
require(1+F(3,8) < F(3,2))
print('contraction: upper 11/8 < lower 3/2')

require(97*(6*C+4) < 2**25)
require(25*3==75 and F(3,2)*3==F(9,2))
require(2+F(75,2)<=40 and F(9,4)<=40)
require(97 < 2**7)
require(51000+27000*40 < 3**13 and 8+13==21)
require(1<2<3)  # 1/gamma < 2; 2/3 < 1 in inversion
print('sufficient log2 n: 3^21 (1+log2 K) K^(log2(3)/2)')

# Stress exact ceilings in M; use integer upper and lower log bounds.
tests = sorted(set(range(1,4097)) | {2**j+d for j in range(1,257) for d in (-1,0,1)})
for k in tests:
    L = 1+isqrt(96**2*k-1)
    M = (L-1).bit_length()
    require((L-1)**2 < 96**2*k <= L**2 <= 97**2*k)
    require(2**(M-1)<L<=2**M)
    require(2**(2*M)<=2**16*k)
    W = L*(6*C*3+k+3)
    J = W**3
    require(J>=max(k,L,4) and J-k>=72*8*12*L)
    require(J-k>6*L*(C*3*W**2+F(1,2)))
    # I_(t+1) <= (L(6C+k+3) I_t)^3, hence log2(I) bounded by b.
    b = 2
    for _ in range(M):
        b = 3*(b+(L*(6*C+k+3)).bit_length())
    ell = k.bit_length()-1
    require(51000+27000*b <= 3**21*(1+ell)*3**(ell//2))
print('integer stress cases:',len(tests),'PASS')

