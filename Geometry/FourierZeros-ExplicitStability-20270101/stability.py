"""Extra interval margins for the explicit stability estimate.

Run with Python 3.10+ after the checks in the global comparison.
"""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/
                     'FourierZeros-GlobalComparison-20270101'))
from constants import *
from harmonics import cf
if not __debug__:raise SystemExit("Use assertions.")

def guards():
    # tau is an upper allowance for a constant shift of the tested transform.
    delta=I(42)/10**11
    eps=I(7)/10**10
    kmin=k-delta
    above(kmin,383,100)
    below(2*pi/kmin,164,100)
    below(I(164)/100*delta,7,10**10)
    below(4*pi/(kmin*I(3).sqrt()),19,10)
    c=(2+I(2).sqrt())/4
    for s in [I(6)/5,I(19)/10]:
        below((I(17)/4)**2*(c/s**2+(1-c)*s**2)/kmin**2,1)
    # Initial localization, refinement and weighted mean.
    below(2*Bessel(1,k)/k+eps,0)
    first=mean_cf(0,zero_to(dec(4000)))+eps
    below(first,-1318,10**9)
    mid=mean_cf(0,zero_to(dec(1000)))+eps
    below(mid,-1318,10**9)
    print('Minimum allowed reference frequency',kmin)
    print('Initial shifted constants',first,mid)
    # Upper absolute slope between k-delta and k.
    variance=4*W/(1-h)**6
    y=1/((1+l)**2*(1+dec(335)))
    above(y,974,1000)
    norm=(1-Bessel(0,2*k)+Bessel(2,2*k))/4
    slope=2*J(1)/k+(norm*variance).sqrt()+(1/y.sqrt()+k)*variance/4+delta
    below(slope,22,100)
    below((1+variance)/2,1)
    print('Absolute slope upper bound',slope)
    # Final absolute mean.
    top=mean_cf(0,u)+I(22)*delta/100
    below(top,-13188,10**10)
    print('Final shifted constant',top)

def phase():
    # Recover the phase allowance of Section 3 without rounding up to 84e-9.
    v=[cf(6,j,u0)for j in range(1,19)]
    G2=2*sum(a(6*j)*a(6*j+6)*(j*j+j+I(104)/100)for j in range(1,101))+4*a(6)**2/100
    f=2*a(6)*sum((j+1)**2*absbox(v[j])*H**j for j in range(18)if j!=1)
    f+=2*a(6)*4000*19**2*H**18/r0**19
    f+=2*a(6)*(total(12,1)+H*total(12,2))
    p=f*100/186+2*G2*absbox(v[1])
    below(p+I(36)/10**11,84,10**9)
    print('Phase plus relative shift',p+I(36)/10**11)

def lip():
    # Derivative of the tail of the absolute sine kernel. Work in
    # x = cos(t/2) in [0,1], with sin(jt) = sqrt(1-x^2) U_(2j-1)(x).
    m=512
    best=I(0)
    for i in range(m):
        x=Box(i*S//m,(i+1)*S//m)
        U=[I(1),2*x]
        for j in range(2,10):U.append(2*x*U[-1]-U[-2])
        q=pi*x/4-(1-x**2).sqrt()*sum(2*j*a(j)*U[2*j-1]for j in range(1,6))
        best=largest(best,absbox(q))
    print('Tail kernel derivative bound',best)
    below(best,79,100)

def geometry():
    gap=pi/12*(I(200)/186).sqrt()
    below(gap,272,1000)
    bounds=[dec(t)for t in (500,2000,3000,5000,10600)]
    eta=largest(*(bounds[i-1]/a(i)+i*gap for i in (1,2,3)))
    below(eta,921,1000)
    rest=I(1)/11-H
    above(rest,0)
    X=2*sum(bounds)+I(79)/100*gap+rest*eta
    rho=(1/(1-h)**2+3*h/(1-h)**5)*X
    print('Transport, projected moments, X, radius',gap,eta,X,rho)
    below(rho,365,1000)
    below(I(22)/100*I(12)/10**9*(I(365)/1000)**2,36,10**11)

if __name__=='__main__':
    guards()
    phase()
    lip()
    geometry()
    print('PASS')
