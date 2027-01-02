# Numerical sanity check only, not proof. Requires NumPy/SciPy.
import numpy as np
from scipy.special import hankel1e,hankel2e
from scipy.optimize import root, brentq
from math import pi
def phase(t,nu):
    b=np.sqrt(nu**2-.25)
    return np.sqrt(t*t-b*b)+b*np.arcsin(b/t)-pi*nu/2-pi/4
def center(t,nu,h):
    p2=t*t-(nu*nu-.25)
    return t-1j*np.log(4*h*h*p2)/(2*np.sqrt(p2)/t)
def scaled(z,nu,sgn):
    # Stable oscillatory forward recurrence away from angular turning point.
    # Half-integer base is exact; integer base is SciPy order 0/1.
    if nu==int(nu):
        H=hankel1e if sgn==1 else hankel2e
        prev,curr=H(0,z),H(1,z)
        j=1.
    else:
        prev=np.sqrt(2/(pi*z))
        curr=(-sgn*1j)*prev
        j=.5
    while j<nu:
        prev,curr=curr,2*j/z*curr-prev
        j+=1
    nxt=2*nu/z*curr-prev
    return curr,nu-z*nxt/curr
def logs(z,nu,sgn):
    return scaled(z,nu,sgn)[1]
def fun(s,nu,h):
    k=np.sqrt(s*s+1j/h**2)
    Dp=logs(s,nu,1)-logs(k,nu,1)
    Dm=logs(s,nu,-1)-logs(k,nu,1)
    # Relative matching equation, both factors remain finite.
    return scaled(s,nu,1)[0]/scaled(s,nu,-1)[0]*np.exp(2j*s)*Dp/(-Dm)-1
for h,K in [(0.005,1400),(0.002,4000),(0.001,10000)]:
    errors=[]; residuals=[]; imags=[]; max_re=0
    for nu in [int(f*K)+shift for shift in (0,.5) for f in (.13,.20,.24)]:
        for f in [1.05,1.3,1.8]:
            j=round((phase(f*K,nu)-pi/4)/pi)
            t=brentq(lambda t: phase(t,nu)-pi*j-pi/4,.95*K,2*K)
            s0=center(t,nu,h)
            def F(d):
                z=fun(s0+d[0]+1j*d[1],nu,h)
                return [z.real,z.imag]
            ans=root(F,[0.,0.],tol=1e-10)
            s=s0+complex(*ans.x)
            E=h*h*s*s+1j
            err=abs(s-s0); res=abs(fun(s,nu,h))
            assert err<.1 and res<2e-7, (h,K,nu,f,s0,s,ans)
            assert .5<E.imag<1 and E.real>0,(h,K,nu,E)
            errors.append(err); residuals.append(res); imags.append(E.imag)
    print('h=%g K=%d roots=%d max-center-error=%.3g max-matching-residual=%.3g ImE=[%.5f,%.5f]'%(h,K,len(errors),max(errors),max(residuals),min(imags),max(imags)))
