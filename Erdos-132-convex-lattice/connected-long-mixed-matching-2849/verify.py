from fractions import Fraction as F
from math import factorial
c6=lambda x:sum(((-1)**j*x**(2*j)/factorial(2*j) for j in range(4)),F(0))
s3=lambda x:x-x**3/6
lo,hi=F(16,15),F(1143,1000)
assert F(1732,1000)**2<3
assert c6(F(1011,2000))>1/hi and c6(F(711,2000))>(hi+1)/(2*hi)
assert 2*F(1011,2000)+6*F(711,2000)>F(22,7)
assert c6(F(1,4))>(lo+1)/(2*lo) and c6(F(71,200))>1/lo
assert F(162,1000)**2+F(1732,1000)*F(162,1000)>hi**2-1
assert hi-F(162,1000)==F(981,1000)>F(98,100)
assert F(1,169)+F(1732,13000)>lo**2-1
print("connected scale, lower angle and normal-band guards: exact")
assert s3(F(5,8))>hi/(2*F(98,100))
assert s3(F(77,1000))>F(162,1000)/(2*lo)
bleaf=F(314,100)-F(5,4)-2*F(77,1000)
assert bleaf==F(1736,1000) and 1-1/lo==F(1,16)
assert bleaf+4*F(1,4)+F(71,100)>F(22,7)
W=bleaf+2*F(1,16)
assert W==F(1861,1000)
assert W+F(1,4)/W+F(1,2)+F(71,100)>F(22,7)
for t in range(6,17):
 for j in range(1,t):
  if t>=7 or j%2:
   assert (j-1)//2+(t-j-1)//2>=2
  else:
   assert j in (2,4) and all(p not in (1,t) for p in (j,j+1))
   mat=[set((k,k+1)) for k in range(1,t,2)]
   assert sum(bool(p&{j,j+1}) for p in mat)==2
print("opposite oriented spokes, omitted extremes and parity budgets: exact")
