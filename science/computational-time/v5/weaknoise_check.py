"""Deterministic checks of the terminal-sequence construction in weaknoise.md."""
from fractions import Fraction
from itertools import product
from math import ceil, exp, log, log1p, prod, sqrt
import numpy as np

theta=3-2*sqrt(2)

def block_sizes(d,p):
    a=d**-2
    H=1-(1-a)*p
    logr=log1p(-a*p/H)
    s=ceil(log1p(1/theta)/(-logr))
    u=ceil(log(2)/(-log1p(-p)))
    return s,u,logr


def check_bounds():
    count=0
    for d in (2,3,4,8,16,256):
        for p in np.geomspace(1.e-9,.99999,250):
            s,u,logr=block_sizes(d,p)
            z=exp(s*logr)
            assert z/(1-z)<=theta+1.e-10
            assert exp(u*log1p(-p))<=.5+1.e-10
            L=ceil(2*log(d)/(-log1p(-(1-d**-2)*p)))
            assert L<=5*(s+u)
            count+=1
    print('Weak-noise inequalities verified for',count,'dimension/noise pairs')
    for n in (2,7,100,10000):
        a=.25
        threshold=(1-a**(1/(n-1)))/(1-a)
        for factor in (.98,1.02):
            p=threshold*factor
            if p<1:
                assert ((1-(1-a)*p)**(n-1)>a)==(factor<1)
    print('Qubit full-height threshold, large-n coefficient',round(log(4)/.75,8))


def check_rational():
    # A full-rank qubit channel. Its maximal depolarizing amount is p=9/20.
    # The default construction then really needs a multiwire tail.
    p=Fraction(9,20)
    H=1-Fraction(3,4)*p
    r=(1-p)/H
    s,u,_=block_sizes(2,float(p))
    assert u>=2
    ratio=r**s/(1-r**s)
    # Exact comparison against 3-2sqrt(2).
    assert ratio<3 and (3-ratio)**2>=8
    assert (1-p)**u<=Fraction(1,2)
    # The commuting spectral coordinates have two possible eigenvalues per wire,
    # for the identity Bell mode and its orthogonal complement respectively.
    D=Fraction(1,2)
    A=[D*p+2*(1-p),D*p]
    F=[x-p*D for x in A]
    checked=0
    for h0 in range(s+1):
        prior=A[0]**h0*A[1]**(s-h0)
        T=F[0]**h0*F[1]**(s-h0)
        C=prior-T
        assert C>0 and T<=ratio*C
        for bits in product((0,1),repeat=u):
            tail=prod(A[i] for i in bits)
            tail_cut=(tail-prod(F[i] for i in bits))/(1-(1-p)**u)
            assert 0<=tail_cut<=2*tail
            B=C*tail+T*tail_cut
            L=T*(tail-tail_cut)
            assert B+L==prior*tail
            assert abs(L)<=ratio*C*tail
            checked+=1
    print('Exact rational spectral checks:',checked,'head size',s,'tail size',u)


def remove_output(W):
    # Wire order is output, input. Return the marginal after checking that
    # tracing the last output leaves identity on the last input.
    n=len(W)//4
    tr=np.trace(W.reshape(n,2,2,n,2,2),axis1=1,axis2=4).reshape(2*n,2*n)
    marginal=tr[::2,::2]
    assert np.allclose(tr,np.kron(marginal,np.eye(2)),atol=2.e-12)
    return marginal


def check_joint():
    # Target depolarization=.90. Use a smaller cut probability=.82 so the
    # residual Choi matrix is positive definite. Enlarge the tail to two wires.
    I=np.eye(2)
    D=np.eye(4)/2
    J=.9*D+.1*np.outer(I.ravel(),I.ravel())
    p=.82
    F=J-p*D
    s=u=2
    T=np.kron(F,F)
    A=np.kron(J,J)
    C=A-T
    tailcut=C/(1-(1-p)**u)
    assert (1-p)**u<=.5
    assert np.linalg.norm(np.linalg.solve(C,T),ord=2)<theta
    assert np.linalg.eigvalsh(tailcut).min()>0
    assert np.linalg.eigvalsh(2*A-tailcut).min()>0
    base=np.kron(T,tailcut)
    corr=np.zeros_like(base)
    assert np.allclose(remove_output(remove_output(base)),T)
    relative=[]
    patterns=0
    for i,j in product((0,1),repeat=2):
        if not (i or j):continue
        Cz=np.kron(p*D if i else F,p*D if j else F)
        Bz=np.kron(Cz,A)
        Lz=np.kron(Cz@np.linalg.solve(C,T),A-tailcut)
        base+=Bz
        corr+=Lz
        W=Bz+Lz/theta
        assert np.linalg.eigvalsh(W).min()>-2.e-12
        assert np.linalg.eigvalsh(Bz-Lz/theta).min()>-2.e-12
        assert np.allclose(remove_output(remove_output(W)),Cz)
        # Relative eigenvalues in the commuting spectral basis. The extremal
        # values for a two-block run follow from tensor products.
        e=np.linalg.eigvalsh(np.linalg.solve(Bz,Lz))
        assert np.max(abs(e))<=theta+1.e-12
        relative.append(e)
        patterns+=1
    assert np.allclose(base+corr,np.kron(A,A))
    for x,y in product(relative,repeat=2):
        assert np.min(1+np.outer(x,y)/theta**2)>-1.e-12
    print('Terminal partial traces and positivity passed for',patterns,
          'nontrivial head patterns and',patterns**2,'two-block spectral products')


if __name__=='__main__':
    check_bounds()
    check_rational()
    check_joint()
    print('Weak-noise checks passed.')
