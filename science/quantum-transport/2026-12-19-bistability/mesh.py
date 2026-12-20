"""Numerical real-axis cross-check of the smooth examples using NumPy and SciPy."""
import numpy as np
from scipy.special import expit
from scipy.optimize import root

s=1e-12
seeds=[[-5.60,.52,-2.94,.54],[-5.60,.70,-3.08,.68],[-5.60,.98,-3.37,.97]]
def real_mesh(n,d):
    c=np.array([-.04,.04,.96,1.04,4,8,20])[:d]
    if d==7:
        taps=[(4932,161101),(1935,172175),(211,3300),(1614,809)]
    else:
        taps=[(4459.650,161573.178),(607.017,173502.826),(238.513,3272.323),(2394.958,28.941)]
    w=[[(p+q)*(i<2),(p+q)*(i>=2),p,q] for i,(p,q) in enumerate(taps)]
    w.extend([[12.243,12.243,0,0],[1.91,1.91,0,0],[0,0,37247000,37247000]])
    V=np.sqrt(np.array(w[:d])*s/(2*np.pi))
    gamma=(V**2).sum(axis=1)
    bounds=np.r_[-160,(c[1:]+c[:-1])/2,160]
    z,r=np.polynomial.legendre.leggauss(n)
    X=[];Q=[];K=[]
    for i,t in enumerate(c):
        for j in [0,1]:
            end=abs(bounds[i+j]-t)
            a=0
            while a<end:
                b=min(end,max(gamma[i],2*a))
                v=(2*j-1)*(a+(1+z)*((b-a)/2))
                X.extend(t+v)
                Q.extend(r*((b-a)/(2*s)))
                K.extend(np.einsum('ta,ak,al->tkl',1/(v[:,None]+(t-c)),V,V))
                a=b
    I=np.eye(4)
    S=2*np.linalg.inv(I+1j*np.array(K))-I
    assert np.max(abs(S@S.conj().transpose(0,2,1)-I))<2e-11
    return np.array(X),np.array(Q),abs(S)**2

def trial(n,d):
    x,w,T=real_mesh(n,d)
    leads=[[-1.5,.5],[-11,1]] if d==7 else [[-1.75,.25],[-6.5,1]]
    def evaluate(y):
        a,b=np.vstack([y.reshape(2,2),leads]).T
        f=expit(-a-x[:,None]*b)
        flux=(T*(f[:,:,None]-f[:,None,:])).sum(axis=2)
        return np.array([w@flux,(x*w)@flux]).T
    states=[]
    for seed in seeds:
        t=root(lambda y:evaluate(y)[:2].ravel(),seed,tol=1e-11).x
        data=evaluate(t)
        assert np.max(abs(data[:2]))<2e-8 and np.max(abs(data.sum(axis=0)))<1e-7
        i,u=data[2]
        q=u+leads[0][0]*i/leads[0][1]
        states.append([*t,i,q])
    return np.array(states)

for d in (7,6):
    a,b=[trial(n,d) for n in (24,40)]
    assert np.max(abs(a-b))<1e-6
    print(d,'poles')
    for row in b:print(' '.join('%.7f'%x for x in row))
