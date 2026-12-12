"""Exact arithmetic for the three-column refinement, not a formal proof."""
from fractions import Fraction as F

def check(v):
    if not v:
        raise ArithmeticError("failed arithmetic check")

def cover(a,e):
    check(a<=138976 and e<=1274)

check(16*8==128 and 4*8*2*128==8192)
check(8192+4<=2**14 and 2+2<=8 and 2<=4)
check(630*(8192+8)+64<=2**25)
check(630*(8192+4+8192+8+12*4+12*2)<=2**25)
print("three-column lists and orientation class bounds: PASS")

check(12+25+10==47 and 2+6+3==8+3==11)
check(12*2**47<=2**51 and 51+17+105*12==1328)
check(12+F(1,4)==F(49,4))
check(864+1328*104==138976 and F(49,4)*104==1274)
cover(1328,F(49,4))
print("core witnesses: 2^138976 K^1274")

N=8748
check(2*(32*N*N+1)<=2**33 and 2**14+1<=2**15)
check(33+15==48 and 48+11*105==1203)
check(864+1203*104==125976 and 11*104==1144)
cover(125976,1144)
for a,e in [(7,1),(14072,330),(1880,16),(245,2),(125,F(9,4)),(212,2)]:
    cover(a,e)
check(8*65537*2**105<=2**125 and 2*2**210+3<=2**212)
print("bad cells and all inherited inputs: PASS")
check(8*(1+8)+8==80 and F(80,2**12)<F(1,8))
check(4*64*(36+36**2)*65537<=2**104)
check(65537*(6*46656+1)<2**35)
check(1+F(1,4)+F(1,8)<F(3,2))
print("n >= 2^138976 K^1274 suffices")
