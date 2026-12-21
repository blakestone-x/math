"""Three-dimensional unit ball, one energy. Synthetic radial DN checks only.

Construct compact initial A data with exactly N consecutive Laplace zeros.
Recover the logarithmic Schrödinger potential by characteristic integration.
Independently solve the radial equation in Riccati form, with no A data
passed to the forward solver. All reported errors are numerical.
"""
import numpy as np
from scipy.fft import rfft, irfft, next_fast_len
from scipy.integrate import quad
from math import exp


def initial(N):
    # The bumps are translates, so the Laplace transform factors into
    # one bump transform times a polynomial evaluated at exp(-alpha*delta).
    x0,delta,width,scale = 0.78,0.15,0.06,0.05
    roots=np.exp(-delta*(2*np.arange(N)+1))
    coef=np.polynomial.polynomial.polyfromroots(roots)
    coef*=scale/np.max(np.abs(coef))
    assert x0-width>np.log(2.) and x0+N*delta+width<1.3 and delta>2*width
    def values(x):
        a=np.zeros_like(x)
        for j,c in enumerate(coef):
            u=(x-x0-j*delta)/width
            use=np.abs(u)<1
            a[use]+=c*np.exp(1-1/(1-u[use]**2))
        return a
    def laplace(alpha):
        # Product form avoids cancellation at the prescribed zeros.
        bump=width*quad(lambda u:exp(1-1/(1-u*u)-alpha*(x0+width*u)),
                        -1.,1.,epsabs=2e-14,epsrel=2e-14)[0]
        return bump*coef[-1]*np.prod(np.exp(-alpha*delta)-roots)
    return values,laplace


def recover(a, h):
    # At time j*h retain x=0,...,T-j*h. In this backwards characteristic
    # triangle Q(t)=A(t,0) never needs A0 beyond T. No periodic extension.
    # A_t - A_x = A*A. Use composite trapezoids in x including the
    # zero-length integral, then Adams-Bashforth 2 along characteristics.
    a=a.copy()
    q=np.empty_like(a)
    q[0]=a[0]
    old=None
    for i in range(1,len(q)):
        n=len(a)
        size=next_fast_len(2*n-1,real=True)
        conv=h*(irfft(rfft(a,size)**2,size)[:n]-a[0]*a)
        conv[0]=0
        if old is None:
            step=conv[1:]
        else:
            step=1.5*conv[1:]-.5*old[2:]
        a=a[1:]+h*step
        q[i]=a[0]
        old=conv
    return q


def forward(Q,h,ell):
    # m=-y'/y-kappa for y''=(kappa^2+Q)y. Truncate Q beyond T,
    # use m(T)=0, and propagate backward by RK4 with midpoint samples.
    assert (len(Q)-1)%2==0
    alpha=2*np.asarray(ell)+1.
    m=np.zeros_like(alpha)
    def rhs(p,z):
        return z-p*(alpha+p)
    for j in range(len(Q)-1,1,-2):
        a=rhs(m,Q[j])
        b=rhs(m+h*a,Q[j-1])
        c=rhs(m+h*b,Q[j-1])
        d=rhs(m+2*h*c,Q[j-2])
        m+=h/3*(a+2*b+2*c+d)
    return m


def run():
    for N in (2,3):
        values,laplace=initial(N)
        ell=np.arange(N+3)
        target=np.array([laplace(2*l+1) for l in ell])
        assert np.max(abs(target[:N]))<1e-16 and np.min(abs(target[N:]))>1.e-8
        print(f'N={N}, predicted first visible shift {target[N]:.8e}')
        errors=[]
        print('steps/unit   max hidden shift   max all errors   first visible shift')
        for steps in (400,800,1200):
            h=1./steps
            t=np.arange(6*steps+1)*h
            A=values(t)
            Q=recover(A,h)
            shifts=forward(Q,h,ell)
            hidden=max(abs(shifts[:N]))
            errors.append(max(abs(shifts-target)))
            print(f'{steps}  {hidden:.4e}  {errors[-1]:.4e}  {shifts[N]:.8e}')
        assert errors[0]>errors[1]>errors[2] and errors[-1]<8.e-12
        assert 2.<errors[1]/errors[2]<2.5
        assert max(abs(Q[t<=np.log(2.)]))<1.e-13
        amplitude=np.max(np.abs(Q)*np.exp(2*t))
        cutoff=np.max(abs(forward(Q[:4*steps+1],h,ell)-shifts))
        raw=forward(A,h,ell)[0]
        print(f'Peak sampled |q| {amplitude:.6f}. Cutoff 4 vs 6, max change {cutoff:.3e}.')
        print(f'Omitting nonlinear correction gives monopole shift {raw:.5e}.')
        assert .15<amplitude<.8 and cutoff<1e-12 and abs(raw)>1.e-7
    print('Floating-point simulation only. No certified finite or infinite-tail errors.')


if __name__=='__main__':
    run()
