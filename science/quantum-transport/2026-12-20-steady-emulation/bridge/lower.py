"""All positive voltages. Exact rational comparisons, no numerical optimizer."""
from fractions import Fraction as F
if not __debug__:
    raise RuntimeError("Enable assertions")
a,b=F('1.994'),F('1.0059')
# c=pi^2/3 < 3.29
assert a*a>4-F('.08')/F('3.29')
assert b*b<1+F('.02')*(2-F(2,57))/F('3.29')
assert a/(a-b)>F('2.018') and 1/b-1/a<F('.493')

def width(v):
    return (F(40,19)-F('2.018'))*v-F('.06072')/v

def exp_lo(x):
    term=s=F(1)
    for i in range(1,23):
        term=term*x/i
        s+=term
    return s

def limit(v,w,g,corr):
    # Upper bound on power in five channels
    return 5*v*F(9,8)*F('.493')*g*w*w*corr

assert width(F(3,4))<0
values=[]
for i in range(75,800):
    l,r=F(i,100),F(i+1,100)
    w=width(r)
    if w<=0:
        continue
    exp=exp_lo((l+F('.04')/l)/(a-b))
    g=exp/(1+exp)**2
    t=(exp-1)/(exp+1)
    # Integrate the quadratic upper function at the larger width.
    def correct(alpha):
        h=F(3,2)*w*t*alpha
        return 1-h/2+F(3,20)*h*h
    c=(correct(F(1,2))+correct(F('.95')))/2
    values.append(limit(r,w,g,c))
assert max(values)<F('.02')
tail=limit(8,F('.088')*8,1/exp_lo(8),1)
assert tail<F('.02')
print("power upper / 1e-8 (0,8] and [8,infinity)",*[-(-10**8*x//1) for x in [max(values),tail]])
print("PASS. Five or fewer internal channels excluded at the efficiency target.")
