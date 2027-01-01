import numpy as np
rng=np.random.default_rng(20270101)
I=np.eye(2); pauli=[np.array([[0,1],[1,0]]),np.array([[0,-1j],[1j,0]]),np.diag([1,-1])]
def pt(x): return x.reshape(2,2,2,2).transpose(0,3,2,1).reshape(4,4)
def marginal(x): return np.trace(x.reshape(2,2,2,2),axis1=1,axis2=3)
def root(x,p): 
    d,u=np.linalg.eigh(x)
    return (u*d**p)@u.conj().T
def bloch(x): return np.array([np.trace(a@x).real for a in pauli])
nw=0; err=0; gap=1.; min_ratio=100.
for k in (2,3,4):
    for j in range(800):
        A=rng.normal(size=(k,2,2))+1j*rng.normal(size=(k,2,2))
        A=A@root(np.sum(A.conj().transpose(0,2,1)@A,axis=0),-.5)
        V=A.transpose(0,2,1).reshape(k,4)
        J=V.T@V.conj()/2
        K=pt(J); e,u=np.linalg.eigh(K)
        if e[0]>=-1.e-9: continue
        N=-e[0]; v=u[:,0]; vr=marginal(np.outer(v,v.conj()))
        b=bloch(vr); r=np.linalg.norm(b)
        if r<1.e-8: continue
        t=r/(1+np.sqrt(1-r*r)); H=sum(h*s for h,s in zip(b/r,pauli))
        F=np.kron(root(I+t*H,.5),I)
        w=np.linalg.solve(F,v); w/=np.linalg.norm(w)
        val=(w.conj()@F@K@F@w).real
        W=pt(np.outer(w,w.conj())); z=np.linalg.eigvalsh(W)
        diam=(1+t+np.sqrt(1-t*t))/2
        err=max(err,abs(val+N*(1+t*t)),abs((z[-1]-z[0])-diam))
        bt=np.linalg.norm(bloch(np.trace(J.reshape(2,2,2,2),axis1=0,axis2=2)))
        min_ratio=min(min_ratio,6*r/max(bt,1.e-15))
        assert abs(np.trace(F@J@F)-1)<1.e-9
        assert 6*r+1.e-10>=bt
        gap=min(gap,2*N*t*t/(1+t+np.sqrt(1-t*t)))
        nw+=1
assert err<1.e-10
print("NPT witnesses tested:",nw)
print("Maximum filtered Rayleigh / witness-diameter discrepancy:",format(err,".6g"))
print("Minimum ratio 6r/|b| in tests:",format(min_ratio,".6g"))
print("All normalization and lower translation checks passed.")
