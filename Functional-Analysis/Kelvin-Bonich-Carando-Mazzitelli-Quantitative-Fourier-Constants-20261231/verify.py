from fractions import Fraction as F
# strict mixed infinity example r=(3,∞), p=q=2
assert F(256,6075)<F(1,20)
a=F(1,2)
assert a*a*(1-F(223,125)*a)==F(27,1000)<F(1,20)
a=F(3,5)
assert a**3+a*a+a-1>0
R=F(29,20)
assert R**3-R**2-1<0
assert R*R/2>F(21,20)
# strict-split D boundary examples r=(3,2), p=q=2:
a=F(1,2)
assert a*a+1-a**3>1
# finite lower r=(1,2), l²-unit a=3/5,b=4/5:
a,b=F(3,5),F(4,5)
assert a*a+b*b==1 and a+b*b>1
print('six exact rational counterexample checks pass')
