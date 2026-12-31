"""Deterministic product-basis Rayleigh--Ritz diagnostic, not a proof.
Solve the reflected square box with absorbing lower thresholds and V=k*x*y.
Integrals use composite Gauss-Legendre in t=-log x; use exact resistance shape.
"""
import numpy as np
from scipy.linalg import eigh
from numpy.polynomial.legendre import leggauss

def quad(L):
    z,w=leggauss(12)
    cuts=np.unique(np.r_[np.linspace(0,min(L,30),max(2,int(min(L,30))+1)),np.linspace(min(L,30),L,max(2,int(max(L-30,0)/8)+2))])
    t=((cuts[1:]+cuts[:-1])[:,None]/2+(cuts[1:]-cuts[:-1])[:,None]*z/2).ravel()
    wt=((cuts[1:]-cuts[:-1])[:,None]*w/2).ravel()
    return t,wt

def basis(L,a,d):
    t,wt=quad(L); x=np.exp(-t); eta=a-1
    I=np.expm1(eta*L)/eta if eta else L
    g=(np.expm1(eta*L)-np.expm1(eta*t))/(eta*I) if eta else 1-t/L
    dg=-np.exp(eta*t)/I
    j=np.arange(d+1)
    B=g[:,None]*x[:,None]**j
    DB=(dg[:,None]-g[:,None]*j)*x[:,None]**j
    M=wt*np.exp(-a*t)
    E=wt*np.exp(-eta*t)
    return x,B,DB,M,E,I

def solve(L1,L2,w1,w2,k,d):
    a1=1+w1/L1; a2=1+w2/L2
    x,B,DB,m,e,I=basis(L1,a1,d)
    y,C,DC,n,f,J=basis(L2,a2,d)
    # weighted integral via Kronecker contraction
    W=np.exp(-k*x[:,None]*y[None,:])
    def gram(A,B,w1,w2):
        p=A.shape[1]; q=B.shape[1]
        AA=(A[:,:,None]*A[:,None,:]).reshape(len(x),p*p)
        BB=(B[:,:,None]*B[:,None,:]).reshape(len(y),q*q)
        T=AA.T@((w1[:,None]*W*w2[None,:])@BB)
        return T.reshape(p,p,q,q).transpose(0,2,1,3).reshape(p*q,p*q)
    G=gram(B,C,m,n)
    H=gram(DB,C,e,n)+gram(B,DC,m,f)
    lam=eigh(H,G,subset_by_index=[0,0])[0][0]
    # untruncated Z using ordinary Gauss in x with algebraic weights integrated
    # accurately by long log-coordinate rule even as L changes
    t,wt=quad(80); X=np.exp(-t); p=wt*np.exp(-a1*t); q=wt*np.exp(-a2*t)
    Z=p@np.exp(-k*X[:,None]*X[None,:])@q
    r=(1/(a2*I)+1/(a1*J))/Z
    return lam,r,lam/r

for k in [0.,3.]:
    for w1,w2 in [(0.,0.),(-1.4,2.1),(3.,-2.)]:
        ratios=[]
        for L in [10.,30.,100.,300.]:
            l,r,ratio=solve(L,1.45*L,w1,w2,k,3)
            ratios.append(ratio)
            print(f"k={k:g} w=({w1:g},{w2:g}) L={L:g}: Ritz={l:.9g} predicted={r:.9g} ratio={ratio:.8f}")
        assert abs(ratios[-1]-1)<.015
print("all 24 deterministic diagnostics within limiting trend")
