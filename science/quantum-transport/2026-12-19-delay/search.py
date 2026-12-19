"""Floating exploration only. Optimize exterior zero locations under a delay cap."""
import numpy as np
from scipy.optimize import minimize


def estimate(a,odd=False):
    a=np.asarray(a)
    count=np.arange(len(a)+1)
    target=(count+.5)*np.pi/2
    l=np.zeros_like(target)
    u=np.full_like(target,np.pi/2)
    for _ in range(59):
        theta=(l+u)/2
        values=(1.5 if odd else 1)*theta+np.arctan(np.tan(theta)[:,None]/a).sum(axis=1)
        l,u=np.where(values<target,theta,l),np.where(values>=target,theta,u)
    sine=np.sin(theta)
    phase=(3 if odd else 2)+2*(a/(np.square(sine[:,None])+np.square(a*np.cos(theta)[:,None]))).sum(axis=1)
    center=3+2*a.sum()
    m0,m2=[2*np.pi*np.sum(np.sin(k*theta)/phase)+(np.pi/center*(2-k) if odd else 0) for k in (1,3)]
    scale=(3*m2/m0)**.5
    delay=max((2/sine[i::2]).sum()+2*sine[(i if odd else 1-i)::2].sum() for i in range(2))
    if odd: delay+=2
    delay*=scale
    return 1-m0/(2*scale),delay


def optimize(m,delay=1600,odd=False):
    base=np.exp(np.minimum(0,np.pi*(np.sqrt(np.arange(m)+.6)-3.12)))
    def get(v):
        return estimate(np.exp(v),odd)
    result=minimize(lambda v:get(v)[0]*1e6,np.log(base),method='SLSQP',
                    constraints={'type':'ineq','fun':lambda v:1-get(v)[1]/delay},
                    bounds=[(-14,0)]*m,options={'eps':1e-5,'maxiter':128,'ftol':1e-8})
    a=np.sort(np.exp(result.x))
    print(m,delay,odd,result.message,estimate(a,odd),'zeros',a,flush=True)
    return a


if __name__=='__main__':
    for v in [1400,1500,1600,1800,2000]:
        optimize(9,v,True)
    for v in [1300,1500,1750]:
        optimize(9,v)
    optimize(10,1600)
