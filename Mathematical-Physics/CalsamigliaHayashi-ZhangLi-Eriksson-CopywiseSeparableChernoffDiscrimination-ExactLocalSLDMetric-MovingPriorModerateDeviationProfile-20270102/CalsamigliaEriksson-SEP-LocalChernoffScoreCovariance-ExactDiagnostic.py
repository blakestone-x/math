"""Finite exact covariance and metric checks for SEP local witness.
The uniform theorem is proved analytically, not by sampling."""
from fractions import Fraction as Q
import itertools
import numpy as np
def qdiag(*x):
    return [[Q(x[i]) if i==j else Q(0) for j in range(len(x))] for i in range(len(x))]
def mm(a,b): return [[sum(a[i][k]*b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]
def add(a,b): return [[x+y for x,y in zip(u,v)] for u,v in zip(a,b)]
def scl(a,s): return [[s*x for x in u] for u in a]
def tr(a): return sum(a[i][i] for i in range(len(a)))
def effect(v):
    q=sum(x*x for x in v)
    return [[Q(x*y,q) for y in v] for x in v]
def traceproduct(a,b): return tr(mm(a,b))
tau=qdiag(Q(1,2),Q(1,3),Q(1,6))
X=[[Q(1,20),Q(1,30),Q(-1,25)],[Q(1,30),Q(-1,30),Q(1,40)],[Q(-1,25),Q(1,40),Q(-1,60)]]
assert tr(X)==0
L=[[2*X[i][j]/(tau[i][i]+tau[j][j]) for j in range(3)] for i in range(3)]
Y=mm(mm(L,tau),L);F=tr(Y);assert F>0
e0,e1,e2=(1,0,0),(0,1,0),(0,0,1)
p01,m01=(1,1,0),(1,-1,0);p12,m12=(0,1,1),(0,1,-1)
domino=[(e0,p01),(e0,m01),(e2,p12),(e2,m12),(p01,e2),(m01,e2),(p12,e0),(m12,e0),(e1,e1)]
E=[(effect(u),effect(v)) for u,v in domino]
# Every tensor term forms a complete "domino" orthonormal product basis; no
# local-tree assumption is used. Exact rational sum of product effects.
for i,j,k,l in itertools.product(range(3),repeat=4):
    assert sum(a[i][j]*b[k][l] for a,b in E)==int(i==j and k==l)
for t,s in itertools.product([Q(1,100),Q(-1,100),Q(1,1000)], [Q(0),Q(1,5),Q(1,2),Q(4,5),Q(1)]):
    c=1-2*s;C=Q(10)
    H=add(add(add(tau,scl(X,c*t)),scl(Y,-2*s*(1-s)*t*t)),scl(tau,-C*abs(t)**3))
    K=add(scl(X,-2*t),scl(Y,-2*c*t*t));h=tr(H);mu=tr(K)/h
    nu=[];scores=[]
    for a,b in E:
        ha,hb=traceproduct(H,a),traceproduct(H,b)
        ka,kb=traceproduct(K,a),traceproduct(K,b)
        nu.append(ha*hb/(h*h));scores.append((ka/ha,kb/hb))
    assert sum(nu)==1
    assert sum(w*u for w,(u,v) in zip(nu,scores))==mu
    assert sum(w*v for w,(u,v) in zip(nu,scores))==mu
    assert sum(w*u*v for w,(u,v) in zip(nu,scores))==mu*mu
    va=sum(w*(u+v-2*mu)**2 for w,(u,v) in zip(nu,scores))
    vb=sum(w*((u-mu)**2+(v-mu)**2) for w,(u,v) in zip(nu,scores))
    assert va==vb
print('PASS exact domino SEP normalization/cross-covariance 15 rational parameter pairs')
# Uniform Taylor formulas checked numerically on arbitrary faithful states.
rng=np.random.default_rng(43);maxerr=0
def power(A,s):
    lam,U=np.linalg.eigh(A)
    return (U*lam**s)@U.conj().T
for d in range(2,7):
    for k in range(5):
        R=rng.normal(size=(d,d))+1j*rng.normal(size=(d,d))
        T=R@R.conj().T+np.eye(d);T/=np.trace(T)
        R=rng.normal(size=(d,d))+1j*rng.normal(size=(d,d));A=(R+R.conj().T)/2;A-=np.trace(A)*np.eye(d)/d;A/=np.linalg.norm(A)
        lam,U=np.linalg.eigh(T);A0=U.conj().T@A@U
        Fa=2*np.sum(np.abs(A0)**2/(lam[:,None]+lam[None,:]))
        for s in [0.15,0.37,0.5,0.8]:
            D=np.empty((d,d));D2=np.empty_like(D)
            for i in range(d):
                for j in range(d):
                    if i==j:
                        D[i,j]=s*lam[i]**(s-1);D2[i,j]=(1-s)*lam[i]**(-s)
                    else:
                        D[i,j]=(lam[i]**s-lam[j]**s)/(lam[i]-lam[j]);D2[i,j]=(lam[i]**(1-s)-lam[j]**(1-s))/(lam[i]-lam[j])
            J=2*np.sum(np.abs(A0)**2*D*D2)
            assert J>2*s*(1-s)*Fa
            t=1e-4;obs=(1-np.trace(power(T+t*A,1-s)@power(T-t*A,s)).real)/(t*t)
            maxerr=max(maxerr,abs(obs-J))
            assert abs(obs-J)<0.01
print('PASS 100 quantum divided-difference/Jensen coefficient tests; max finite-difference error',maxerr)
