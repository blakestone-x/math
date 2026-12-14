"""Check the displayed 2799 wall-cap saving bracket by exact rational arithmetic."""
from fractions import Fraction as Q
from math import isqrt

def arctan_box(x,m):
    s=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(m))
    q=s+(-1)**m*x**(2*m+1)/(2*m+1)
    return min(s,q),max(s,q)

def pi_box():
    a,b=arctan_box(Q(1,5),50)
    c,d=arctan_box(Q(1,239),24)
    return 16*a-4*d,16*b-4*c

def sqrt_box(a,D):
    z=isqrt((a*D*D).numerator//(a*D*D).denominator)
    L,U=Q(z,D),Q(z+1,D)
    assert L*L<=a<U*U
    return L,U

if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions must be enabled')
    d=10**25
    p,q=pi_box()
    l,u=sqrt_box(Q(3),d)
    lo=(4*p/(3*u)-1)
    hi=(4*q/(3*l)-1)
    yl=4*p/9-u/3
    yu=4*q/9-l/3
    assert 0<lo<hi and 0<yl<yu
    lower_square=lo*lo/(10*yu)
    upper_square=hi*hi/(10*yl)
    # Round the outer endpoints to the requested displayed decimal grid.
    D=10**12
    L,_=sqrt_box(lower_square,D)
    _,H=sqrt_box(upper_square,D)
    assert L*L<lower_square<upper_square<H*H
    print("Machin and sqrt(3) rational brackets checked")
    print("strict saving bracket numerator",int(D*L),int(D*H),"denominator",D)
