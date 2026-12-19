"""Independent nonrigorous numerical verification. Not used in certificates."""
import numpy as np
from scipy.optimize import brentq
from scipy.special import expit
from scipy.integrate import quad


def heat():
    v,a,b,d,e=1.51406771,1.19472883,.87075601,1.65638981,.52779851
    c = np.array([v,a,d,v])
    t = np.array([.5,b,e,1.])
    lam=.05937004
    p = np.array([v*(1-2*lam),.23701319,1.16290594,0.])
    q = np.array([-lam,.08795121,-.09217188,0.])
    pairs = ((0,2),(1,3),(0,3),(2,1),(0,1),(2,3))
    def reward(x,index):
        y = c+t*x
        # Use symmetry on the deep negative half to avoid cancellation.
        f = expit(-y) if x>-2 else -expit(y)
        price = p+q*x
        vals = [max(0.,(price[i]-price[j])*(f[i]-f[j])) for i,j in pairs]
        return (max(sum(vals[2*k:2*k+2]) for k in range(3))
                if index<0 else sum(vals[2*index:2*index+2]))
    def integral(lo,hi,index):
        mesh = np.linspace(lo,hi,1+2*(hi-lo))
        return sum(quad(lambda x:reward(x,index),l,h,epsabs=1.e-13,
                          epsrel=1.e-13,limit=500)[0] for l,h in zip(mesh[:-1],mesh[1:]))
    root = brentq(lambda u:np.logaddexp(0.,-u)-u*expit(-u),.1,5.,xtol=1.e-15)
    P0 = root*np.logaddexp(0.,-root)
    Q0 = 2*P0+3*quad(lambda x:x*expit(-x-root),0.,np.inf,epsabs=1.e-14)[0]
    left,right = integral(-102,8,-1),integral(8,102,-1)
    dual = lam*Q0+left+right
    split = lam*Q0+max(left+integral(8,102,1),integral(-102,8,0)+right)
    def moments(pair,l,h):
        i,j = pair
        def density(x):
            f = expit(-c-t*x) if x>-2 else -expit(c+t*x)
            return f[i]-f[j]
        return np.array([quad(lambda x:x**k*density(x),l,h,epsabs=1.e-14)[0] for k in (0,1)])
    z = .18118577
    target = moments(pairs[3],1.34612,5.14032054)*.999999
    for pair,lo,hi in [(pairs[0],-5.22332418,-5.12224148),(pairs[1],-2.69484831,-2.47083078)]:
        low = moments(pair,-42,lo)
        high = moments(pair,hi,z)+moments(pair,16.835,42)
        w = np.linalg.solve(np.column_stack([low,high]),target)
        print("contacts",pair,w)
        assert 0<min(w) and max(w)<1.
    direct = moments(pairs[2],z,16.83)
    trim = moments(pairs[2],16.83,16.835)
    energy = np.array([2*v,1.])
    theta = (Q0-energy@(target+direct))/(energy@trim)
    P = v*(target+direct+trim*theta)[0]
    print("trim",theta,"primal",P,"split",split,"dual",dual)
    assert .957<theta<.959 and .37038071<P<.37038072
    assert split<.37036542<P<dual<.37038140



if __name__ == "__main__":
    heat()
