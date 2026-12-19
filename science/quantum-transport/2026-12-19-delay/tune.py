"""Explore nonidentical interior and exterior zero sets. Floating point only."""
from scipy.optimize import minimize
import numpy as np


def initial(a):
    targets=(np.arange(10)+.5)*np.pi/2
    l=np.zeros(10)
    u=np.full(10,np.pi/2)
    for _ in range(64):
        theta=(l+u)/2
        values=1.5*theta+np.arctan(np.tan(theta)[:,None]/a).sum(axis=1)
        l,u=np.where(values<targets,theta,l),np.where(values>=targets,theta,u)
    return np.r_[np.exp(1j*theta),1j]


def params(v):
    return np.exp(v[:9]),np.exp(v[9:18]),np.exp(v[18]),v[19]


def evaluate(v,start):
    a,b,c,h=params(v)
    def stable(z):
        x=z[:,None]
        n=(1+a)*x*x-(1-a)
        d=(1+b)-(1-b)*x*x
        r=z*(z*z-h)*np.prod(n,axis=1)/(c*np.prod(d,axis=1))
        g=1/z+2*z/(z*z-h)+2*z*((1+a)/n+(1-b)/d).sum(axis=1)
        return r,g
    z=start.copy()
    i=np.arange(11)
    signs=1j*(-1.)**i
    for k in range(14):
        r,g=stable(z)
        if max(abs(r-signs))<1e-11:
            break
        z-=(1-signs/r)/g
    if not (max(abs(r-signs))<1e-8 and min(z.imag)>0 and
            min(z[:-1].real)>0 and max(abs(z[-1:].real))<1e-9 and min(np.diff(z.imag))>0):
        raise ArithmeticError
    w=1/g
    w[-1]*=.5
    m0,m2=[2*np.pi*np.imag(np.sum(z**k*w)) for k in (0,2)]
    scale=np.sqrt(3*m2/m0)
    delay=2/z.imag+2*z.imag/(abs(z)**2)
    delay[-1]/=2
    cost=max(sum(delay[j::2]) for j in (0,1))*scale
    return np.array([1e6*(1-m0/(2*scale)),cost]),z

def optimize(D):
    a=np.array([.00254936,.00839845,.02152369,.04820304,.09883783,.18997978,.34536315,.58416753,.86194717])
    z=initial(a)
    v=np.r_[np.log(a),np.log(a),0,0]
    for _ in range(8):
        def test(x):
            try:
                u,_=evaluate(x,z)
                if u[0]<0: raise ArithmeticError
                return np.array([u[0],1-u[1]/D])
            except ArithmeticError:
                return np.array([100.,-100.])
        bounds=[(x-.14,min(0.,x+.14)) for x in v[:18]]+[(v[18]-.22,v[18]+.22),(max(0,v[19]-.12),min(.6,v[19]+.12))]
        opt=minimize(lambda x:test(x)[0],v,method='SLSQP',bounds=bounds,
                     constraints={'type':'ineq','fun':lambda x:test(x)[1]},
                     options={'eps':5.e-6,'maxiter':70,'ftol':1e-9})
        v=opt.x
        u,z=evaluate(v,z)
        print(D,opt.message,opt.nit,u,flush=True)
    print(params(v),flush=True)
    print(z,flush=True)
    return params(v),z


if __name__=='__main__':
    for D in (1600,1640,1680):
        optimize(D)
