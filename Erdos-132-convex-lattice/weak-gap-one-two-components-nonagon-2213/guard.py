from fractions import Fraction as F
from math import isqrt,factorial
def floor10(x):
    return F(isqrt((x*10**32).numerator//(x*10**32).denominator),10**16)
def ceil10(x):
    return floor10(x)+F(1,10**16)
def t(x,n):
    return sum(F((-1)**(i//2),factorial(i))*F(x)**i for i in range(n%2,n+1,2))
cL,cH,sL,sH=[(lambda n:lambda x:t(x,n))(n) for n in (10,12,7,9)]
o=F(1)
checks=[]
def less(a,b):
    assert a<b,(a,b)
    checks.append((b-a))
l,h=floor10,ceil10
A,B,C=F(1,7),F(4,25),F(1,4)
less((o+h(F(3)))/2,F('1.367'))
less(1+F('1.367')**2,2*F('1.367')+1-1/F('1.367')) # (D-1)^2+1/D<1
for p,x,y,z,u in [(A,'.24','.078','1.078','.07'),(B,'.26','.0878','1.119','.078')]:
    less((4+p)/(4*l(1+p)),cL(x))
    less(F(y),l(F(3,4)+p)-h(F(3,4)))
    less(F(u),F(y)/F(z))
less(h(1+B),F('1.078'))
less(h(1+C),F('1.119'))
less(F('.51'),l(1+B)-h(2*B))
less(B/F('.51'),F('.314'))
less(cH('1.48'),F('.098'))
less(-F('.76'),cL('2.41'))
less(F('7.04'),1+1/B)
less(cH('1.20'),l(B/(1+B)))
less(F('.410'),l(1+C)-h(2*C))
less(h(2*C),F('.708'))
less(F('.65'),cL('.862'))
for r in (F('.410'),F('.708')):
    less(1+r*r-F('1.30')*r,F('.64'))
less(h(1+C)*(F(22,21)-F('.52')),F('.8'))
less(cH('1.01'),l(1+B)/2)
less(h(1+C)/2,sL('.60'))
less(2*sH('.375'),F('.74'))
less(F('.74'),2*l(B/(1+B)))
less(h(1+B)/2,cL('1'))
less(cH('.55'),(2-B)/(2*h(1+B)))
less(F('.44'),2*sL('.225'))
print("positive comparisons",len(checks),"minimum slack floored at scale 1e8",min(checks)*10**8//1)
