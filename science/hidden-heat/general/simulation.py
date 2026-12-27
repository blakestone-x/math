"""Floating-point cross-checks of the layers, poles and finite-time comparison.

Requires NumPy and SciPy. All hot/cool identities in the note use exact
algebra. These numerical experiments check those formulas independently.
"""
import numpy as np
from scipy.linalg import eigh, solve, expm

def check(test,label):
    if not test:
        raise ValueError(label)

def constant(n):
    return np.sum(np.diff(np.sqrt(np.arange(n+1)))**2)

def core(m):
    S=np.r_[0,np.cumsum(m)]
    v=1/(np.sqrt(S[1:])+np.sqrt(S[:-1]))
    rates=np.sqrt(S[1:])/(v-np.r_[v[1:],0])
    Q=(np.eye(len(m))-np.eye(len(m),k=1))/np.sqrt(m)
    L=Q.T@(rates[:,None]*Q)
    a,w=eigh(L)
    check(abs(a[0]-1)<2e-9,'lowest rate')
    r=np.sqrt(m)
    x=solve(L,r,assume_a='pos')
    t=x/r
    A=np.dot(m,v**2)
    check(abs(t[0]-A)<2e-8,'mean')
    second=2*solve(L,x,assume_a='pos')[0]/r[0]
    check(abs(second-A**2-np.sum(a**-2))<1e-7,'variance')
    check(abs(np.sum(1/a)-A)<2e-8,'trace')
    return A,L,a,(w.T@r)**2

def matches(j):
    m=np.diff(np.r_[0,2**np.arange(j+1)])
    A,L,a,w=core(m)
    r=np.sqrt(m)
    b=[]; W=[]
    for rate,wt in zip(a,w):
        while b and 2*b[-1]<rate:
            b.append(2*b[-1]); W.append(0.)
        b.append(rate); W.append(wt)
    b=np.asarray(b)
    cw=np.cumsum(W)
    cw[-1]=m.sum()
    diff=np.ceil(cw)-cw
    counts=np.diff(np.r_[0,np.ceil(cw)]).astype(int)
    counts[1:]+=1; counts[:-1]+=1
    check(sum(counts)==m.sum()+2*len(b)-2,'size')
    blocks=[]
    for x,y,eta in zip(b,b[1:],diff):
        theta=0.5*np.arcsin(eta)
        v=np.array([-np.sin(theta),np.cos(theta)])
        D=x*np.eye(2)+(y-x)*np.outer(v,v)
        check(D[0,1]<=0 and np.min(D.sum(axis=1))>0,'passive')
        blocks.append(D)
    def transfer(M,h,s):
        Z=M+s*np.eye(len(h))
        rhs=M@h
        t=np.linalg.solve(Z,rhs)
        check(np.linalg.norm(Z@t-rhs)<1e-10*max(1,np.linalg.norm(rhs)), 'solve')
        return h@t
    errors=[]
    for s in [0.01,1,12,10+20j,1j*1e3,1e5]:
        hot=transfer(L,r,s)+sum(transfer(B,np.ones(2),s) for B in blocks)
        cold=counts@(b/(s+b))
        errors.append(abs(hot-cold)/abs(cold))
    check(max(errors)<2e-9,'response')
    print('dyadic core %7d   hot %.8f   cool 1   relative response residual %.3g'
          %(m.sum(),A,max(errors)))
    for T in (0.5,1.,2.,10.):
        temp=solve(L,r-expm(-L*T)@r)/r
        ratio=temp[0]/(-np.expm1(-T))
        check(ratio<=min(T,constant(int(np.sum(counts))))/(-np.expm1(-T))+1e-8,
              'time bound')

def topk_and_random():
    for n in range(1,27):
        for k in range(1,n+1):
            m=np.array([k]+[1]*(n-k))
            check(abs(core(m)[0]-(1+constant(n)-constant(k)))<1e-8,'top k')
    rng=np.random.default_rng(20261227)
    for n in range(2,52):
        for _ in range(20):
            B=rng.exponential(size=(n,n))*(rng.random((n,n))<0.1)
            B=B+B.T
            L=np.diag(B.sum(1)+rng.random(n))-B
            t=np.sort(solve(L,np.ones(n)))[::-1]
            lhs=np.linalg.eigvalsh(L)[0]*np.cumsum(t)/np.arange(1,n+1)
            C=np.cumsum(np.diff(np.sqrt(np.arange(n+1)))**2)
            check(np.all(lhs<=1+C[-1]-C+1e-9),'random top k')
    print('All k at n=1..26 for 351 extremizing partitions and 1000 random graphs passed.')

if __name__=='__main__':
    topk_and_random()
    for j in (6,9,12,16,18,20):
        matches(j)
