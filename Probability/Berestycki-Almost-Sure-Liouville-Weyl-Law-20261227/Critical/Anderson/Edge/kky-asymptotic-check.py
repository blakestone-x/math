"""Numerical check of the KKY saddle prefactor, width and Gaussian multipliers.

The integration uses the leading spectral-tail model only. This is not a
simulation of white noise and is not part of the proof.
"""
import math
from scipy.integrate import quad
def density(y,t,u):
    a = t*t/4 + 0.5*math.sqrt(t)*y
    if a <= t*t/32:
        return 0.
    s=t+u/math.sqrt(t)
    q=math.sqrt(a)
    x=-(8/3)*(q-s/2)**2*(q+s/4)
    return math.pi**3/2*(s-0.5/a)/q*math.exp(x)*math.sqrt(t)/2/(math.pi**3*math.sqrt(math.pi*s/2))
def norm(x):
    return (1+math.erf(x/math.sqrt(2)))/2
def row(t,b,u,v):
    cutoff_a=((t**3/3+b*t**1.5+2*math.log(t))*3/8)**(2/3)
    c=(cutoff_a-t*t/4)*2/math.sqrt(t)
    s=t+(u+v)*.5/math.sqrt(t)
    q=t+u/math.sqrt(t)
    p=t+v/math.sqrt(t)
    factor=(s*s/(q*p))**.25*math.exp(-s/(8*t)*(u-v)**2)
    offset=math.exp(-(u-v)**2/8)
    total=quad(lambda y:density(y,t,(u+v)/2), -20,20)[0]*factor
    partial=quad(lambda y:density(y,t,(u+v)/2), -20,c)[0]*factor
    return [total, offset,partial,offset*norm(b-(u+v)/2)]
print('t beta u v  total ratio, predicted total, truncated ratio, predicted truncated')
for (b,u,v) in [(0.,0.,0.), (1.,0.,1.), (-1.,-0.5,1.5)]:
    for t in [10,100,1000,10000]:
        a=row(t,b,u,v)
        print(t,b,u,v,*[round(z,6) for z in a])
        if t>=10000:
            assert abs(a[0]-a[1])<1e-4
            assert abs(a[2]-a[3])<1e-4
