from fractions import Fraction as F
from math import factorial
D=F(1143,1000)
c6=lambda x:sum(((-1)**j*x**(2*j)/factorial(2*j) for j in range(4)),F(0))
assert c6(F(1011,2000))>1/D and c6(F(711,2000))>(D+1)/(2*D)
assert 2*F(1011,2000)+6*F(711,2000)>F(22,7)
assert F(1732,1000)**2<3 and F(173205,10**5)**2<3
assert F(10673,10000)>F(16,15)
assert 1+F(173205,13*10**5)+F(1,169)>F(10673,10000)**2
assert D*D-1<F(162,1000)**2+F(1732,1000)*F(162,1000)
assert D+3*F(162,1000)<F(1732,1000) and D<F(7,6)
assert F(1,6)**2+F(1732,1000)*F(1,6)>F(9,8)**2-1
print("connected retained-path scale, small pin-neighbor cones: exact")

assert F(16,15)**2-F(14,15)**2/4>F(19,20)**2
assert 1-F(16,15)**2/4<F(17,20)**2
assert F(9,8)**2-F(7,8)**2/4>1
assert 1-F(9,8)**2/4<F(5,6)**2
assert F(19,20)-F(17,20)==F(1,10)
assert 1-F(5,6)==F(1,6)
assert F(1,15)*(F(1,10)*F(4,5))**2/4==F(1,9375)
assert F(1,8)*(F(1,6)*F(4,5))**2/4==F(1,1800)
assert 2-F(7,6)-F(4,5)==F(1,30)
assert F(1,12)*(1-F(8,9))==F(1,108)
assert F(1,10)*(1-F(6,7))==F(1,70)
assert 2-2*F(1,12)**2==F(143,72)
assert 2-2*F(1,10)**2==F(99,50)
assert 2*F(1,108)**2/F(143,72)<F(1,9375)
assert 2*F(1,70)**2/F(99,50)==F(1,4851)<F(1,1800)<F(1,30)
print("remote-chord height and strict two-step span margin: exact")
for r in range(8,14):
 for i in range(1,r-1):
  assert any(abs(j-i)>=3 and abs(j+1-i)>=3 for j in range(r-1))
  assert any(abs(j-i)>=2 and abs(j+1-i)>=2 for j in range(r-1))
 assert (r-2)//2>=3
print("retained orders 8--13: remote diameters and blocked-pivot bound checked")
