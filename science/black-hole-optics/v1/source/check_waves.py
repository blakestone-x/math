"""Independent real-frequency radial integration, G=c=M=1.
No low-frequency expansion is used in the solver. The test fields
are decoupled probes. Run with Python 3, NumPy and SciPy.
"""
import math
import numpy as np
from scipy.integrate import solve_ivp

def transmission(k,Q,spin,ell,maxphase=100,tol=3e-12):
    # Reissner-Nordstrom exteriors. Independent spectator spin 1 potential.
    a = 1+math.sqrt(1-Q*Q)
    c = 2-a
    def ode(y,Z):
        z=math.exp(y)
        r=a+z
        f=z*(r-c)/(r*r)
        dxdy=r*r/(r-c)
        V=f*(ell*(ell+1)/r**2 + (1-spin)*(2/r**3-2*Q**2/r**4))
        return [dxdy*Z[1],dxdy*(V-k*k)*Z[0]]
    Z=solve_ivp(ode,(-43, math.log(maxphase/k-a)),[1.+0j,-1j*k],rtol=tol,atol=tol*0.01,method='DOP853')
    assert Z.success
    w,wx=Z.y[:,-1]
    amp=(w-wx/(1j*k))/2
    if ell==1:
        # Also compare to a centrifugal-tail basis. Overall phase cancels.
        # This is exact only in the flat inverse-square tail.
        r=maxphase/k
        f=1-2/r+Q*Q/r**2
        gp=1+1j/(k*r)
        gp_x=1j*k*gp-1j*f/(k*r*r)
        amp=(w*gp_x-wx*gp)/(2j*k)
    return float(1/abs(amp)**2)

if __name__=="__main__":
    print("M=1 independent s-wave integration. Expected first relative slope = 2 pi.")
    for Q in [0,.8,.98]:
        H=1+math.sqrt(1-Q**2)
        print("Q =",Q,"R_h =",H)
        print(" k             Gamma             Gamma/(4 R_h^2 k^2)       relative slope")
        for k in [1e-2,1e-3,1e-4,1e-5,1e-6]:
            g=transmission(k,Q,0,0)
            scale=g/(4*H**2*k**2)
            L=(scale-1)/k
            print(f" {k:.2e}   {g:.10e}      {scale:13.10f}          {L:.7f}")
        check=transmission(k,Q,0,0,200,1e-12)
        print(" last slope at doubled cutoff:",(check/(4*H**2*k**2)-1)/k)
        assert abs(L-2*math.pi)<.01
    print("Dipole with centrifugal-tail matching, Schwarzschild. Compare to leading 64 k^4 / 9 with M=1.")
    # Multipole tails are longer ranged. Compare two finite cutoffs.
    for k in [1e-3,1e-4,1e-5]:
        vals = [(transmission(k,0,1,1,d)/(64*k**4/9)-1)/k for d in [500,1500]]
        print(" k",k,"slope estimates",vals)
    assert abs(vals[-1]-2*math.pi)<.1
    print("PASS. These are finite-cutoff diagnostics and do not prove an asymptotic law.")
