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

def transmission(K,shift,lo,hi,D=14.,tol=2e-10):
    assert 2.1<lo<hi<D
    om2=K/27+shift
    om=sqrt(om2)
    # Inner metric is a constant rescaling. The scalar mass term changes.
    keep=base.MU
    try:
        base.MU=C*MU
        initial=base.horizon(K,om,1,.04,60)
    finally:
        base.MU=keep
    def rhs(s,Y):
        w=exp(s)
        r=2*(1+w)
        f=w/(1+w)
        return r*Y[1],r*(K*f/r**2+extra(r,f,lo,hi)-om2)*Y[0]
    sol=solve_ivp(rhs,(log(.04),log(D/2-1)),initial,method="DOP853",rtol=tol,atol=.02*tol)
    assert sol.success
    u,v=sol.y[:,-1]
    f=1-2/D
    B=K/D**2+2/D**3+MU**2
    Q=om2-f*B
    Qx=-f*(2/D**2*B+f*(-2*K/D**3-6/D**4))
    p=sqrt(Q)
    z=1j*(v+Qx*u/(4*Q))/p
    assert abs(p*(abs(u+z)**2-abs(u-z)**2)/(4*om)-1)<1e-7
    return 1-abs((u-z)/(u+z))**2

if __name__=="__main__":
    target=(2/27+C*C*MU**2)/3
    print("Synthetic conformal shell C=%.3f, predicted shift %.9f, area ratio %.6f"%(C,target,C*C))
    print("ell    shell 4..8    shell 6..11     area ratio 1     area ratio 2")
    for ell in (12,24,48,96):
        K=ell*(ell+1)
        z0,z1,ref,defect=base.pair(ell,14.,.04,60,2e-10)
        shifts=[brentq(lambda v:transmission(K,v,a,b)-.5,-.2,.4,xtol=1e-11)-z0
                   for a,b in [(4.,8.),(6.,11.)]]
        # Remove the common Schwarzschild term at the peak; V_p=(2/27+mu^2 C^2)/3.
        ratios=[(d-2/81)/(ref-2/81) for d in shifts]
        print("%3d   %.10f   %.10f   %.10f     %.10f"%(ell,*shifts,*ratios),flush=True)
    assert max(abs(d-target) for d in shifts)<5e-5
    assert max(abs(z-C*C) for z in ratios)<5e-4
