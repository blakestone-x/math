"""Floating-point cross-check of the orbit, noise coefficients and physical estimates."""
import numpy as np
from scipy.integrate import solve_ivp
from scipy.special import expit
from scipy.optimize import root
from math import pi
def signal(y,N,detuning=6.01):
    m=2+y[...,0]
    T=np.sqrt(1+(2*y[...,1]-4*y[...,0]-y[...,0]**2)/(pi*pi/3))
    s=expit(-8)*expit(8)
    E,weight=np.polynomial.legendre.leggauss(N)
    c=np.array([0,2,10,-10])
    w=np.array([.00917,.00342,1.,1.])
    E=(c[:,None]+E*.1*w[:,None]).ravel()
    w=(w[:,None]*weight/(2*s)).ravel()
    E0=E[None,:]
    T=T[...,None];m=m[...,None]
    L=expit(-(E+detuning)/2)
    fA=expit(-(m+E0)/T)
    fB=expit((m-E0)/T)
    outer=w*(abs(E)<5)
    inner=w-outer
    a=(fA-L)*outer
    d=(fA-fB)*inner
    field=np.stack([np.sum(a+d,axis=1), -a@E],1)
    g=fA*(1-fA)
    dy=(m+E)*g/((pi*pi/3)*T**3)
    dx=-g/T-m*dy
    s1=(outer+2*inner)
    s2=-outer*E
    J=np.stack([dx@s1,dy@s1,dx@s2,dy@s2],1).reshape(-1,2,2)
    ext=.5*outer*(g+L*(1-L))
    ixx=2*g@inner
    exx=ext@np.ones(len(E))
    exy=-ext@E
    eyy=ext@(E*E)
    U=-s*.2*np.stack([dx@outer,dy@outer,(dx*E)@outer,(dy*E)@outer],1).reshape(-1,2,2)
    current=-s*.2*a.sum(axis=1)
    return field,J,np.array([exx,exy,eyy,ixx]).T,U,current


def integrate(start, length, n):
    def augmented(t,r):
        f,J,*_=signal(r[:2][None,:],n)
        return np.r_[f[0],(J[0]@r[2:].reshape(2,2)).ravel()]
    result=solve_ivp(augmented,[0,length],np.r_[start,np.eye(2).ravel()],method='DOP853',
                     rtol=1e-12,atol=2e-14,dense_output=True)
    assert result.success
    return result

def cycle(n):
    def shoot(y):
        a=[y[0],.0014575236]
        return integrate(a,y[1],n).y[:2,-1]-a
    y=root(shoot,[.03558,3.51232],tol=1e-10).x
    assert np.linalg.norm(shoot(y))<1e-10
    period=y[1]
    sol=integrate([y[0],.0014575236],period,n)
    N=2048
    t=np.arange(N+1)*period/N
    orbit=sol.sol(t).T
    F,J,Q,U,current=signal(orbit[:,:2],n)
    monodromy=orbit[-1,2:].reshape(2,2)
    ev,p=np.linalg.eig(monodromy.T)
    idx=np.argmin(abs(ev-1))
    assert abs(ev[idx]-1)<1e-9
    z0=p[:,idx]
    z0=z0/(z0@F[0])
    fundamental=orbit[:,2:].reshape(-1,2,2)
    z=np.array([np.linalg.solve(A.T,z0) for A in fundamental])
    assert np.max(abs((z*F).sum(1)-1))<1e-8
    total=(z[:,0]**2*(Q[:,0]+Q[:,3])+2*z[:,0]*z[:,1]*Q[:,1]+z[:,1]**2*Q[:,2])
    internal=z[:,0]**2*Q[:,3]
    variance=total[:-1].mean()/period
    print('Gauss order',n)
    print('phase coefficient  exterior %.7f  interior %.7f  total %.7f' %
          ((total-internal)[:-1].mean()/period,internal[:-1].mean()/period,variance))
    # Normal propagation from the moving-frame fundamental matrix.
    d=orbit[:,:2]-[.00197,.00146]
    den=d[:,0]*F[:,1]-d[:,1]*F[:,0]
    radial=np.stack((F[:,1],-F[:,0]),axis=1)/den[:,None]
    growth=np.einsum('ij,ijk,k->i',radial,fundamental,d[0])
    q=(radial[:,0]**2*(Q[:,0]+Q[:,3])+2*radial[:,0]*radial[:,1]*Q[:,1]+radial[:,1]**2*Q[:,2])
    q=q/growth**2
    drive=np.r_[0,np.cumsum((q[:-1]+q[1:])*period/(2*N))]
    v0=drive[-1]/(growth[-1]**-2-1)
    var=growth*growth*(v0+drive)
    print('maximum radial coefficient %.5f' % np.max(var))
    P=period/(.2*expit(-8)*expit(8))
    ell=np.linalg.solve(U.swapaxes(1,2),z[...,None])[...,0]/period
    print('sampled peak phase sensitivity %.3f' % np.max(np.sum(abs(ell),1)))
    return P,variance,np.max(var),np.ptp(current)

def estimates():
    kB=1.380649e-23
    planck=6.62607015e-34
    elementary=1.602176634e-19
    P,V,R,A=cycle(8)
    p,v,r,a=cycle(14)
    assert max(abs(P/p-1),abs(V/v-1),abs(R/r-1),abs(A/a-1))<1e-7
    print('period in flux units %.6f' % p)
    print('one channel and energy unit kB x 1 K')
    print('maximum frequency for 0.01 cycle phase RMS, Hz %.8f' % (kB/planck/(P*V*1e4)))
    print('maximum frequency for 0.10 relative radial RMS, Hz %.8f' % (kB/planck/(P*R*100)))
    print('minimum mode count for both criteria at 1 kHz',int(np.ceil(1000*P*max(V*1e4,R*100)*planck/kB)))
    print('amplitude, peak to peak fA per mode %.7f' % (a*elementary*kB/planck*1e15))
    print('dc bias mV %.8f' % (12.02*kB/elementary*1e3))
    print('model quality factor times frequency Hz %.6f' % (kB/(2*pi*V*P*planck)))
    print('experimental screening interval for 1024 complete cycles')
    print('scaled mean square [%.4f, %.4f]' % (296*(1-2*np.sqrt(6/1024)),311*(1+2*np.sqrt(6/1024)+12/1024)))

if __name__=='__main__':
    estimates()
