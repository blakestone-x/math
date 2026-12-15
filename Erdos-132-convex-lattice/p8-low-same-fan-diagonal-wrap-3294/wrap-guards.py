from fractions import Fraction as F
c=F(5,16)
assert 1+F(1,81)+F(2,9)*F(49,50)>F(256,231)**2
assert 1-(F(80,231)/2)**2>F(49,50)**2
assert c+2*F(8,81)>F(1,2)
assert 4*(c/2-(c/2)**3/6)*F(17,18)>F(587,1000)
assert 2*(F(1,4)-F(1,4)**3/6)>F(494,1000)
assert 1-F(13,12)**2/2==F(119,288)
assert (F(587,1000)**2+F(494,1000)**2+2*F(587,1000)*F(494,1000)*F(119,288))>F(905,1000)**2
assert 2*(1-c*c/2+c**4/24)-1<F(905,1000)
assert 2*(F(1,2)-F(1,2)**3/6)>F(2,3)
assert 2*(F(1,3)**2/2-F(1,3)**4/24)>F(11,100)
assert 2*(F(1,6)-F(1,6)**3/6)>F(331,1000)
assert 1-F(1,8)**2/2>0
assert F(22,7)-F(707,250)*F(331,1000)<F(222,100)
assert F(9,8)*F(101,120)*F(72,71)<1
print("PASS exact 0000++ wrap, common-minimum scale, and ideal-wrap guards")
