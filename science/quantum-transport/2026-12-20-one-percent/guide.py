"""Guide only. Numerical collocation and Floquet frame."""
import numpy as np
from scipy.special import expit
from scipy.integrate import solve_ivp
from scipy.linalg import solve, lu_factor, lu_solve
from scipy.fft import fft, ifft
from math import pi
c=pi**2/3
x,p,a,y=11.5790355,4.94734489,5.6047358,11.6537908
w1,w2,wa,wx,wy=7.84798e-08,3.96341e-11,2.07391e-10,1.13318e-06,.000760571
gates=[(x,w1,0,1),(p,w2,0,1),(a,wa,0,3),(y,wy,1,3)]
for s in (-1,1):gates.append((x+s*(2*w1+wx)/4,wx/2,1,2))
ma,ta,mb,tb=4.70,.56,11.04,.062
A=np.array([ma,ta,mb,tb])[:,None]
B=np.array([ta,ta,tb,tb])[:,None]
mh,mc=-.78,-1.33
t0=129.830565945
init=np.array([4.903753647923696,0.7867786967324408,11.452134077176236,0.016428912872135153])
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
    s=solve_ivp(lambda t,y:v(y[:,None])[0][:,0],(0,t0),init,method='Radau',rtol=1e-8,atol=1e-10,jac=lambda t,y:v(y[:,None])[1][:,:,0],dense_output=True)
    assert s.success
    angles=2*pi*np.arange(n)/n
    P=[-.3574,.2594,-.1165,.2276,.0654,.1038]
    phase=angles+sum((P[2*i]*np.sin((i+1)*angles)-P[2*i+1]*(np.cos((i+1)*angles)-1))/(i+1) for i in range(3))
    w=1+sum(P[2*i]*np.cos((i+1)*angles)+P[2*i+1]*np.sin((i+1)*angles) for i in range(3))
    Y=s.sol(t0*phase/(2*pi))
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
    V=[];rates=[]
    C=[-2.8987,14.7666,-2.2193,5.3678,-1.2404,2.4193,-.4962,1.0111,-.1064,.3836,.0181,.0761]
    a=np.arange(n)*2*pi/n
    shift=2*pi*sum((i+1)*(-C[2*i]*np.sin((i+1)*a)+C[2*i+1]*np.cos((i+1)*a)) for i in range(6))
    for d,mult in [(-5.732,3.),(-73.54,1.)]:
        G=M if d>-10 else M+np.diag(np.tile(shift,4))
        decomp=lu_factor(G-d*np.eye(4*n))
        q=np.ones(4*n)
        for _ in range(3):
            q=lu_solve(decomp,q);q*=mult/np.max(abs(q))
        q=q.reshape(4,n)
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
