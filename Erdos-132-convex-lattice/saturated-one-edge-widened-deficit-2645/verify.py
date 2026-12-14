from fractions import Fraction as F
from math import comb

def positive_bernstein(coeff,lo,hi):
    b=[sum(coeff[j]*comb(j,i)*lo**(j-i)*(hi-lo)**i
           for j in range(i,4)) for i in range(4)]
    return [sum(b[i]*F(comb(k,i),comb(3,i)) for i in range(k+1))
            for k in range(4)]

def row(k,D,lam,B,C,M,ber_min):
    sd=D-1
    p=D*D-1
    delta=lam*p
    c=(D+1)*(1-D*lam)
    P0=c/C
    K=4*(1-B*B)
    assert D>1 and delta>0 and lam<1
    assert D*D<2*(1-delta) and lam*(D+1)<3-D
    assert 1-delta > 1/(4*B*B)
    assert (P0+delta/P0)/2<B
    assert C*C*(1-B*B)>1 and C>=1 and C*(1-c)<1 and delta<c
    assert c*M>1 and K>M
    assert F(17,10)**2<3
    assert (F(17,10)-sd)/(D+1)>lam and delta<F(7,10)
    assert D<F(6,5) and 2*sd/(D+1)<1-lam
    assert 1-3*lam<0  # derivative 1−lambda*(2D+1) for D>=1
    coeff=[F(1),C+K-2-M*C,1+C*(K-2)-M,C]
    vals=[v for j in range(32)for v in
          positive_bernstein(coeff,F(j,32),F(j+1,32))]
    assert len(vals)==128 and min(vals)==ber_min>0
    print(f"k >= {k}: D < {D}, deficit <= {lam}; c0={c}, P0={P0}, c0*M={c*M}.")
    print(f"128 exact Bernstein coefficients strictly positive, min={min(vals)}.")

def projective():
    assert F(407,288)**2<2
    assert F(169,144)==4-2*F(407,288)
    z=8*F(250,263)**2-5
    assert z>0 and z*z<5
    print("Four-/five-component projective direction bounds: exact endpoint checks pass.")

if __name__=="__main__":
    if not __debug__: raise RuntimeError("assertions must be enabled")
    projective()
    row(4,F(13,12),F(49,64),F(27,50),F(6,5),F(563,200),F(17629,4800000))
    row(5,F(263,250),F(79,100),F(523,1000),F(20,17),F(289,100),F(14407,4080000))
