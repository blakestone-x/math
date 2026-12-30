from fractions import Fraction as F
from math import factorial

# Every argument is <= 1.4. The tail after j=6 has ratio < 1/2.
def bounds(x, odd):
    assert 0 <= x <= F(7, 5)
    low = sum((x ** (2*j+odd) / factorial(2*j+odd)
               for j in range(7)), F(0))
    return low, low + 2*x**(14+odd)/factorial(14+odd)

checks = [
    (F(1316,1000), 0, F(2), False, True),
    (F(1072,1000), 0, F(8,3), True, True),
    (F(1074,1000), 0, F(8,3), True, False),
    (F(745,1000), 1, F(2,3), True, True),
    (F(746,1000), 1, F(2,3), True, False),
]
for x, odd, target, squared, below in checks:
    a,b = bounds(x, odd)
    if squared:
        a,b = a*a,b*b
    margin = target-b if below else a-target
    assert margin > F(1,10000)

qlo,qhi = F(745,1074), F(746,1072)
assert F(2,3) < qlo < qhi < 1
rlo,rhi = (3*qlo-2)/(2-qlo), (3*qhi-2)/(2-qhi)
assert rlo == F(87,1403)
assert rhi == F(47,699)
assert F(3,50) < rlo < rhi < F(17,250)
f_lower = (3+2*F(3,50)+F(3,50)**2)/(4+8*F(17,250)+12*F(17,250)**2)
h_upper = F(1074,1316)**2
assert f_lower == F(195225,287468)
assert h_upper == F(288369,432964)
assert f_lower > h_upper
print("All exact rational hyperbolic seven-point comparisons pass.")
