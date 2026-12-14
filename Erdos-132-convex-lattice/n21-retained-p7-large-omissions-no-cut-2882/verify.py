from fractions import Fraction as F
from math import factorial

def cos_lower(x):
    return sum(((-1)**k)*x**(2*k)/factorial(2*k) for k in range(4))

D=F('1.194')
tau,psi=F('.4058'),F('.578')
assert cos_lower(tau)>(D+1)/(2*D)
assert cos_lower(psi)>1/D
assert F('4.898')**2<24
assert F('4.898')*tau+2*psi>F(22,7)
assert F('.219')**2+F('1.732')*F('.219')>D*D-1
assert F('1.414')**2<2 and F('1.732')**2<3
assert D+3*F('.219')/F('1.414')<F('1.659')<F('1.732')
print("retained seven and short-minimum normal scale: exact")
G=(0,3,6,10)
assert [14-i+x for i,x in enumerate(G)]==[14,16,18,21]
for u in range(15):
    for i in range(15-u):
        if u+i>5: continue
        if u>=2: assert i<=3
        if u>=5 or (u==4 and i>0):
            assert i<=3 and 6+(14-u-i)+6<=21
print("original unit and minimum counts: exact")
