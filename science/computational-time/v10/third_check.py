"""A radial ODE test of the second-order ambiguity and the third-order signal."""
import numpy as np
from math import pi, sin, cos
from numpy.polynomial import Polynomial as Poly
from scipy.integrate import quad, solve_ivp

def mean(f):
    return quad(lambda x:2*sin(pi*x)**2*f(x),0.,1.,epsabs=1.e-14)[0]

def build(amplitude):
    # eta = phi*p. Weighted orthogonality and Dirichlet-energy identity become
    # 2 E[p] + E[p'^2] = 0 with probability density 2 sin²(pi r).
    x = Poly([0.,1.])
    psi = (1-x*x)**4
    v = amplitude*psi*(x*x-mean(psi*x*x)/mean(psi))
    vp,dp = v.deriv(),psi.deriv()
    a,b,c = mean(dp*dp), 2*(mean(psi)+mean(vp*dp)), mean(vp*vp)+2*mean(v)
    coef = -2*c/(b+(b*b-4*a*c)**.5)
    p=v+coef*psi
    assert abs(2*mean(p)+mean(p.deriv()**2))<1e-12
    p1,p2=p.deriv(),p.deriv(2)
    def weight(x):
        if x<1e-8: return 1.-3*p2(0.)
        if 1.-x<1e-8: return 1.
        return 1.-p2(x)-2*pi*cos(pi*x)/sin(pi*x)*p1(x)
    return weight

def derivatives(w):
    # y=r*u, normalized by y'(0)=pi. Solve for coefficients of (lambda-pi²)^j.
    def rhs(r,y):
        a=y[0::2]
        b=y[1::2]
        out=np.empty(8)
        out[0::2]=b
        out[1::2]=-(pi*pi)*a
        out[3::2]-=w(r)*a[:-1]
        return out
    sol=solve_ivp(rhs,[0.,1.],[0.,pi,0.,0.,0.,0.,0.,0.],method='DOP853',
                  rtol=1.e-13,atol=1.e-15,max_step=.012)
    assert sol.success
    y=sol.y[:,-1]
    # Expand y(1+t,pi²+c1*t+c2*t²+c3*t³)=0.
    a,b=y[0::2],y[1::2]
    assert abs(a[0])<1e-12
    c1=-b[0]/a[1]
    c2=-(a[2]*c1**2+b[1]*c1)/a[1]
    c3=-(2*a[2]*c1*c2+a[3]*c1**3+b[1]*c2+b[2]*c1**2
          -pi*pi*a[1]*c1/2-pi*pi*b[0]/6)/a[1]
    return np.array([c1,2*c2,6*c3])

def main():
    ref=derivatives(lambda x:1.)
    assert np.max(abs(ref-pi*pi*np.array([-2,6,-24])))<1.e-8
    print('3D ball, amplitude, sampled min/max w, derivative orders 1, 2, 3 vs radius')
    for a in [0.,.04,-.05,.06]:
        w=build(a)
        vals=np.array([w(x) for x in np.linspace(0.,1.,2001)])
        y=derivatives(w)
        print(f'{a:.2f} {vals.min():.6f} {vals.max():.6f}',*[f'{z:.9f}' for z in y])
        assert vals.min()>.25 and max(abs(y[:2]-ref[:2]))<1.e-8
        if a: assert abs(y[2]-ref[2])>.01
    print('Radial derivative comparison only. Full shape equality relies on the proof.')

if __name__=='__main__':
    main()
