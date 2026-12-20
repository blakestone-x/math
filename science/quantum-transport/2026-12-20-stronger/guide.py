"""Guide only. Numerical collocation and Floquet frame."""
import numpy as np
from scipy.special import expit
from scipy.integrate import solve_ivp
from scipy.linalg import solve, eig
from scipy.fft import fft, ifft
from math import pi
c=pi**2/3
x,p,a,y=11.63716255,4.94734489,5.565449505,11.70074541
w1,w2,wa,wx,wy=9.6809e-07,1.2223e-09,4.7607e-09,4.1127e-05,.004
gates=[(x,w1,0,1),(p,w2,0,1),(a,wa,0,3),(y,wy,1,3)]
for s in (-1,1):gates.append((x+s*(2*w1+wx)/4,wx/2,1,2))
ma,ta,mb,tb=4.70,.56,11.04,.062
A=np.array([ma,ta,mb,tb])[:,None]
B=np.array([ta,ta,tb,tb])[:,None]
mh,mc=-.78,-1.48
t0=5.33854237
init=np.array([4.8280694726199576,0.61808421789473811,11.43953087646117,0.024083864272829734])
init=(init-A[:,0])/B[:,0]
class Model:
    def __init__(self,n=12):
        x,w,i,j=np.array(gates).T
        d,b=np.polynomial.legendre.leggauss(n)
        E=self.E=(x[:,None]+w[:,None]*d/2).reshape(-1,1)
        R=np.repeat(np.eye(4)[i.astype(int)]-np.eye(4)[j.astype(int)],n,axis=0).T
        self.F=R[2,:,None]*expit((mh-E)/2)+R[3,:,None]*expit(mc-E)
        self.W=-R[:2]*(w[:,None]*b/2).ravel()*1e9
        self.R=R
    def __call__(self,X):
        Y=A+B*X
        arg=(self.E-Y[::2,None,:])/Y[1::2,None,:]
        z=expit(-arg)
        flux=self.F+(self.R[:2,:,None]*z).sum(axis=0)
        I=self.W@flux
        Q=(self.W*self.E.T)@flux
        dT=(Q-Y[::2]*I)/(c*Y[1::2])
        F=np.stack([I,dT],axis=1).reshape(4,-1)/B
        J=np.empty((4,4,X.shape[1]))
        for j in range(4):
            k=j//2
            d=self.R[k,:,None]*z[k]*(1-z[k])*B[j]/Y[2*k+1]
            if j%2:d*=arg[k]
            dI=self.W@d
            dQ=(self.W*self.E.T)@d
            dQ-=Y[::2]*dI
            dQ[k]-=B[j]*(c*dT[k] if j%2 else I[k])
            dQ/=c*Y[1::2]
            J[:,j,:]=np.stack([dI,dQ],axis=1).reshape(4,-1)/B
        return F,J

def Dmat(n):
    assert n%2==1
    return ifft(fft(np.eye(n))*(2j*pi*np.fft.fftfreq(n)*n)).real.T

def coeff(Y):
    return np.abs(fft(Y)/Y.shape[-1]).max(axis=tuple(range(Y.ndim-1)))

def solve_cycle(n):
    v=Model()
    s=solve_ivp(lambda t,y:v(y[:,None])[0][:,0],(0,t0),init,method='Radau',rtol=1e-11,atol=1e-13,jac=lambda t,y:v(y[:,None])[1][:,:,0],dense_output=True)
    assert s.success
    angles=2*pi*np.arange(n)/n
    Y=s.sol(t0*(angles-.46*np.sin(angles)-.30*(np.cos(angles)-1))/(2*pi))
    w=1-.46*np.cos(angles)+.30*np.sin(angles)
    D=Dmat(n);t=t0
    for _ in range(3):
        F,J=v(Y)
        F*=w;J*=w
        M=(np.einsum('aik,kl->akil',t*J,np.eye(n))).reshape((4*n,4*n))-np.kron(np.eye(4),D)
        K=np.zeros((4*n+1,4*n+1));K[:-1,:-1]=M;K[:-1,-1]=F.ravel();K[-1,0]=1.
        R=t*F-Y@D.T
        delta=solve(K,np.r_[R.ravel(),Y[0,0]-init[0]])
        print('cycle',t,np.max(abs(R)),np.max(abs(delta)))
        Y-=delta[:-1].reshape(4,n);t-=delta[-1]
    print('Y spectrum',coeff(Y)[:n//2:10])
    print('J spectrum',coeff(J)[:n//2:10])
    return Y,t,J,D,M

def frames(Y,t,J,D,M):
    n=Y.shape[-1]
    eigs,Q=eig(M)
    print('eigs',eigs[np.argsort(abs(eigs))[:10]],eigs[np.argsort(abs(eigs+35.98))[:3]])
    V=[];rates=[]
    for rate in [-1.46,-35.98]:
        k=np.argmin(abs(eigs-rate))
        q=Q[:,k].real.reshape(4,n)
        d=eigs[k].real
        if rate < -2:
            a=np.arange(n)*2*pi/n
            q*=np.exp(4.37-2.15*np.cos(a)+3.38*np.sin(a)-.84*np.cos(2*a)+.94*np.sin(2*a))
            shift=2*pi*(2.15*np.sin(a)+3.38*np.cos(a)+1.68*np.sin(2*a)+1.88*np.cos(2*a))
            G=M+np.diag(np.tile(shift,4))
            q*=2/np.abs(q).max()
        else:
            G=M
            q/=np.abs(q).max()
        s=np.unravel_index(abs(q).argmax(),q.shape)
        print('selected',d,s,q[s])
        goal=q[s]
        for _ in range(3):
            L=np.zeros((4*n+1,4*n+1));L[:-1,:-1]=G-np.eye(4*n)*d
            L[:-1,-1]=-q.ravel();L[-1,s[0]*n+s[1]]=1
            R=np.r_[G@q.ravel()-d*q.ravel(),q[s]-goal]
            dy=solve(L,R);q-=dy[:-1].reshape(4,n);d-=dy[-1]
            print('floquet',d,np.max(abs(R)),np.max(abs(dy)))
        print('frame spectrum',coeff(q)[:n//2:5])
        V.append(q);rates.append(d)
    q=J[:,-1]/J[-1,-1]
    for _ in range(3):
        d=t*np.sum(J[-1]*q,axis=0)
        L=M[:3*n,:3*n]-np.diag(np.tile(d,3))
        L-=np.einsum('ak,ik,kl->akil',q[:3],t*J[-1,:3],np.eye(n)).reshape(3*n,3*n)
        R=(M@q.ravel()).reshape(4,n)[:3]-q[:3]*d
        dy=solve(L,R.ravel())
        q[:3]-=dy.reshape(3,n)
        print('fast',np.min(d),np.max(d),np.max(abs(R)),np.max(abs(dy)))
    print('frame 3 spectrum',coeff(q)[:n//2:5])
    V.append(q)
    P=np.stack([Y@D.T,*V],axis=1).transpose(2,0,1)
    print('op',np.max(abs(P).sum(axis=2)),np.max(abs(np.linalg.inv(P)).sum(axis=2)))
    print('M entries',np.max(abs(P),axis=0))
    print('max inv',np.max(abs(np.linalg.inv(P)),axis=0))
    return V,rates
