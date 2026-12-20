"""Numerical quadrature replay of the six-pole equal-heat example, no complex residues."""
import numpy as np
from scipy.special import expit
from scipy.optimize import root

s=1e-12
centers=np.array([-.04,.04,.96,1.04,4.,8.])
weights=np.array([[2547.054836,163485.773277],[1011.341345,173098.501539],[75.854893,3434.980914],[655.441056,1768.457790]])
def replay(n):
    X=np.zeros((6,4))
    X[:4,2:]=weights
    X[range(4),[0,0,1,1]]=X[:4,2:].sum(axis=1)
    X[4:6,:2]=[[12.243,12.243],[1.91,1.91]]
    V=np.sqrt(s*X/(2*np.pi))
    gamma=(V**2).sum(axis=1)
    bounds=np.r_[-180,(centers[1:]+centers[:-1])/2,180]
    g,w=np.polynomial.legendre.leggauss(n)
    nodes=[];wt=[];fields=[]
    for j,c in enumerate(centers):
        for y in bounds[j:j+2]:
            A=0
            while A<abs(y-c):
                B=min(abs(y-c),max(gamma[j],2*A))
                offset=np.sign(y-c)*(A+(1+g)*(B-A)/2)
                nodes.extend(c+offset)
                wt.extend(w*(B-A)/(2*s))
                fields.extend(np.einsum('lk,ki,kj->lij',1/(offset[:,None]+(c-centers)),V,V))
                A=B
    Y=np.eye(4)
    S=2*np.linalg.inv(Y+1j*np.array(fields))-Y
    assert np.max(abs(S@S.conj().swapaxes(1,2)-Y))<1e-11
    delta=34187*s/4
    c,d=np.sqrt(1-delta),np.sqrt(delta)
    R=np.eye(4,dtype=complex)
    R[2:,2:]=[[c,1j*d],[1j*d,c]]
    T=abs(R@S@R)**2
    x=np.array(nodes)
    U=np.vstack([wt,x*np.array(wt)])
    mu=1.207521761776855
    def current(z):
        a,b=np.vstack([z.reshape(2,2),[-mu/2,.5],[-32*1.12,32]]).T
        f=expit(-a-b*x[:,None])
        return (U@np.sum(T*(f[:,:,None]-f[:,None,:]),axis=2)).T
    results=[]
    for a,b in [(0.52,0.54),(.98,.97)]:
        answer=root(lambda z:current(z)[:2].ravel(),np.array([-5.6,a,-2.4-b,b]),tol=1e-11)
        J=current(answer.x)
        assert np.max(abs(J[:2]))<2e-8
        assert np.max(abs(J.sum(axis=0)))<2e-8
        ih,wh=J[2]
        results.append([*answer.x,ih,wh-mu*ih,(1.12-mu)*ih])
    return np.array(results)
if __name__=='__main__':
    A,B=[replay(n) for n in (52,72)]
    assert np.max(abs(A-B))<1e-6
    assert abs(B[0,-2]-B[1,-2])<1e-6
    for row in B:print(' '.join('%.8f'%x for x in row))
