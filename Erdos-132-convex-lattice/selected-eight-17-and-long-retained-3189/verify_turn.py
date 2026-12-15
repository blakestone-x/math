from fractions import Fraction as F

P=F(22,7)
w=F(707,250)
v=F(219,20)
assert w*w<8 and v*v<120
assert F(2283,10000)**2 < 1-F(200,211)
assert (v+w)*F(2283,10000)>P
assert F(509,10000)**2 < F(3,34**2)
assert F(11,50)**2 < 1-1/(1+F(509,10000))
assert F(113,500)**2 < 1-F(500,527)

def span(q,C,x):
    k=C*C-1-q*q
    assert 0<k and k*k<4*q*q*(1-x*x/4)

span(F(1,17),F(527,500),F(4,5))
span(F(1,17),F(211,200),F(7,10))
assert F(4,5)/F(527,500)>F(3,4)
assert F(7,10)/F(211,200)>F(33,50)
for rho,t in ((F(11,50),F(3,4)),(F(113,500),F(33,50))):
    assert (8+w)*rho+t+F(21,22)*rho*rho>P
for j in range(1,6):
    assert F(6-j,5)+F(j-1,5)==1  # left/right shares at odd left endpoint
    assert F(6-j,6)+F(j,6)==1    # left/right shares at an even vertex
    assert F(6-j,5)*F(6-j,6)==F((6-j)**2,30)
    assert F(j,6)*F(j,5)==F(j*j,30)
assert sum((6-j)+j for j in range(1,6))==30
print("13-vertex scale: exact squared comparisons, weighted cover, and both turn cases passed")
