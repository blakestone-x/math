"""Exact integer verification of dyadic template and comparison inequalities."""
import numpy as np
from fractions import Fraction
from math import comb

def ruler(j): return j&-j

def jacobi(m):
    J=np.zeros((m,m),dtype=np.int64)
    for j in range(1,m):
        J[j,j-1]=ruler(j);J[j-1,j]=-ruler(j)
    return J

H=np.array([[1]],dtype=np.int64)
S=np.array([[0]],dtype=np.int64)
for m in (1,2,4,8,16,32,64):
    assert H.shape==(m,m)
    J=jacobi(m)
    assert np.array_equal(H.T@H,m*np.eye(m,dtype=np.int64))
    assert np.array_equal(S@H,H@J)
    assert np.array_equal(S,-S.T)
    assert np.all(np.diag(S)==0)
    assert np.all(np.abs(S+np.eye(m,dtype=np.int64))==1)
    # First column all ones; each column signed character in numeric order
    # (rows top/bottom are binary high bit).
    for j in range(m):
        chi=np.array([(-1)**((r&j).bit_count()) for r in range(m)])
        assert np.array_equal(H[:,j],H[0,j]*chi)
    print(f"PASS template m={m} ruler={list(map(ruler,range(1,m)))}")
    u=H[:,-1]
    Hp=u[:,None]*H[:,::-1]*np.array([(-1)**j for j in range(m)])
    H=np.block([[H,Hp],[H,-Hp]])
    T=H@jacobi(2*m)@H.T
    assert np.all(T%(2*m)==0)
    S=T//(2*m)

# Check exact polynomial n=8 as in source.
def poly_add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return c
def poly_mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
def ruler_poly(n,m):
    # characteristic polynomial in lambda, mu=lambda+1
    p0=[1];p1=[1-n,1]
    for j in range(1,m):
        p0,p1=p1,poly_add(poly_mul([1,1],p1),[-ruler(j)**2*x for x in p0])
    return p1
assert ruler_poly(4,4)==[12,0,-12,0,1]
assert ruler_poly(8,8)==[1168,-768,-1824,768,648,-64,-56,0,1]
print("PASS source n=4 and n=8 polynomials")

# Rational sufficient comparison used uniformly in proof.
checks=0
for n in range(2,4097,2):
    m=ruler(n)
    for j in range(1,m):
        if j==m-1:continue
        p=ruler(j+1)
        e=Fraction(max(8,p*p-2*p) if p>=4 else 8,n)
        if n==4 and p==2: den=n*(n-1)-p*p
        elif n==8 and p==4:den=n*(n-3)-p*p
        else:den=Fraction(9,25)*n*n-p*p
        assert den>0 and e>Fraction(p*p,1)/den,(n,j,p,e,den)
        checks+=1
print(f"PASS exact comparison inequalities n<=4096, nonterminal edges={checks}")

# Actual odd-size blow-up constructions and floating spectrum diagnostics.
def template(m):
    H=np.array([[1]],dtype=np.int64)
    while len(H)<m:
        t=len(H);u=H[:,-1]
        Hp=u[:,None]*H[:,::-1]*np.array([(-1)**j for j in range(t)])
        H=np.block([[H,Hp],[H,-Hp]])
    return H,(H@jacobi(m)@H.T)//m

def blowup(n):
    m=ruler(n);k=n//m;H,C=template(m)
    S=np.zeros((n,n),dtype=np.int64)
    for g in range(m):
        for i in range(k):
            for j in range(k):
                d=(j-i)%k
                S[g*k+i,g*k+j]=0 if d==0 else (1 if d<=k//2 else -1)
        for h in range(g+1,m):
            s=int(C[g,h]);p=(k+s)//2
            B=np.array([[1 if (j-i)%k<p else -1 for j in range(k)] for i in range(k)])
            assert np.all(B.sum(axis=0)==s) and np.all(B.sum(axis=1)==s)
            S[g*k:(g+1)*k,h*k:(h+1)*k]=B
            S[h*k:(h+1)*k,g*k:(g+1)*k]=-B.T
    V=np.repeat(H,k,axis=0)
    assert np.array_equal(S@V,V@jacobi(m))
    return S

for n in [1,3,5,2,6,10,4,12,20,8,24,40,16,48,80,32,96,64,192]:
    S=blowup(n);m=ruler(n)
    for kap in [1.,1.6]:
        M=1j*jacobi(m).astype(complex);M[0,0]=kap*n
        expected=np.linalg.eigvalsh(M)[-1]
        computed=np.linalg.eigvalsh(kap*np.ones((n,n))+1j*S)[-1]
        assert abs(expected-computed)<1e-8
    print(f"PASS exact blow-up actions / numeric top n={n} m={m}")

import itertools
for n in range(2,7):
    m=ruler(n);M=1j*jacobi(m).astype(complex);M[0,0]=n
    objective=np.linalg.eigvalsh(M)[-1]
    pairs=list(itertools.combinations(range(n),2));ties=0;best=float("inf")
    for mask in range(1<<len(pairs)):
        S=np.zeros((n,n),dtype=np.int64)
        for j,(u,v) in enumerate(pairs):
            s=1 if mask>>j&1 else -1
            S[u,v]=s;S[v,u]=-s
        mu=np.linalg.eigvalsh(np.ones((n,n))+1j*S)[-1].real
        assert mu>=objective-1e-8
        if abs(mu-objective)<1e-8:ties+=1
        best=min(best,mu)
    assert abs(best-objective)<1e-8
    print(f"PASS exhaustive numeric n={n} ties={ties}, shifted minimum={best:.10f}")
