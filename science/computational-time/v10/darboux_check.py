"""Check a positive-energy radial example, including three Darboux steps.
The half-line is truncated at T. Compare against a second frequency using
the same physical potential. These are diagnostics without certified errors.
"""
import numpy as np
from scipy.interpolate import CubicSpline
from radial_check import initial, recover, forward

def strip(E,t,L,nmax):
    # Reference B=-f'/f=j+beta has beta'=2j beta+beta^2-V.
    # Vnew=V+2 beta', so the z^j term vanishes.
    V=np.zeros(nmax+1)
    V[1]=-E
    ref=[]
    n=np.arange(nmax+1)
    for j in range(1,L+1):
        beta=np.zeros_like(V)
        for l in range(1,len(V)):
            beta[l]=(V[l]-beta[1:l]@beta[l-1:0:-1])/(2*(l+j))
        ref.append(j+np.polynomial.polynomial.polyval(np.exp(-2*t),beta))
        V=V-4*n*beta
        assert max(abs(V[:j+1]))<1.e-15
    return ref,np.polynomial.polynomial.polyval(np.exp(-2*t),V)

def restore(t,dv,ref):
    for B in ref[::-1]:
        h=t[1]-t[0]
        mid=(t[1:]+t[:-1])/2
        vm,bm=CubicSpline(t,dv)(mid),CubicSpline(t,B)(mid)
        p=np.zeros_like(t)
        for i in range(len(t)-1):
            x=p[i]
            a=dv[i]-x*(2*B[i]+x)
            y=x+h*a/2
            b=vm[i]-y*(2*bm[i]+y)
            y=x+h*b/2
            c=vm[i]-y*(2*bm[i]+y)
            y=x+h*c
            d=dv[i+1]-y*(2*B[i+1]+y)
            p[i+1]=x+h/6*(a+2*b+2*c+d)
        dv=-dv+2*p*(2*B+p)
    return dv

def run():
    E=0.8
    # Initially cancel ell=0,1. kappa=2.5 is the first untuned mode.
    A,_=initial(2)
    print('3D, E=.8, three Darboux steps, first two levels tuned.')
    print('steps/unit   hidden max   degree 2   monopole at E=1.8    sampled sup    monopole at cutoff 6')
    errors=[]
    for n in (240,480,800):
        t=np.arange(10*n+1)/n
        ref,V=strip(E,t,3,30)
        ref2,V2=strip(E,t,3,20)
        assert max(abs(V2-V))<1.e-14 and np.max(np.abs(np.array(ref)-ref2))<1.e-14
        V=V[:5*n+1]
        F=V.copy()
        for _ in range(2):
            F+=V-recover(F,1/n)
        base=recover(F,1/n)
        assert np.max(abs(base-V))<1.e-14
        raw=recover(F+A(t[:len(F)]),1/n)-base
        delta=restore(t,np.pad(raw,(0,len(t)-len(F))),ref)
        def shifts(e):
            free=-e*np.exp(-2*t)
            return forward(free+delta,1/n,[0,1,2])-forward(free,1/n,[0,1,2])
        y=shifts(E)
        second=shifts(E+1)[0]
        short=6*n+1
        v=-E*np.exp(-2*t[:short])
        bias=forward(v+delta[:short],1/n,[0])[0]-forward(v,1/n,[0])[0]
        peak=np.max(abs(delta)*np.exp(2*t))
        print(n,f'{max(abs(y[:2])):.4e}  {y[2]:.6e}  {second:.6e}  {peak:.6f}  {bias:.5e}')
        errors.append(max(abs(y[:2])))
        assert 0.1<peak<1.
    assert min(abs(second),abs(bias))>100*errors[-1]
    assert errors[-1]<1.e-9 and errors[-1]<errors[0]/4
    assert abs(y[2])>20*errors[-1]
    print('The first frequency is tuned. The other calculation uses the same contrast q.')
if __name__=='__main__':
    run()
