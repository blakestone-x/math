"""Compare each complex amplitude with the polynomials, including the sign of Q."""
import numpy as np
from gates import factor,rotation


def check(y):
    err=0
    for j in (1,2):
        al,poles=factor(j,y/j)
        # Test the dimensionless interval [-1,1] exactly as passed to the code.
        x=np.r_[-5.,-.5,0.,.21,2.,10.,1.-2*np.exp(-y/j),1.+np.exp(-y/j)]
        q=x+1.-1.
        typ,phase,n,_=rotation(x,[-1.,1.],j,y)
        assert n==len(poles)
        z=q.astype(np.longdouble)
        t=al.astype(np.longdouble)
        P=z*z*np.prod((1+t)*(z[:,None]**2-1)+2*t,axis=1)
        Q=np.prod((1-t)*(1-z[:,None]**2)+2*t,axis=1)
        delta=np.prod(1+t)*np.prod(z[:,None]-poles.astype(np.clongdouble),axis=1)
        err=max(err,max(abs(P/delta-typ.real*phase)),max(abs(Q/delta-typ.imag*phase)))
    print(y,'maximum absolute complex entry discrepancy',format(err,'.3g'))
    # Rounding a pole near the real line costs O(machine epsilon / pole height).
    assert err<1.e-4


if __name__=='__main__':
    for y in (16,18,20,22,24):
        check(y)
