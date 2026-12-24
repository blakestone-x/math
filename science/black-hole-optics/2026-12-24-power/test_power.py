"""Stationary Schwarzschild absorption test using a local WKB port.

Schwarzschild mass 1, unshifted k^2=l(l+1). The radial coordinate is
w=r/2-1. Use a horizon power series followed by independent numerical
propagation to the port. No barrier formula is used to compute transmission.
"""
from math import sqrt, log, exp
from scipy.optimize import brentq
from scipy.integrate import solve_ivp

MU=.61
TOP=1/27
EXPECTED=(MU**2+2/27)/3

def horizon(k2,om,kg,w0,order):
    # u=exp(-i om x) H(w), dx/dlog(w)=r. With D=w*d/dw, H obeys
    # (1+w)^2 D²H - [w(1+w)+4i om(1+w)^3] DH
    #   - [k² w(1+w) + kg*(w+4 mu² w(1+w)^3)] H=0.
    a=(1,2,1,0,0)
    b=(4j*om,1+12j*om,1+12j*om,4j*om,0)
    m=kg*4*MU**2
    c=(0,k2+kg+m,k2+3*m,3*m,m)
    h=[1.+0j]
    for n in range(1,order+1):
        z=sum((a[j]*(n-j)**2-b[j]*(n-j)-c[j])*h[n-j] for j in range(1,min(n,4)+1))
        h.append(-z/(n*(n-4j*om)))
    H=sum(h[n]*w0**n for n in range(order+1))
    DH=sum(n*h[n]*w0**n for n in range(order+1))
    # Suppress a common phase. The ingoing horizon current has magnitude om.
    assert abs(h[-1])*w0**order<1e-20
    return H,DH/(2+2*w0)-1j*om*H

def transmission(k2,shift,kg,rD,w0,order,tol):
    om2=k2*TOP+shift
    om=sqrt(om2)
    def propagate(s,Y):
        w=exp(s)
        r=2*(1+w)
        u,v=Y
        return r*v,(2*w*(k2/r**2+kg*(2/r**3+MU**2))-r*om2)*u
    sol=solve_ivp(propagate,(log(w0),log(rD/2-1)),horizon(k2,om,kg,w0,order),
                  rtol=tol,atol=tol*.02,method="DOP853")
    assert sol.success
    u,v=sol.y[:,-1]
    # At the port, unit-current basis vectors are p^(-1/2)(1,-p'/(2p) +/- i*p).
    r=rD
    f=1-2/r
    B=k2/r**2+kg*(2/r**3+MU**2)
    Q=om2-f*B
    Qx=-f*(2/r**2*B+f*(-2*k2/r**3-kg*6/r**4))
    p=sqrt(Q)
    z=1j*(v+Qx*u/(4*Q))/p
    P_in=p*abs(u+z)**2/4
    P_out=p*abs(u-z)**2/4
    defect=abs((P_in-P_out)/om-1)
    return 1-P_out/P_in,defect

def pair(ell,rD,w0,order,tol):
    K=ell*(ell+1)
    errors=[]
    def find(kg):
        def g(z):
            T,d=transmission(K,z,kg,rD,w0,order,tol)
            errors.append(d)
            return T-.5
        return brentq(g,-.36,.5,xtol=1e-11)
    z0,z1=find(0),find(1)
    return z0,z1,z1-z0,max(errors)

if __name__=="__main__":
    print("M=1 mu=%.2f  V_KG(3)=%.10f"%(MU,EXPECTED))
    print("ell rD      EM shift       KG shift       difference   abs error   max flux defect")
    shifts=[]
    for ell,rD,w0,order,tol in [(ell,10,.04,60,3e-10) for ell in (12,24,48,96)]+[(96,10,.017,72,6e-12),(96,14,.04,60,3e-10)]:
        z0,z1,shift,defect=pair(ell,rD,w0,order,tol)
        shifts.append(shift)
        print("%3d %2d  % .10f  % .10f  % .10f  %.3g    %.3g"%(ell,rD,z0,z1,shift,abs(shift-EXPECTED),defect),flush=True)
        assert defect<1e-6
    assert abs(shifts[3]-shifts[4])<1e-7
    assert abs(shifts[3]-EXPECTED)<2e-4
    assert abs(shifts[-1]-EXPECTED)<2e-4
    assert abs(shifts[3]-EXPECTED)<abs(shifts[0]-EXPECTED)
