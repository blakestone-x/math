"""Numerical quadrature replay of the two six-pole splitters, no complex residues."""
import numpy as np
from scipy.special import expit
from scipy.optimize import root

s=1e-12
centers=np.array([-.04,.04,.96,1.04,4.,8.])
weights=np.array([[140183.866,25848.962],[35749.070,138360.772],[3486.780,24.056],[1983.164,440.735]])
def replay(d,n):
    B=(1+d)/2
    X=np.zeros((6,4))
    X[:4,2:]=B*weights
    X[range(4),[0,0,1,1]]=X[:4,2:].sum(axis=1)/d
    X[4:,:2]=[[12.243,12.243],[1.91,1.91]]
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
    T=abs(S)**2
    x=np.array(nodes)
    U=np.vstack([wt,x*np.array(wt)])
    def current(z):
        a,b=np.vstack([z.reshape(2,2),[-5.05,5/11],[-7.37,10]]).T
        f=expit(-a-b*x[:,None])
        return (U@np.sum(T*(f[:,:,None]-f[:,None,:]),axis=2)).T
    results=[]
    for a,b in [(0.52,0.54),(.7,.68),(.98,.97)]:
        answer=root(lambda z:current(z)[:2].ravel(),np.array([-5.6,a,-2.4-b,b]),tol=1e-11)
        J=current(answer.x)
        assert np.max(abs(J[:2]))<2e-8
        assert np.max(abs(J.sum(axis=0)))<2e-8
        ih,wh=J[2]
        results.append([*answer.x,ih,wh-11.11*ih,-10.373*ih])
    return np.array(results)
if __name__=='__main__':
    for d in [1,.9167]:
        A,B=[replay(d,n) for n in (25,40)]
        assert np.max(abs(A-B))<1e-6
        print('d',d)
        for row in B:print(' '.join('%.8f'%x for x in row))
