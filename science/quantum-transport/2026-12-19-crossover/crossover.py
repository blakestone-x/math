"""Independent diagnostics of the proposed optimal crossover correction.

NumPy and SciPy, double precision. This script evaluates a proposed schedule
and solves for balanced probe states. No upper estimate or certification.
"""
from math import tanh, pi, cosh, sqrt
import numpy as np
from scipy.optimize import brentq,root
from scipy.special import expit

d=pi**2/3
nodes,weights=np.polynomial.legendre.leggauss(32)

def prices(v,lam,H,C):
    c=1/C-1/H
    U,V=H*v,(H-C)*v
    g=1/(4*cosh(v/2)**2)
    K=9/8*c*V*U**2*g
    capacity=c*U*V/((1/H+1/C)*(1+v*v/d))
    p=lam*K*(2/(1+sqrt(1+4*lam*K/capacity)))**2
    a=p/(H*V)*(1+v*v/d)
    b=p/(C*V)*(1+v*v/d)
    m=a+b
    alpha=p/V*(v/d)*(1/C**2+1/H**2)
    L=sqrt(2*c*p/V/(lam*g))
    W=sqrt(L*L+4*L*m+8*a*b)
    G=(p/V)*(a+b)
    G1=1.5*(p/V)**3*(v/d)*(1+v*v/d)*(1/C**2-1/H**2)
    B=L*p/(3*V)
    B1=B*(alpha/c-tanh(v/2)*(a+m/(H*c)+(1/H+1/C)*L/(4*c)))
    T=c*U*p/V
    assert abs(G+2*B-T)<1e-12
    J=g/(6*c)*W**3
    Jsame=g/c*(L**3/6+L*L*m+2*a*b*L)
    corr=lambda j:p/(G+B)*(T*(1-2*alpha/c)+G1+B1+j)
    return p,capacity/K,L,m,W,corr(J),corr(Jsame)

def optimizer(lam,H,C):
    def required(v):
        _,ratio,*_=prices(v,lam,H,C)
        H0=v*tanh(v/2)-3
        a=2*d/(v*v+d)
        return ratio*H0*(H0+2*a)/(4*a*a)-lam
    v0=brentq(lambda v:v*tanh(v/2)-3, 2,5)
    return brentq(required,v0,60.)

def trial(v,lam,N,H,C,shared):
    c=1/C-1/H
    U,V=H*v,(H-C)*v
    p,_,L,m,W,nested,same=prices(v,lam,H,C)
    corr=same if shared else nested
    eps,delta,r=1/N,lam/N,lam**2/N
    def evaluate(k):
        ah,bh,ak,bk,l=k
        TA,TB=H/(1+r*bh),C/(1-r*bk)
        assert TA>0 and TB>0 and l>0
        # Closed Fermi moments of the two full contacts divided by r.
        IH=ah*TA
        IC=ak*TB
        QH=TA*TA*(d*bh*(2+r*bh)-r*ah*ah)/2
        QC=V*IC+TB*TB*(d*bk*(2-r*bk)+r*ak*ak)/2
        # Narrow AB interval via physical slope and crossing.
        gap=1/TB-1/TA
        assert gap>0
        u=l*(nodes+1)/2
        shift=lam*(ah+ak+(bh+bk)*v)
        zlo,zhi=(shift*c/gap,(shift+l)*c/gap)
        E=U+delta*(shift+u)/gap
        xA=(E/H)*(1+r*bh)+r*ah
        xB=((E-V)/C)*(1-r*bk)-r*ak
        assert np.max(abs(xB-xA-delta*u))<2e-13
        # F(xA)-F(xB)=F(xB) (1-F(xA)) expm1(xB-xA).
        j=weights*(l/2)/gap*expit(-xB)*expit(xA)*(np.expm1(delta*u)/delta)
        IA,QA=np.sum(j),E@j
        entropy=u@j
        low,high=(zlo,zhi) if shared else (m+(L-W)/2,m+(L+W)/2)
        z=(high+low)/2+nodes*((high-low)/2)
        E=U+delta*z/c
        xh,xc=E/H,(E-V)/C
        h=ah+bh*xh
        k=ak+bk*xc
        w=weights*((high-low)/2)/c
        # Remove the ordinary contacts on the direct interval.
        outH=delta*w*expit(-(xh+r*h))*expit(xh)*(np.expm1(r*h)/r)
        outC=delta*w*expit(-xc)*expit(xc-r*k)*(np.expm1(r*k)/r)
        IH-=np.sum(outH)
        IC-=np.sum(outC)
        QH-=E@outH
        QC-=E@outC
        entropy+=lam*(ah*IH+bh*QH/H+ak*IC+bk*(QC-V*IC)/C)
        direct=eps*w*expit(-xc)*expit(xh)*(np.expm1(delta*z)/delta)
        I=IA+np.sum(direct)
        entropy+=z@direct
        Poverdelta=lam*V*I
        residual=np.array([IH-IA,IC-IA,QH-QA,QC-QA,entropy-c*U*I/(1-delta)])
        return residual,(Poverdelta-p)/delta,min(zlo-low,high-zhi)
    init=np.array([1/H,v/(H*d),1/C,v/(C*d),0.])*p/(lam*V)
    init[4]=L
    sol=root(lambda k:evaluate(k)[0],init,tol=2e-13)
    residual,measured,contain=evaluate(sol.x)
    assert max(abs(residual))<1e-10
    assert contain>=0
    return corr,measured,contain

if __name__=='__main__':
    print(' T_H  T_C     lam      v_*        p_0      predicted   measured       predicted   measured       gap')
    print('                                           nested      N=20000        shared      N=20000       in z')
    for H,C in ((2.,1.),(1.1,1.),(7.,.75)):
        for lam in (.001,.1,1.,10.,100.):
            v=optimizer(lam,H,C)
            p=prices(v,lam,H,C)[0]
            a,b,gap=trial(v,lam,20000,H,C,False)
            e,f,_=trial(v,lam,20000,H,C,True)
            print(f'{H:4.2f} {C:4.2f} {lam:7.3f} {v:9.6f} {p:10.6f} {a:11.6f} {b:11.6f}     {e:11.6f} {f:11.6f}  {gap:10.4g}')
    print('Convergence at lambda=1, T_H=2, T_C=1. Effective correction minus prediction.')
    print('  N          nested          shared')
    for N in (100,1000,10000,100000,1000000):
        v=optimizer(1.,2.,1.)
        a,b,_=trial(v,1.,N,2.,1.,False)
        e,f,_=trial(v,1.,N,2.,1.,True)
        print(f'{N:7d}  {b-a:15.8e} {f-e:15.8e}')
