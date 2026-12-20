"""Check the eight-band global proof's binary64 quadrature constants."""
from fractions import Fraction as Q
from math import nextafter, inf
from pathlib import Path
import re

s=Path(__file__).with_name("gates.cpp").read_text()
def nums(label):
    row=re.search(r"const double "+label+r"\[\]=\{([^}]+)\};",s)[1]
    return [float(x) for x in row.split(',')]
def bracket(x):
    return Q(nextafter(x,-inf)),Q(nextafter(x,inf))
def poly(x):
    p,q=Q(1),x
    for i in range(2,13):p,q=q,((2*i-1)*x*q-(i-1)*p)/i
    return q,12*(p-x*q)/(1-x*x)
xx=nums('xx')
ww=nums('ww')
assert len(xx)==len(ww)==6
prev=0
for x,w in zip(xx,ww):
    l,r=bracket(x)
    assert prev<l<r<1 and poly(l)[0]*poly(r)[0]<0
    prev=r
    for _ in range(80):
        m=(l+r)/2
        if poly(l)[0]*poly(m)[0]<0:r=m
        else:l=m
    d=abs(poly(l)[1])
    err=12**4*(r-l)
    assert d>err
    a,b=bracket(w)
    assert a<2/((1-l*l)*(d+err)**2)
    assert b>2/((1-r*r)*(d-err)**2)
print('All 12 Gauss nodes and weights enclosed by adjacent binary64 values.')
