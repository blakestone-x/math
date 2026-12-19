"""Diagnostic only. Realize 8x8 matrices and integrate full reservoir currents."""
from pathlib import Path
import json
import numpy as np
from scipy.special import expit,roots_legendre
from scipy.optimize import root

DATA=json.loads(Path(__file__).with_name("data.json").read_text())

def O(t):
    return np.array([[np.cos(t),-np.sin(t)],[np.sin(t),np.cos(t)]])

def branch(x,row,sign,angle,flat):
    z=[(a,abs(b),h) for a,b,h in row["poles"] if b*sign>0]
    c=(1+1j*sign*row["gain"])/np.hypot(1,row["gain"])*np.exp(1j*angle)
    s=row["survival"]*(1-flat)
    d=np.poly([a-1j*(b+h) for a,b,h in z])
    n=c*np.sqrt(s)*np.poly([a+1j*(b-h) for a,b,h in z])
    # At zero linewidth into the bath the scalar factor is all-pass.
    if all(h==0 for a,b,h in z):
        k=np.sqrt(1-s)*d
    else:
        poly=(np.convolve(d,d.conj())-np.convolve(n,n.conj())).real
        if s==1:poly=poly[2:]
        assert poly[0]>0
        r=np.roots(poly)
        u=r[r.imag<0]
        assert 2*len(u)==len(r)
        k=np.atleast_1d(np.sqrt(poly[0])*np.poly(u))
    den=np.polyval(d,x)
    a=np.polyval(n,x)
    b=np.polyval(k,x)
    return np.array([[a,-b.conj()],[b,a.conj()]]).transpose(2,0,1)/den[:,None,None]

def network(x,row,angles=(0,0),phases=(0,0),flat=0):
    # mode order H,A,B,C,L1,L2,R1,R2
    left,right=[0,1,4,5],[2,3,6,7]
    S=np.zeros((len(x),8,8),complex)
    W=np.zeros((len(x),4,4),complex)
    for i in range(2):
        W[:,i::2,i::2]=branch(x,row,1-2*i,phases[i],flat)
    l,r=np.eye(4),np.eye(4)
    l[:2,:2]=O(np.pi/4+angles[0]).T
    r[:2,:2]=O(np.pi/4+angles[1])[::-1]
    U=r@W@l
    if row["reflect"]:
        q=row["survival"]
        A=U[:,:2,:2]/np.sqrt(q)
        Z=np.diag([1,-1])
        S[:,:2,:2]=np.sqrt(1-q)*Z
        S[:,2:4,:2]=U[:,:2,:2]
        S[:,:2,2:4]=U[:,:2,:2].transpose(0,2,1)
        S[:,2:4,2:4]=-np.sqrt(1-q)*A@Z@A.transpose(0,2,1)
        S[:,4:,4:]=np.eye(4)
    else:
        S[:,np.array(right)[:,None],left]=U
        S[:,np.array(left)[:,None],right]=U.transpose(0,2,1)
    assert np.max(abs(S@S.conj().transpose(0,2,1)-np.eye(8)))<2e-9
    assert np.max(abs(S-S.transpose(0,2,1)))<1e-12
    return S

def currents(row,x,w,T,K):
    v=row["v"]
    E=x+2*v
    def fields(y):
        mu=np.r_[0,y[:2],[v]*5]
        t=np.r_[2,y[2:],[1]*5]
        f=expit((mu-E[:,None])/t)
        d=np.einsum("kij,kij->ki",T,f[:,:,None]-f[:,None,:])
        I=w@d
        J=(w*E)@d
        for (i,j),g in zip([(0,2),(1,2),(1,3)],K):
            flux=g*(t[i]-t[j])
            J[i]+=flux
            J[j]-=flux
        return I,J,J-mu*I
    center=np.array(row["center"]).reshape(2,2)
    seed=np.r_[2*v-center[:,0]/center[:,1],-1/center[:,1]]
    def probe(y):
        I,J,_=fields(y)
        return np.r_[I[1:3],J[1:3]]
    y=root(probe,seed,tol=1e-12).x
    I,J,Q=fields(y)
    assert np.max(abs(probe(y)))<5e-11 and abs(sum(I))+abs(sum(J))<1e-11
    P=v*I[0]
    assert abs(P-sum(Q))<1e-10
    assert np.max(abs((np.c_[(y[:2]-2*v)/y[2:],-1/y[2:]]-center).ravel())/row["radius"])<1
    return np.r_[P,Q[0],-v*I[3],-v*sum(I[4:]),Q[3],sum(Q[4:]),y]

def test(n):
    cuts=np.unique(np.r_[np.arange(-100,101,5),np.arange(-24,25),np.arange(0,2,.25)])
    g,b=roots_legendre(n)
    x=((cuts[1:,None]+cuts[:-1,None]+g*np.diff(cuts)[:,None])/2).ravel()
    w=(b*np.diff(cuts)[:,None]/2).ravel()
    mats=[network(x,row) for row in DATA]
    def pairs(S):
        i,j=np.triu_indices(4,1)
        return S[:,i,j]
    err=np.max(abs(pairs(mats[2])-pairs(mats[3])))
    det=np.max(abs(np.linalg.det(mats[2])-np.linalg.det(mats[3])))
    assert err<1e-12 and det<1e-12
    print("nodes",len(x),"transmission and determinant differences below 1e-12")
    print("case P Q_hot P_visible_C P_hidden Q_visible_C Q_hidden mu_A mu_B T_A T_B")
    result=[]
    for i,(S,row) in enumerate(zip(mats,DATA)):
        out=currents(row,x,w,abs(S)**2,[row["K"]]*3)
        result.append(out)
        print(i,*["% .10f"%q for q in out])
    for i,row in enumerate(DATA[:2]):
        # Independent noncentral case incl. centered two-point phase mixture.
        import copy
        r=copy.deepcopy(row)
        for j,z in enumerate(r["poles"]):
            e=(-1)**j
            z[0]+=e*abs(z[1])*row["rho"]
            z[1]*=1-e*row["rho"]
            z[2]+=e*row["alpha"]
        T=0
        for z in (-1,1):
            phi=row["phase"]+z*row["sigma"]
            u=network(x,r,(r["mix"],-r["mix"]),(phi,-phi),row["flat"])
            T+=abs(u)**2/2
        out=currents(row,x,w,T,[0,.05,.05])
        print(str(i)+" corner",*["% .10f"%q for q in out])
        result.append(out)
    return np.array(result)
if __name__=="__main__":
    p=test(16)
    q=test(24)
    assert np.max(abs(q-p))<1e-10
    print("All output changes below 1e-10")
