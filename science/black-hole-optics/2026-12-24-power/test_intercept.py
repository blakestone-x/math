"""Synthetic conformal shell with identical Maxwell optics and known inner scale.
No claim that a nonnegative Einstein--Vlasov source realizes this profile.
"""
from math import exp,log,sqrt
from scipy.integrate import solve_ivp
from scipy.optimize import brentq
import test_power as base

C=.75
MU=base.MU
LOGC=log(C)
def extra(r,f,lo,hi):
    # phi=log(Omega), t=log r, y=(t-log lo)/log(hi/lo).
    # (R''/R-r''/r) = 2 f phi_t/r^3 + f^2/r^2 (phi_t+phi_tt+phi_t^2).
    if r<=lo:
        return f*(2/r**3+C*C*MU*MU)
    if r>=hi:
        return f*(2/r**3+MU*MU)
    length=log(hi/lo)
    y=log(r/lo)/length
    if y<=0:
        return f*(2/r**3+C*C*MU*MU)
    if y>=1:
        return f*(2/r**3+MU*MU)
    d=1/y-1/(1-y)
    a=exp(-abs(d))
    s=1/(1+a) if d>=0 else a/(1+a)
    g=a/(1+a)**2
    dy=-1/y**2-1/(1-y)**2
    dyy=2/y**3-2/(1-y)**3
    p=LOGC*g*dy/length
    pp=LOGC*g*(dyy+(1-2*s)*dy**2)/length**2
    return f*(2*(1+p)/r**3+f*(p+pp+p*p)/r**2+MU**2*exp(2*LOGC*s))

def transmission(K,shift,lo,hi,D=5.,tol=2e-10,raw=False):
    assert 2.1<lo<hi<D
    om2=K/27+shift
    om=sqrt(om2)
    # Inner metric is a constant rescaling. The scalar mass term changes.
    keep=base.MU
    try:
        base.MU=C*MU
        initial=base.horizon(K,om,1,.012,84)
    finally:
        base.MU=keep
    def rhs(s,Y):
        w=exp(s)
        r=2*(1+w)
        f=w/(1+w)
        return r*Y[1],r*(K*f/r**2+extra(r,f,lo,hi)-om2)*Y[0]
    sol=solve_ivp(rhs,(log(.012),log(D/2-1)),initial,method="DOP853",rtol=tol,atol=.02*tol)
    assert sol.success
    u,v=sol.y[:,-1]
    f=1-2/D
    B=K/D**2
    Q=om2-f*B
    Qx=-f*(2/D**2*B+f*(-2*K/D**3))
    p=sqrt(Q)
    if raw: Qx=0.
    z=1j*(v+Qx*u/(4*Q))/p
    assert abs(p*(abs(u+z)**2-abs(u-z)**2)/(4*om)-1)<1e-7
    return 1-abs((u-z)/(u+z))**2

# One massive channel. Reference is a computed massless vacuum, Up=1.
def half(l,reference=False,inside=False,raw=False,label="normal"):
    K=l*(l+1)
    if reference:
        keep=base.MU
        try:
            base.MU=0.
            z=brentq(lambda v:base.transmission(K,v,1,10.,.012,84,2e-10)[0]-.5,-.33,.46)
        finally:base.MU=keep
        return K+27*z
    a,b=(2.21,2.8) if inside else (3.45,4.92)
    if label=='wide':a,b=4.,8.
    return K/27+brentq(lambda v:transmission(K,v,a,b,D=10. if label=='wide' else 5.,raw=raw)-.5,-.33,.46)
def fit(A,B):
    slope=(B[1]-B[0])/(A[1]-A[0])
    intercept=B[0]-slope*A[0]
    return slope,intercept/(9*MU**2*slope)
if __name__=='__main__':
    degrees=[24,48,96,192,384]
    A=[half(l,True) for l in degrees]
    print("Peak for audit only",1/27,"true horizon ratio",C**2)
    print("model     l1  l2      estimated U_p      estimated area ratio")
    for label,inside,raw in [('wide',False,False),('normal',False,False),('plane',False,True),('inside',True,False)]:
        B=[half(l,False,inside,raw,label) for l in degrees]
        errors=[]
        for j,l in enumerate(degrees[1:]):
            u,a=fit(A[j:j+2],B[j:j+2])
            print("%-8s %3d %3d  % .12f   % .9f"%(label,degrees[j],l,u,a),flush=True)
            errors.append(abs(a-C**2))
        if label=="normal":
            assert errors[-1]<.015
            print('Earlier miss of initial 0.015 target at degrees 96,192:',errors[2])
        elif label=='wide':
            assert errors[-1]<.015 and abs(u-1/27)<1e-6
        elif label=='inside':
            print('Earlier 96,192 pair also missed 0.015 in the inside control')
            assert abs(a-1)<.015 and errors[-1]>.4
        else:
            print("Plane control (finite degree only), max absolute error %.5f"%max(errors))
    print("Passed point checks for the scale and disconnected-vacuum obstruction")
