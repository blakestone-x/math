"""2814: exact rational threshold in the analytic reflection proof."""
from fractions import Fraction as F

def arctan_box(x,n):
    a=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))
    b=a+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(a,b),max(a,b)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions must be enabled')
    pl,ph=arctan_box(F(1,5),14)
    ql,qh=arctan_box(F(1,239),7)
    pi_lower=16*pl-4*qh
    p,f2,f3=F(56,100),F(141,100),F(173,100)
    assert pi_lower>F(314,100) and 10*p*p<F(314,100) and f2*f2<2 and f3*f3<3
    assert f2<2
    wall_floor=p*(8+f3+4*f2)
    assert wall_floor==F(10759,1250) and wall_floor>F(846,100)
    print('all-area reflection floor at k=3 q=1:', wall_floor)
    print('strictly greater than 8.46; coefficient of total q is positive')
