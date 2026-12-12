"""Exact numerical checks for the linear-extraction theorem; no Lean replay."""
from fractions import Fraction as F

def require(condition):
    if not condition:
        raise ArithmeticError("invalid numerical witness")

require(F(1,100) < F(99,100)*F(1,4) and F(1,100)<F(3,3))
require(2*(4+1)==10 and 2*10*8==160 and 2*160==320)
require(1+2*320<=2**10)
print("one independent set: |S'| >= |S|/(2^10 J^3)")

# Inverse density coefficients: 2^a L^b J^c -> 2^(a+17b+105c) K^(b/4+c).
require(12+18+10==40 and 2+17+3==22)
require(12*2**40<2**44 and 44+17+105*23==2476)
require(F(1,4)+23==F(93,4))
require(5000+600*105+2476*610==1578360)
require(600+F(93,4)*610==F(29565,2)<14783)
require(35000+105*14000==1505000<1578360)
require(8050<35000 and 2430<14000 and 8+2<2**35000)
print("pooled witnesses, short chains and direct sizes: PASS")

N=8748
require(256*N**2+1 < 2**35000)
require(max(2*(4*N+1),8) <= 2**17)
require(80+17*21<=35000 and 1+2*21<=14000)
require(2*(32*N**2+1) <= 2**33 and 42+1 <= 2**6)
require(5000+39*610==28790<35000 and 600+17*610==10970<14000)
require(65537*(6*46656+1)<2**35 and 2**104>=4*64*(36+36**2)*65537)
require(F(8*9,2**12)<F(1,8) and 1+F(1,4)+F(1,8)<F(3,2))
print("few layers and inherited averaging: PASS")
print("n >= 2^1578360 K^14783 suffices")
