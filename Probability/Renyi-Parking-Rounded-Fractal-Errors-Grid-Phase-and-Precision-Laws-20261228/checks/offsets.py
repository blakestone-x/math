"""Full first-span transform for three nonatomic observed offset laws.

If X has density a*x**(a-1), then the oriented difference on the circle
has the sum of a positive-difference density and its reflection. Use
the incomplete beta integral for this density for 0<a<1/2. The uniform
example has the elementary constant density. The score uses cumulative
integration of x^2/2 times the density, without an RV approximation.
"""
from math import exp, log, gamma
from scipy.integrate import cumulative_simpson, simpson
from scipy.special import betainc, beta, gammaincc
import numpy as np

def run(a,steps):
    if a==1:
        D,C=1.,1.
    else:
        D,C=2*a,a*beta(a,1-2*a)/2
    exponent=(D+1)/(D+2)
    # Parameterize x by logit, including both endpoints to 65 log units.
    u=np.linspace(-65.,65.,steps+1)
    x=1/(1+np.exp(-u))
    v=1/(1+np.exp(u))
    if a==1:
        den=np.ones_like(u)
    else:
        den=a*a*beta(a,1-2*a)*(x**(D-1)*betainc(a,1-2*a,v)
                               +v**(D-1)*betainc(a,1-2*a,x))
    density=den*x*v
    assert abs(simpson(density,x=u)-1)<1.e-6
    F=cumulative_simpson(.5*x*x*density,x=u,initial=0.)
    result=[]
    for h in (1.e4,1.e8,1.e16,1.e24):
        inv=(2*(D+2)/(C*D*h))**(1/(D+2))
        for K in (1,5,100):
            predicted=2*gamma(K+exponent)/(K**exponent*gamma(K)*exponent*h*inv)
            value=simpson(density*x*gammaincc(K,K*h*F),x=u)
            ratio=value/predicted
            assert ratio>0
            if h==1.e24: assert abs(ratio-1)<.0005
            result.append((a,exponent,round(log(h)/log(10)),K,ratio))
    return result

print("power density a*x^(a-1)  /  first-span integral versus asymptotic law")
print("a     beta       log10(h)   K   score/predicted")
for a in (1,.25,.125):
    r=run(a,120000)
    s=run(a,240000)
    for t,chk in zip(s,r):
        assert abs(t[-1]-chk[-1])<3.e-8
        print("%5.3f %.8f %4d %6d     %.9f"%t)
