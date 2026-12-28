"""Numerical contact stress test. Discrete model only. Use one BLAS thread."""
import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.linalg import splu

class Screen:
    def __init__(self,r,after,h=np.inf,chunk=24):
        a=200*np.ones((16*r,32*r))
        a[14*r:,:4*r]=1
        a[:,3*r:4*r]=1
        a[:r,4*r:]=6
        if after:
            a[10*r:13*r,3*r:4*r]=200
        v=np.arange(a.size).reshape(a.shape)
        i=np.r_[v[:-1,:].ravel(),v[:,:-1].ravel()]
        j=np.r_[v[1:,:].ravel(),v[:,1:].ravel()]
        k=a.ravel()
        t=2/(1/k[i]+1/k[j])
        b=v[0,:]
        A=coo_matrix((np.r_[t,t,-t,-t,1/(.5/k[b]+r/h)],(np.r_[i,j,i,j,b],np.r_[i,j,j,i,b]))).tocsc()
        f=splu(A)
        # edge currents = t(v_i-v_j).  q_R=q0+(L^T G L-T)rR qR, v_R=v0+G LrR qR; L=B^TT
        sel=k[i]!=k[j]
        i=i[sel];j=j[sel];t=t[sel]

        self.i,self.j,self.A=i,j,A
        self.r=r
        self.v0=f.solve(np.full(v.size,1/r**2))
        self.q0=t*(self.v0[i]-self.v0[j])
        self.N=len(t); self.t=t
        self.X=np.empty((a.size,len(t)))
        for z in range(0,len(t),chunk):
            g=np.arange(z,min(z+chunk,len(t)))
            B=np.zeros((a.size,len(g)))
            B[i[g],g-z]=t[g]
            B[j[g],g-z]=-t[g]
            self.X[:,g]=f.solve(B)
        self.S=np.diag(t)-t[:,None]*(self.X[i]-self.X[j])
        self.S=(self.S+self.S.T)/2
        assert np.linalg.eigvalsh(self.S).min()>-1e-7
    def solve(self,R,adj=None):
        R=np.zeros(self.N)+R
        w=np.flatnonzero(R)
        M=self.S[np.ix_(w,w)]+np.diag(1/(R[w]*self.r))
        delta=np.zeros(self.N)
        q=self.q0 if adj is None else self.X[adj]
        delta[w]=np.linalg.solve(M,q[w])
        if adj is not None:return q-self.S@delta
        v=self.v0+self.X@delta
        self.residual(v,R)
        return v
    def residual(self,v,R):
        shift=(1/(1/self.t+self.r*R)-self.t)*(v[self.i]-v[self.j])
        rem=self.A@v-1/self.r**2
        np.add.at(rem,self.i,shift)
        np.add.at(rem,self.j,-shift)
        assert np.max(np.abs(rem))<1e-7
    def opt(self,R,start=None,maxi=True):
        law=np.zeros(self.N)+((R if maxi else 0) if start is None else start)
        memory=[]
        for _ in range(12):
            w=np.flatnonzero(law)
            M=self.S[np.ix_(w,w)]+np.diag(1/(law[w]*self.r))
            delta=np.zeros(self.N)
            delta[w]=np.linalg.solve(M,self.q0[w])
            v=self.v0+self.X@delta
            self.residual(v,law)
            q=self.q0-self.S@delta
            z=v.argmax()
            grad=q*self.solve(law,z)
            memory.append((v[z],law.copy(),z))
            nxt=R*(grad>0 if maxi else grad<0)
            if any((nxt==x[1]).all() for x in memory):break
            law=nxt
        return sorted(memory,key=lambda x:x[0],reverse=maxi)[0]

if __name__=='__main__':
    print("cells/unit, h, R, uniform peaks, selected peaks and relative change")
    for m in (2,4,6):
        for h in (np.inf,10):
            b,a=(Screen(m,s,h) for s in (False,True))
            for r in [.007,.06,.07,.08,.09,.10, .25 if np.isinf(h) else .6]:
                p=max(b.opt(r,L)[0] for L in (0,r))
                q=min(a.opt(r,L,maxi=False)[0] for L in (0,r))
                print(f"{m} {h} {r:g} {b.solve(r).max():.5f} {a.solve(r).max():.5f} {p:.5f} {q:.5f} {100*(q/p-1):.3f}%")
