"""Numerical diagnostic only; manuscript proof is exact.
Reconstructs both Alice instruments, Bob Gram lifts, and conditional orthogonality."""
import numpy as np
from scipy.optimize import brentq
I=np.eye(2,dtype=complex)
P=np.array([[[0,1],[1,0]],[[0,-1j],[1j,0]],[[1,0],[0,-1]]],complex)
def pauli(a): return np.einsum('i,ijk->jk',a,P)
def norm(a):return np.linalg.norm(a,2)
def family(d):
    n=d-2
    if d%3==1:
        r=(n+1)//3; m=[r,r,r-1]
        S=np.arcsin(1/(10*r));f=np.arcsin(1/(10*(r-1)));theta=2*np.pi/3
        u=np.exp(1j*np.array([theta,-theta,0]))
        v=np.exp(1j*np.array([S-theta,S+theta,f]))
    else:
        r=n//3;m=[r]*3;delta=1/(100*r);t=.5+delta;theta=2*np.arccos(t)
        S=np.arcsin(delta);f=np.arcsin(2*t*delta)
        u=np.exp(1j*np.array([theta,-theta,0]))
        v=-np.exp(1j*np.array([S+theta/2,S-theta/2,f+np.pi]))
    gs=np.array([u,v,u.conj()*v])
    R=gs@np.array(m); assert np.max(abs(R.imag))<1e-12
    c1,c2,c3=-R.real/2;s1=np.sqrt(1-c1*c1);s2=np.sqrt(1-c2*c2)
    eta=(c3-c1*c2)/(s1*s2)
    p=np.array([s1,0,0]); q=np.array([s2*eta,0,s2*np.sqrt(1-eta*eta)])
    k=c1*q-c2*p+np.cross(p,q)
    M=np.array([p,q,k]); L=np.block([[gs.real,np.zeros((3,3))],[gs.imag,M]])
    assert np.linalg.svd(L,compute_uv=False)[-1]>1e-9
    Q=[I,c1*I+1j*pauli(p),c2*I+1j*pauli(q)]
    D=[np.ones(n),np.repeat(u,m),np.repeat(v,m)]
    U=np.zeros((3,d,d),complex)
    for j in range(3):U[j,:2,:2]=Q[j];U[j,2:,2:]=np.diag(D[j])
    assert np.max(abs(U-U.transpose(0,2,1)))<1e-12
    assert max(norm(X.conj().T@X-np.eye(d)) for X in U)<1e-12
    assert np.max(abs(np.einsum('iab,jab->ij',U.conj(),U)-d*np.eye(3)))<1e-10
    return U,Q,D,m,np.linalg.svd(L,compute_uv=False)[-1]
def all_orth(B,vs):
    worst=0
    for v in vs:
        z=np.array([A.conj().T@v for A in B])
        H=z.conj()@z.T
        worst=max(worst,np.max(abs(H-np.diag(np.diag(H)))))
    return worst
def graph(U,Q,D,m):
    n=len(D[0]);d=n+2
    R=[]
    for k,a in enumerate(m):
        if m==[2,2,1]:
            E=I-P[2]/4 if k<2 else (I+P[2])/2
            if k<2:
                r=np.array([[1,1],[1,-1]])/np.sqrt(2)@np.diag(np.sqrt(np.diag(E).real))
            else:r=np.array([[1,0]],complex)
        else:r=np.array([[1,np.exp(2j*np.pi*j/a)] for j in range(a)])/np.sqrt(2)
        assert max(abs(np.sum(abs(r)**2,axis=1)-1))<1e-12;R.extend(r)
    W=np.vstack([I,R])
    A=np.zeros((d,d),complex)
    for h in range(n):
        for b in [-1,1]:
            V=W.copy();V[2:]*=b*np.exp(2j*np.pi*h*np.arange(n)/n)[:,None];A+=V@V.conj().T/(2*n)
    assert norm(A-np.eye(d))<1e-10
    B=np.array([X@W for X in U]);C=np.hstack(B);G=C.conj().T@C
    h=[];demand=np.zeros(3);c=d/2
    for i in range(3):
      for j in range(i+1,3):
        T=B[i].conj().T@B[j];assert abs(np.trace(T))<1e-10
        v=np.einsum('kab,ba->k',P,T)/2
        A,s,V=np.linalg.svd(np.array([v.real,v.imag]),full_matrices=False)
        assert abs(norm(T)-sum(s))<1e-10
        demand[i]+=sum(s);demand[j]+=sum(s)
        for ell in range(2):
            if s[ell]<1e-13:continue
            phase=A[0,ell]+1j*A[1,ell];_,J=np.linalg.eigh(pauli(V[ell]))
            a=(J[:,0]+J[:,1])/np.sqrt(2);b=(J[:,1]-J[:,0])/np.sqrt(2)
            for x,y in [(a,b),(b,a)]:
                z=np.zeros((3,2),complex);z[i]=np.sqrt(s[ell])*phase*x;z[j]=np.sqrt(s[ell])*y;h.append(z.ravel())
    for i in range(3):
        assert demand[i]<=c+1e-10
        for j in range(2):
            z=np.zeros((3,2),complex);z[i,j]=np.sqrt(max(c-demand[i],0));h.append(z.ravel())
    H=np.array(h).T;assert norm(H@H.conj().T-G)<1e-10
    vs=(np.linalg.pinv(C.conj().T)@H).T
    assert norm(vs.T@vs.conj()-C@np.linalg.pinv(C))<1e-10
    assert all_orth(B,vs)<1e-10
    return max(demand),c
def rotation_protocol(U,Q,D):
    n=len(D[0]);d=n+2
    O=np.array([np.array([[np.trace(P[i]@A.conj().T@P[j]@A).real/2 for j in range(3)] for i in range(3)]) for A in Q])
    def w(s):return np.array([(1-s)/2,(1-s)/2,s])
    F=lambda s:np.einsum('i,ijk->jk',w(s),O)
    s=brentq(lambda s:np.linalg.det(F(s)),.45,.55)
    W=w(s);assert min(W)>=1/d
    bloch=np.linalg.svd(F(s))[2][-1]
    _,Z=np.linalg.eigh(pauli(bloch)); us=Z.T
    for h in range(n):
        a=np.exp(2j*np.pi*h*np.arange(n)/n)/np.sqrt(n)
        RR=np.array([x*a for x in D]).T
        G=RR.conj().T@RR
        B=np.array([np.block([[A/np.sqrt(n),np.zeros((2,1))],[np.zeros((n,2)),RR[:,[i]]]]) for i,A in enumerate(Q)])
        vs=[];ps=[]
        for u in us:
            C=np.array([np.sqrt(2*W[i])*A.conj().T@u for i,A in enumerate(Q)]).T
            assert norm(C@C.conj().T-I)<1e-10
            row=np.linalg.svd(C,full_matrices=True)[2][-1]
            p=row/np.sqrt(2*n*W);ps.append(p)
            v=np.linalg.pinv(RR.conj().T)@p
            for sign in (-1,1):vs.append(np.r_[sign*u,v]/np.sqrt(2))
        Dg=G-sum(np.outer(p,p.conj()) for p in ps)
        assert norm(Dg-np.diag(np.diag(Dg)))<1e-10 and min(np.diag(Dg).real)>-1e-10
        for i,x in enumerate(np.diag(Dg).real):
            p=np.zeros(3);p[i]=np.sqrt(max(x,0));vs.append(np.r_[np.zeros(2),np.linalg.pinv(RR.conj().T)@p])
        V=np.array(vs).T; A=np.block([[I,np.zeros((2,n))],[np.zeros((n,2)),RR@np.linalg.pinv(RR)]])
        assert norm(V@V.conj().T-A)<1e-10
        assert all_orth(B,vs)<1e-10
    return W
for d in [5,7,8,10,11,13,14,16,17,19,20]:
    U,Q,D,m,s=family(d)
    if d==5:print(d,m,'gap sigma',s,'rotation weights',rotation_protocol(U,Q,D))
    else:print(d,m,'gap sigma',s,'graph budget',graph(U,Q,D,m))
print('PASS 11 dimensions, all active instruments/Gram lifts/conditionals')
