#!/usr/bin/env python3
import numpy as np
from itertools import combinations
from math import comb
from random import Random
def inv_matrix(A,q):
    n=len(A); B=np.concatenate((A.copy()%q,np.eye(n,dtype=np.int64)),axis=1)
    for i in range(n):
        piv=next(j for j in range(i,n) if B[j,i])
        if piv!=i:B[[piv,i]]=B[[i,piv]]
        B[i]=B[i]*pow(int(B[i,i]),-1,q)%q
        for j in range(n):
            if j!=i and B[j,i]:B[j]=(B[j]-int(B[j,i])*B[i])%q
    return B[:,n:]
def det(A,q):
    A=A.copy()%q; n=len(A); val=1
    for i in range(n):
        piv=next((j for j in range(i,n) if A[j,i]),None)
        if piv is None:return 0
        if piv!=i:A[[piv,i]]=A[[i,piv]];val=-val
        a=int(A[i,i]); val=val*a%q
        t=pow(a,-1,q)
        for j in range(i+1,n):
            if A[j,i]:A[j,i:]=(A[j,i:]-int(A[j,i])*t%q*A[i,i:])%q
    return val%q
def check(m,p,q,seed):
    d=m+p; n=4*d; N=n+3*d; rng=Random(seed)
    T=np.zeros((N+1,N+1),dtype=np.int64)
    for r in range(1,N+1):
        for s in range(max(1,r-m), min(N,r+p)+1):
            T[r,s]=rng.randrange(1,q) if s-r in (-m,p) else rng.randrange(q)
    def qr(r):return int(T[r,r+p])
    V=np.eye(N+1,dtype=np.int64)
    for b in range(p+1,N+1):
        for a in range(max(1,b-d),b):
            V[a,b]=int(T[b-p,a])*pow(qr(b-p),-1,q)%q
    L=inv_matrix(V,q)
    subsets=list(combinations(range(d),p)); states=[]
    for j in range(min(m,p)+1):
        for a in combinations(range(1,m+1),j):
            for b in combinations(range(1,p+1),j):
                ahat=[m+1 if u==1 and 1 in b else u for u in a]
                xs=tuple(sorted(j+1-v for v in b)); ys=tuple(sorted(j+1-v for v in ahat))
                states.append((j,xs,ys,b))
    assert len(states)==len(subsets)
    def sets(t,state):
        j,x,y,b=state
        return tuple(i for i in range(1,t+j+1) if i-t not in x),tuple(i for i in range(1,t+j+1) if i-t not in y)
    def F(t):
        F=np.zeros((d,d),dtype=np.int64); F[1:,:-1]=np.eye(d-1,dtype=np.int64)
        r=t+m+1
        F[:,-1]=(-T[r,t+1:t+d+1]*pow(qr(r),-1,q))%q
        return F
    def C(t):
        C=np.zeros((d,d),dtype=np.int64); C[1:,:-1]=np.eye(d-1,dtype=np.int64)
        # coordinates reversed r=t+m,...,t-p+1
        for i,r in enumerate(range(t+m,t-p,-1)):C[i,-1]=(-int(T[r,t])*pow(qr(r),-1,q))%q
        return C
    def comp(A):
        return np.array([[det(A[np.ix_(ix,jx)],q) for jx in subsets] for ix in subsets],dtype=np.int64)
    def construct(t):
        H=np.array([[int(T[r,s])*pow(qr(r),-1,q)%q for s in range(t+1,t+d+1)] for r in range(t+m,t-p,-1)],dtype=np.int64)
        c={}
        for r in range(1-m,d+1):
            if r>0:c[r]=np.eye(d,dtype=np.int64)[:,r-1]
            else:
                P=np.eye(d,dtype=np.int64)
                for h in range(t-(1-r),t): P=P@F(h)%q
                c[r]=inv_matrix(P,q)[:,0]
        Ks=[]; scale=[]
        for j,x,y,b in states:
            gamma=list(y)+list(range(j+1,j+p+1))
            C0=np.array([c[r] for r in gamma],dtype=np.int64).T
            B0=L[np.ix_([t+p+r for r in x],[t+g for g in gamma])]
            Ks.append([det(np.vstack((C0[list(ix),:],B0)),q) for ix in subsets])
            v=(-1)**(sum(x)+sum(y))
            for r in range(t+1,t+j+1):v=v*qr(r)%q
            for r in x:v=v*pow(qr(t+r),-1,q)%q
            scale.append(v%q)
        K=np.array(Ks,dtype=np.int64).T
        # verify formula A actual minors
        P=1
        for r in range(1,t+1):P=P*qr(r)%q
        R=L[np.ix_(range(1,p+1),range(t+1,t+d+1))]
        U=np.array([det(R[:,ix],q) for ix in subsets])
        M=np.array([det(T[np.ix_(*sets(t,state))],q) for state in states])
        assert np.all(M==((-1)**(t*p)*P*np.array(scale)*(K.T@U%q))%q)
        A=comp(H)@inv_matrix(K,q).T%q
        A=A*np.array([pow(int(v),-1,q) for v in scale])[None,:]%q
        return A,H
    def Q(t):
        old={sets(t,s):i for i,s in enumerate(states)}
        Q=np.zeros((len(states),len(states)),dtype=np.int64)
        for i,s in enumerate(states):
            R,Co=sets(t+1,s); R=list(R); Co=list(Co)
            if R[-1]>=Co[-1]:
                rr=R.pop(); k=len(R)
                for l,cc in enumerate(Co):
                    if T[rr,cc]:
                        j=old[(tuple(R),tuple(Co[:l]+Co[l+1:]))]
                        Q[i,j]+=(-1)**(k+l)*int(T[rr,cc])
            else:
                cc=Co.pop(); l=len(Co)
                for k,rr in enumerate(R):
                    if T[rr,cc]:
                        j=old[(tuple(R[:k]+R[k+1:]),tuple(Co))]
                        Q[i,j]+=(-1)**(k+l)*int(T[rr,cc])
        return Q%q
    A,H=construct(n); A1,H1=construct(n+1)
    assert np.all((H1@F(n).T-C(n+1)@H)%q==0)
    QQ=Q(n)
    z=(A1@QQ-(-1)**p*qr(n+1)*(comp(C(n+1))@A%q))%q
    assert np.all(z==0), (m,p,q,seed,np.count_nonzero(z))
    print(f"PASS m={m} p={p} field={q} seed={seed} D={len(subsets)}",flush=True)
if __name__=='__main__':
    for m,p in [(1,1),(1,4),(4,1),(2,4),(4,2),(3,3),(3,4),(4,3),(4,4),(4,5),(5,4)]:
        for q in [2,101]:check(m,p,q,m*100+p)
