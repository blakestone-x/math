"""Diagnostics for odd-ring determinant levels and inverse Jacobi construction.
Exact rational symbolic identities, followed by numerical checks only."""
import sympy as S
import numpy as np
from math import cosh,tanh,tan,pi
X=S.symbols("u")
def char(M):
    return M.charpoly(X).as_expr()
for n in (5,7,9):
    p=[S.Rational((i%4)+1,7)**2 for i in range(n)]
    q=[S.Rational(((2*i+1)%4)+1,8)**2 for i in range(n)]
    d=[1-p[i]-q[i] for i in range(n)]
    a=[S.sqrt(p[i]*q[(i+1)%n]) for i in range(n)]
    A=S.prod(a); cF=(S.prod(p)+S.prod(q))/(2*A)
    P=S.diag(*d);J=S.diag(*d)
    for i in range(n):
        t=(i+1)%n
        P[i,t]=p[i];P[t,i]=q[t]
        J[i,t]=J[t,i]=a[i]
    I=S.eye(n)
    D=S.expand((-char(I+J))/(2*A)-1)
    K=I+2*S.diag(*d)-P
    assert S.expand(-char(I+P)-2*A*(D+cF))==0
    assert S.expand(-char(K)-2*A*(D-cF))==0
    for z,c in [(1,1),(-1,-1),(S.I,0)]:
        Jz=J.copy();Jz[n-1,0]*=z;Jz[0,n-1]/=z
        assert S.expand(-char(I+Jz)-2*A*(D+c))==0
    print('exact odd determinant levels n=',n,'PASS')

def positive_fiber(a,b,z):
    k=len(a);M=np.diag(b).astype(complex)
    for i in range(k):
        j=(i+1)%k;phase=z if i==k-1 else 1
        M[i,j]+=a[i]*phase
        M[j,i]+=a[i]/phase
    return M
def inverse_reconstruct(H,A):
    k=len(H)-1
    mu=np.sort(np.roots(np.polyder(H)).real)
    L=np.poly(mu);lp=np.polyval(np.polyder(L),mu)
    B=-np.polyval(H,mu)/lp
    # use large root x and stable small root y
    x=(B+np.sqrt(np.maximum(B*B-4*(A/lp)**2,0)))/2
    X=x.sum(); weights=x/X
    # Lanczos multiplication on finitely supported measure.
    v=np.sqrt(weights); prev=np.zeros(k-1); off=0
    diag=[]; sub=[]
    for j in range(k-1):
        a=np.dot(v,mu*v);diag.append(a)
        residual=mu*v-a*v-off*prev
        if j==k-2:break
        off=np.linalg.norm(residual);sub.append(off)
        prev,v=v,residual/off
    ell=np.sqrt(X); right=A/(ell*np.prod(sub))
    # H coefficient equals -sum diagonals
    last=-H[1]-sum(diag)
    aa=np.r_[sub,right,ell];bb=np.r_[diag,last]
    return aa,bb
rng=np.random.default_rng(85)
cases=0
for k in (2,3,4,5,6):
    for t in range(8):
        a=rng.uniform(.7,1.4,k);b=rng.uniform(-.9,.9,k)
        A=np.prod(a)
        # cos theta=0 so char polynomial is H0
        H=np.poly(positive_fiber(a,b,1j)).real
        aa,bb=inverse_reconstruct(H,A)
        assert min(aa)>0
        for z in (1,-1,1j,np.exp(.4)):
            Hnew=np.poly(positive_fiber(aa,bb,z))
            Htrue=np.poly(positive_fiber(a,b,z))
            assert np.max(np.abs(Hnew-Htrue))<3e-8,(k,t,z,Hnew-Htrue)
            cases+=1
print('numerical inverse Jacobi fiber cases',cases,'PASS')

def dimer(n,F,e):
    m=n//2
    # bisection for exact target signed F numerically
    def rows(h):
        p=[.5]
        for j in range(m):
            p += [1-e*(1-h)*(2 if j==0 else 1),
                  e*(1+h)*(2 if j==m-1 else 1)]
        return np.asarray(p)
    lo=0.;hi=1-1e-12
    for _ in range(70):
        h=(lo+hi)/2;p=rows(h)
        if np.sum(np.log(p)-np.log1p(-p))>F:hi=h
        else:lo=h
    p=rows((lo+hi)/2);P=np.zeros((n,n))
    for i in range(n):
        P[i,(i+1)%n]=p[i];P[i,(i-1)%n]=1-p[i]
    w=1+np.linalg.eigvals(P)
    sel=w[(w.imag>0)&(np.abs(w)<20*e)]
    return np.max(sel.imag/sel.real)
for n in (5,7,9,11):
    for F in (.5,2.,5.):
        m=n//2;v=dimer(n,F,1e-6);theory=tanh(F/(2*m))/tan(pi/(2*m))
        assert abs(v-theory)<1e-4,(n,F,v,theory)
print('numerical credited dimer slope cases 12 PASS')
