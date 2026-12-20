"""Numerical stress test for stable labels and small mixed-index sets.

Uses NumPy and SciPy. The theorem is independent of these diagnostics.
"""
from itertools import product
import numpy as np
from scipy.special import digamma

roots=np.array([[.8906708,.0586196,-.662337,.056426],
                [.79049804,.04189546,-.57131555,.04031768],
                [.36949164,.00868510,-.17356642,.00853343]])

def trigamma(X):
    t=1/(X+32)
    y=t+t**2/2+t**3/6-t**5/30+t**7/42-t**9/30+5*t**11/66
    for j in range(32): y+=1/(X+j)**2
    return y

def network(n,eta,c):
    a=np.arange(1,n+1)
    h=eta*(1+c*(2.**(-a)+4.**(-a)))/n
    r=.0098*h
    m=2*n+2
    U=np.eye(m,dtype=complex)
    u,v=np.zeros((2,m))
    u[-2]=v[-1]=np.sqrt(1-h.sum())
    for j in range(n):
        u[2*j]=v[2*j+1]=np.sqrt(h[j])
        U[2*j:2*j+2,2*j:2*j+2]=[[np.sqrt(1-r[j]),1j*np.sqrt(r[j])],
                                  [1j*np.sqrt(r[j]),np.sqrt(1-r[j])]]
    waves=[U@u,U@v]
    P=[-2j*np.outer(w,w) for w in waves]
    z=[-1j,10-1j]
    B=U@U.T
    def S(x):
        return B+sum(b/(x-y) for b,y in zip(P,z))
    T=abs(B)**2
    D=-T
    np.fill_diagonal(D,0)
    np.fill_diagonal(D,-D.sum(axis=1))
    R=[b*np.conj(S(t.conjugate())) for t,b in zip(z,P)]

    for t in [-5,0,1,9,10,20]:
        M=S(t)
        assert np.max(abs(M@M.conj().T-np.eye(m)))<1e-13
        assert np.max(abs(abs(M)**2-(T+2*sum((b/(t-p)).real for p,b in zip(z,R)))))<1e-13
    offset=np.tile([0.,10.],n+1)
    def field(y):
        batch=len(y)
        Y=np.concatenate([y,np.tile([2.,.5,-2.,1.],(batch,1))],axis=1)
        A,s=Y[:,::2],Y[:,1::2]
        assert np.min(s)>0
        b=A-s*offset
        mu=-b/s
        W=(mu**2+(np.pi/s)**2/3)/2
        Q=np.stack([mu,W],axis=2)
        dmu=np.stack([-1/s,(offset-mu)/s],axis=2)
        dW=np.stack([-mu/s,(-2*W+mu*offset)/s],axis=2)
        def transform(M,t,d):
            return (np.einsum('ij,sjk->sik',M,t),
                    np.einsum('ij,sjkl->sikjl',M,d))
        J,H=transform(D,Q,np.stack([dmu,dW],axis=2))
        for p,M in zip(z,R):
            t=.5+1j*(b+p*s)/(2*np.pi)
            f=digamma(t)-np.log(s)
            g=trigamma(t)*1j/(2*np.pi)
            df=np.stack([g,(p-offset)*g-1/s],axis=2)
            Q=np.stack([f,mu+p*f],axis=2)
            Z,L=transform(M,Q,np.stack([df,dmu+p*df],axis=2))
            J-=2*Z.real
            H-=2*L.real
        J[:,:,1]-=offset*J[:,:,0]
        H[:,:,1]-=offset[None,:,None,None]*H[:,:,0]
        return J[:,:-2].reshape(batch,4*n),H[:,:-2,:,:-2,:].reshape(batch,4*n,4*n),J[:,-2,0]
    return field

def test(n,labels):
    eta,c=1e-5,.10
    field=network(n,eta,c)
    strings=np.array(list(product(labels,repeat=n)))
    expected=np.sum(strings==1,axis=1)
    y=roots[strings].reshape(len(strings),4*n)
    for j in range(5):
        f,J,current=field(y)
        step=np.linalg.solve(J,f[:,:,None])[:,:,0]
        if j<4:y-=step
    assert np.max(abs(step))<2e-9
    a,s=y[:,::2],y[:,1::2]
    G=np.zeros_like(J)
    k=2*np.arange(2*n)
    G[:,k,k]=1/s
    G[:,k,k+1]=G[:,k+1,k]=-a/s**2
    G[:,k+1,k+1]=(a*a+np.pi**2/3)/s**3
    rates=np.linalg.eigvals(np.linalg.solve(G,J)).real
    assert np.all((rates>0).sum(axis=1)==expected)
    slow=np.min(abs(rates))*n
    assert slow>1e-10
    js=np.sort(current[expected==0])
    gap=min(np.diff(js))
    assert len(js)==2**n and gap>0
    print(n,len(y),len(js),'%.4e %.4e %.4e %.4e'%(
          js[-1]-js[0],gap,n*(2**n)*gap,slow),flush=True)

if __name__=='__main__':
    print('pairs states sinks span min_gap N*2^N*min_gap N*min_abs_real_part')
    for n in [1,2,3,4,5,6,7,8,9,10]:
        test(n,[0,1,2] if n<=5 else [0,2])
