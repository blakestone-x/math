#!/usr/bin/env python3
"""Exact rational bounds used in explicit shadow-radius existence proof."""
from fractions import Fraction as F

D=F(1,10**6)
rootD=F(1,1000)
eta=12*rootD
zeta=20*eta
checks=[]

def test(name,truth):
    assert truth,name
    checks.append(name)

# Every Delta between 0 and D: factor nonnegative Delta out of polynomial inequalities.
test("sqrt Delta endpoint",rootD**2==D)
test("arcsin derivative <=2",(F(1,2)+4*D)**2<=F(3,4))
test("first rational lower", -F(11,20)-12*D<=0)
test("first rational upper",F(11,10)-48*D>=0)
test("second rational upper",F(3,5)-320*D>=0)
test("positive denominators",F(1,4)-8*D>0 and F(5,4)-8*D>0)
test("c+cmin>1",F(4,5)-3*D>F(1,4))
test("f derivative <=-1/2",F(5,16)+D<=F(1,3))
test("R+R0>1",F(5,16)>F(1,4))
test("cosine sqrt denominator >1",F(4,5)-3*D>F(1,4))
test("sine sqrt denominator >4/5",F(1,5)-40*D>F(4,25))
test("x model error",F(17,30)**2>F(5,16) and 19+90*F(17,30)<=70)
test("normal horizontal ratio",54*(F(4,5)-3*D)>=43)
test("v model error",11**2>=108)
test("L numerator coefficient",F(4,5)*8+3*F(1,4)<=8)
test("normal extreme ratio",14*(F(4,5)-3*D)>=11)
test("extreme component sqrt",6**2>=28)
test("normalized denominator",F(4,5)-3*D>F(89,100)**2)
test("normalized change coefficient",F(196,1)/F(89,100)<221)
test("n model error",6+229*rootD<=9)
test("x point error",70*rootD<=12)
test("x-v point error",70*rootD+11<=12)
test("x-n point error",70*rootD+9<=12)
test("cross distance square",eta<=F(1,4))
test("acos derivative <=2",(F(1,2)+10*eta)**2<=F(3,4))
test("azimuth cluster radius < pi/6",zeta<F(1,2)) # pi>3
test("forbidden phase measure < 2pi/3",8*(zeta+16*D)<2)
print(f"PASS: {len(checks)} exact rational checks.")
print(f"Delta={D}; eta={eta}; zeta={zeta}; forbidden measure <= {8*(zeta+16*D)}.")
for name in checks: print(name)
