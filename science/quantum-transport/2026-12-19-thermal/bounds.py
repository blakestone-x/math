"""Small rational checks in the temperature proof."""
from fractions import Fraction as F
if not __debug__:raise RuntimeError('Use Python with assertions enabled.')

def exp(x):
    assert 0<=x<=4
    y=t=F(1)
    for j in range(1,25):
        t*=x/j
        y+=t
    return y,y+2*t*x/25

assert 1/exp(F('.6645')*4-F('.276'))[0]<F('.093')
assert 1+1/exp(F('1.618'))[1]>F('1.19')
for j in range(8):
    l,h=exp(F(j,2))
    a,b=exp(F('.3355')*F(j+1,2)+F('.276'))
    bound=(b+1/a-2)*h/(1+l)**2
    assert bound<F('.15')
    print('Cell',j,'upper',float(bound))
assert 1-F('.3355')-F('.093')>F('.57')
assert 1-(F('.3355')+F('.15'))/F('1.19')>F('.57')
assert 1-F('.3352')/(2+exp(F('.276'))[1])<F('.90')
assert (1+F('.216')/(1+1/exp(F('.176'))[1]))/2 < F('.5588')
print('Contact derivative comparisons passed.')
