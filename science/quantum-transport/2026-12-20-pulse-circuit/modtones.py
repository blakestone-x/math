"""Exact continuous-frequency RF brackets, independent of the matrix exporter."""
from fractions import Fraction as Q
from math import isqrt
if not __debug__:raise RuntimeError('Enable assertions')

f0,F=5_000_000_000,10_000_000
a,b,k=map(Q,('0.0008255901','0.0003079217','0.19672633'))
def axis(i,center):
    D=(f0*f0+(F*i)**2)*10**30
    x=isqrt(D)
    m=Q(x,10**15)+F*i
    M=m+Q(1,10**15)
    def values(z,f):return (f*f-z*z)*(1+f0*f0/(z*z))/(4*F*f)
    return values(M,center-25),values(m,center+25)

def physical(center,i):
    l,h=axis(0,center)
    v,w=axis(i,center)
    assert v*w>0
    al=(a/max(abs(l),abs(h)))**2
    bl=(b/max(abs(v),abs(w)))**2
    bt=(b/min(abs(v),abs(w)))**2
    if l<=0<=h:return min(al,1/bt),None
    ah=(a/min(abs(l),abs(h)))**2
    assert ah*bt<1
    return (al+bl)/(1-al*bl),(ah+bt)/(1-ah*bt)

def show(f,lo,hi):
    print(f,'+/-25 Hz probability x 10^12',lo*10**12//1,-(-hi*10**12//1))

f=5_000_000_000
Y,z=physical(f,2)
assert Y>1 and z is None
hi=4/(Y*Y)
show(f,0,hi)
assert hi+Q('.001')<Q('.001001')

for f,threshold in [(5_000_008_256,'.98895'),(5_020_043_091,'.9886')]:
    l,h=axis(0,f)
    assert 0<l<h<3
    u=k*h/(100-h*h)
    A=(4-2*Q('5.237')*u*u)/(4*(1+u**10))
    lo=A*min(4*y*y/(1+y*y)**2 for y in physical(f,2))
    show(f,lo,1)
    assert lo*Q('.99')-Q('.001')>Q(threshold)

f=5_100_999_900
L,H=axis(0,f)
assert L>0
z=max(abs(E-100/E) for E in (L,H))/k
lo=1/(1+z**10)
for i in [-2,2]:
    _,hi=physical(f,i)
    lo/=1+hi*hi
show(f,lo,1)
assert lo*Q('.99')-Q('.001')>Q('.98899')
