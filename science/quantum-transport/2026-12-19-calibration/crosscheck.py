"""Independent quadrature for the calibration pair. Numerical evidence only."""
import math
import numpy as np
from scipy.integrate import quad,quad_vec
from scipy.optimize import brentq
from scipy.special import expit

profiles = [(3.,5.,7.), (2.,6.,8.)]
def profile(energy, poles):
    return 9216/math.prod(energy**2 + p**2 for p in poles)

def scan(x, poles, temp):
    # u is the logistic quantile, distinct from a Fourier reconstruction.
    def integrand(y):
        u=.5*y**4
        v=temp*(math.log(u)-math.log1p(-u))
        return 2*y**3*(profile(x-v, poles)+profile(x+v,poles))
    return quad(integrand,0,1,epsabs=2e-13,epsrel=2e-13,limit=200)[0]

def moments(poles):
    def integrate(p):
        return quad(lambda x:x**p*profile(x,poles),-np.inf,np.inf,epsabs=2e-13,epsrel=2e-13)[0]
    return integrate(0), math.sqrt(integrate(2)/integrate(0))

def check_engine(poles, gap):
    # V=Delta*v, Delta=1, T_H=2, T_C=1.
    v=brentq(lambda v:v*math.tanh(v/2)-3,3,4)
    E0=2*v
    width=gap*E0/(1-gap)
    kstar=(9/4)*v**3*expit(v)*expit(-v)
    mass,sigma=moments(poles)
    t,s=.75,.432 # strict interior of allowed limiting variance
    # J=(delta_mu/width^2,(delta_M1 - E0*delta_mu)/width^3) at each probe
    J=np.zeros((2,2))
    for r in range(20):
        a,b=J[:,0]*width**2
        m,n=J[:,1]*width**3
        Ta=math.sqrt(4+6/math.pi**2*(m+E0*a-a*a/2))
        Tb=math.sqrt(1+6/math.pi**2*(n+v*b-b*b/2))
        def integrand(y):
            W=profile((y-t)*sigma/s,poles)
            E=E0+width*y
            H=E/2
            C=E-v
            A=(E-a)/Ta
            B=(E-v-b)/Tb
            def flow(x,y):
                return np.sign(y-x)*expit(-min(x,y))*expit(max(x,y))*(-np.expm1(-abs(x-y)))/width
            return W*np.outer([flow(B,H),flow(A,C),flow(H,C)+flow(A,B)],[1,y])
        val,err=quad_vec(integrand,-np.inf,np.inf,epsabs=1e-10,epsrel=1e-10)
        if np.max(abs(val[:2]-J)) < 5e-11:break
        J=val[:2]
    assert r<19
    current,loss=val[2]*[width**2,width**3]
    power=v*current
    heat=E0*current+loss
    assert (1-gap)*heat/2 <= power and current>0
    return [power,heat,power/heat,power/(kstar*gap**2),mass/(sigma*math.sqrt(3))*s*4/math.sqrt(3)]
if __name__=='__main__':
    initial=[[scan(x,p,(i+1)/math.pi) for x in (0,.125,.61,1.3,3.1,8,15,24.5)] for i,p in enumerate(profiles)]
    print("Initial max discrepancy",max(abs(np.subtract(*initial))))
    for i,p in enumerate(profiles):
        values=[scan(x,p,(i+1)*r/math.pi) for x in [0,.05] for r in [1.8,2.2]]
        print(p, "Numerical shifted endpoints including readout",min(values)-.03,max(values)+.03)
        for gap in [.001,.0001,.00001]:
            print("Gap, power, heat, efficiency, scaled power, predicted limit", gap, *check_engine(p,gap))
