"""Independent finite-width integration of the two reciprocal lower constructions.
Numerical sanity check only. Python 3, NumPy, SciPy.
"""
from math import sqrt
import numpy as np
from scipy.optimize import root
from scipy.special import expit

TH, TC, v = 2.3, 1.0, 3.1
U = TH*v
V = (TH-TC)*v
k = 1/TC-1/TH
rho = 1/(k*TH)
g = lambda x: expit(x)*expit(-x)
Kv = 9/8*(TH/TC)*(TH-TC)**2*v**3*g(v)
node, wt = np.polynomial.legendre.leggauss(32)
node, wt = (1+node)/2, wt/2


def flux(x, delta):
    """F(x)-F(x+delta) without cancellation at arbitrarily close logits."""
    return np.expm1(delta)*expit(x)*expit(-x-delta)


def integrate(out, i, j, l, y, L, x, diff):
    density = l*L*wt*flux(x,diff)
    iq = np.array([sum(density),sum(y*density)])
    out[i] += iq
    out[j] -= iq


def evaluate(out, target, tol):
    # out stores the net integrals in dy of (1,y) times each current density.
    I, D = out[0,0]/k, out[0,1]/(k*k)
    assert I>0 and D>0
    delta = D/(U*I+D)
    ratio = V*I/(Kv*delta**2)
    assert abs(ratio/target-1)<tol,(ratio,target,tol)
    return abs(ratio/target-1)


def stagger(h,m,a,b,reverse,mirror,factor):
    p,q = min(h,a),min(h,b)
    r = p/q
    e = r/16
    t = e*e*1.e-5*factor
    s = np.array([0,1-e,1-2*e,1.])
    o = np.array([0,e*e,-r*e*e,0])*(-1 if mirror else 1)
    Y = -p/(2+r)
    raw = [(0,1,p,p*(1-e)),(1,3,1,p*(1-e)+Y),
           (0,2,q,q*(1-2*e)),(2,3,1,q*(1-2*e)-Y),
           (2,1,1,Y),(0,3,m,m)]
    if reverse:
        ix = [3,1,2,0]
        raw = [(ix[j],ix[i],l,J) for i,j,l,J in raw]
        s,o = 1-s[ix],-o[ix]
    edges = []
    B = 0.
    for i,j,l,J in raw:
        d = s[j]-s[i]
        assert d>0
        z = (o[i]-o[j])/d
        X = v+(rho+s[i])*z+o[i]
        c = sqrt(2*abs(J)/(l*d*g(X)))
        edges.append((i,j,l,z,d,X,c*np.sign(J)))
        B += sqrt(d/(l*g(X)))*abs(J)**1.5
    def run(scale):
        out = np.zeros((4,2))
        bands = []
        for (i,j,l,z,d,X,c),mul in zip(edges,[*scale,1,1]):
            L = t*c*mul
            dy = node*L
            x = X+(rho+s[i])*dy
            integrate(out, i,j,l,z+dy,abs(L),x,d*dy)
            bands.append(sorted((z,z+L)))
        bands.sort()
        assert all(end < begin for (_,end),(begin,_) in zip(bands,bands[1:]))
        return out
    err = lambda scale: (run(scale)[1:3,:]/(t*t)).ravel()
    res = root(err,[1,1,1,1],tol=1.e-11)
    assert max(abs(res.fun))<1.e-12 and min(res.x)>0
    J0 = m+p*(1-e)+q*(1-2*e)
    return evaluate(run(res.x),J0**3/(g(v)*B*B),1.e-4)


def together(h,m,a,b,reverse,factor):
    H,C=0,3
    i,j = ((2,1) if reverse else (1,2))
    r = min(h-m,b-a)
    edges = [(H,C,m),(i,j,a),((i if reverse else H),(C if reverse else j),r)]
    t = 1.e-7*factor
    def run(z):
        out = np.zeros((4,2))
        co = np.zeros((4,2))
        co[1:3,:] = t*t*np.array(z).reshape(2,2)
        assert min(rho+co[:,1])>0
        def shift(a,y):
            return co[a,0]+y*co[a,1]
        for lead,probe,beg in ((H,i,-3.),(C,j,1.)):
            y = beg+node*2
            x = v+(rho+(lead==C))*y
            integrate(out,lead,probe,1,y,2.,x,shift(probe,y))
        y = node*t
        for u,w,l in edges:
            x = v+rho*y+shift(u,y)
            diff = y+shift(w,y)-shift(u,y)
            integrate(out,u,w,l,y,t,x,diff)
        return out
    err = lambda z: (run(z)[1:3,:]/(t*t)).ravel()
    res = root(err,[0]*4,tol=1.e-11)
    assert max(abs(res.fun))<1.e-12
    return evaluate(run(res.x),m+a+r,.002)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    for factor in (1.,.5,.25):
        errs1,errs2=[],[]
        for row in ((5,2,3,6),(3,1,10,20),(2,2,1,1),(1,1,3,3),(10,2,1,20)):
            for rev in (False,True):
                for mir in (False,True):
                    errs1.append(stagger(*row,rev,mir,factor))
                errs2.append(together(*row,rev,factor))
        print("Width factor",factor)
        print("Staggered",len(errs1),"max relative error",max(errs1))
        print("Simultaneous",len(errs2),"max relative error",max(errs2))
